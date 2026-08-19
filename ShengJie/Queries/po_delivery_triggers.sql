SET SERVEROUTPUT ON SIZE UNLIMITED
SET DEFINE OFF
SET SQLBLANKLINES ON

-- ============================================================================
-- TRIGGER 1: TRG_UPDATE_STOCK_ON_PO_RECEIVED
-- ============================================================================
-- Fires:    AFTER UPDATE on Purchase_Orders (FOR EACH ROW)
-- Purpose:  When a PO status changes to 'RECEIVED', update stock quantities
--           at the branch associated with the staff member who created the PO.
--
-- Logic:
--   1. Only fires when Status transitions FROM non-RECEIVED TO 'RECEIVED'
--   2. Validates ReceivedDate is not NULL and >= OrderDate (same day OK)
--   3. Validates ALL line items have QuantityReceived > 0
--   4. Determines the branch via Purchase_Orders.StaffID → Staffs.BranchID
--   5. For each line item:
--       a. If stock exists for (BranchID, ItemID) → UPDATE QuantityOnHand
--       b. If stock does NOT exist → INSERT new stock record
-- ============================================================================

CREATE OR REPLACE TRIGGER TRG_UPDATE_STOCK_ON_PO_RECEIVED
AFTER UPDATE ON Purchase_Orders
FOR EACH ROW
WHEN (OLD.Status != 'RECEIVED' AND NEW.Status = 'RECEIVED')

DECLARE
    v_branch_id     Staffs.BranchID%TYPE;
    v_stock_exists  NUMBER;

    -- Cursor to fetch all line items for this PO
	CURSOR c_po_items IS
        SELECT ItemID, QuantityOrdered, QuantityReceived
          FROM Purchase_Order_Items
         WHERE PurchaseOrderID = :NEW.PurchaseOrderID;

BEGIN
    --------------------------------------------------------------------------
    -- STEP 1: Validate ReceivedDate
    --------------------------------------------------------------------------
    IF :NEW.ReceivedDate IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20101,
            'PO ' || :NEW.PurchaseOrderID || ': Cannot mark as RECEIVED ' ||
            'without a ReceivedDate. Please set the ReceivedDate first.'
        );
    END IF;

    -- Same day is acceptable; only reject if ReceivedDate < OrderDate
    IF TRUNC(:NEW.ReceivedDate) < TRUNC(:NEW.OrderDate) THEN
        RAISE_APPLICATION_ERROR(
            -20102,
            'PO ' || :NEW.PurchaseOrderID || ': ReceivedDate (' ||
            TO_CHAR(:NEW.ReceivedDate, 'YYYY-MM-DD') ||
            ') cannot be earlier than OrderDate (' ||
            TO_CHAR(:NEW.OrderDate, 'YYYY-MM-DD') || ').'
        );
    END IF;

    --------------------------------------------------------------------------
    -- STEP 2: Validate ALL line items have QuantityReceived = QuantityOrdered
    --------------------------------------------------------------------------
	FOR rec_item IN c_po_items LOOP
        IF rec_item.QuantityReceived IS NULL OR rec_item.QuantityReceived = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20103,
                'PO ' || :NEW.PurchaseOrderID || ': Item ' || rec_item.ItemID ||
                ' has QuantityReceived = 0. You must update QuantityReceived in ' ||
                'Purchase_Order_Items to match QuantityOrdered before marking PO as RECEIVED.'
            );
        ELSIF rec_item.QuantityReceived <> rec_item.QuantityOrdered THEN
            RAISE_APPLICATION_ERROR(
                -20105,
                'PO ' || :NEW.PurchaseOrderID || ': Item ' || rec_item.ItemID ||
                ' QuantityReceived (' || rec_item.QuantityReceived ||
                ') does not match QuantityOrdered (' || rec_item.QuantityOrdered || ').'
            );
        END IF;
    END LOOP;

    --------------------------------------------------------------------------
    -- STEP 3: Determine the Branch via Staff
    --------------------------------------------------------------------------
    BEGIN
        SELECT BranchID
          INTO v_branch_id
          FROM Staffs
         WHERE StaffID = :NEW.StaffID;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20104,
                'PO ' || :NEW.PurchaseOrderID || ': Staff ' ||
                :NEW.StaffID || ' not found. Cannot determine branch.'
            );
    END;

    --------------------------------------------------------------------------
    -- STEP 4: Loop through line items and update/insert stock
    --------------------------------------------------------------------------
    FOR rec_item IN c_po_items LOOP

        -- Check if stock record already exists for this branch + item
        SELECT COUNT(*)
          INTO v_stock_exists
          FROM Stocks
         WHERE BranchID = v_branch_id
           AND ItemID   = rec_item.ItemID;

        IF v_stock_exists > 0 THEN
            ------------------------------------------------------------------
            -- Stock EXISTS → UPDATE QuantityOnHand
            ------------------------------------------------------------------
            UPDATE Stocks
               SET QuantityOnHand = QuantityOnHand + rec_item.QuantityReceived
             WHERE BranchID = v_branch_id
               AND ItemID   = rec_item.ItemID;
        ELSE
            ------------------------------------------------------------------
            -- Stock does NOT exist → INSERT new record
            -- Note: ReorderLevel and ReorderQuantity use default values.
            --       Adjust these defaults based on business requirements.
            ------------------------------------------------------------------
            INSERT INTO Stocks (
                BranchID,
                ItemID,
                QuantityOnHand,
                ReorderLevel,
                ReorderQuantity
            ) VALUES (
                v_branch_id,
                rec_item.ItemID,
                rec_item.QuantityReceived,
                10,     -- Default ReorderLevel
                50      -- Default ReorderQuantity
            );
        END IF;

    END LOOP;

END TRG_UPDATE_STOCK_ON_PO_RECEIVED;
/


-- ============================================================================
-- TRIGGER 2: TRG_UPDATE_DELIVERY_ON_ORDERS_CHANGE
-- ============================================================================
-- Fires:    BEFORE DELETE OR UPDATE on Orders (FOR EACH ROW)
-- Purpose:  Manages the Deliveries record when its parent Order is modified.
--
-- Logic:
--   A) BEFORE DELETE:
--      1. Ignore orders that are NOT FulfillmentType = 'DELIVERY'
--      2. BLOCK deletion if OrderStatus is in:
--         'READY_FOR_PICKUP', 'OUT_FOR_DELIVERY', 'COMPLETED'
--      3. For allowed deletions, DELETE the associated Delivery record
--         (so the FK constraint does not block the Order deletion)
--
--   B) BEFORE UPDATE:
--      1. Ignore orders that are NOT FulfillmentType = 'DELIVERY'
--      2. If OrderStatus changes TO 'CANCELLED' (from a non-cancelled state),
--         set the associated Delivery.Status = 'FAILED'
-- ============================================================================

CREATE OR REPLACE TRIGGER TRG_UPDATE_DELIVERY_ON_ORDERS_CHANGE
BEFORE DELETE OR UPDATE ON Orders
FOR EACH ROW

DECLARE
    v_delivery_count    NUMBER;
    v_delivery_id       Deliveries.DeliveryID%TYPE;

BEGIN
    --------------------------------------------------------------------------
    -- Only process orders with FulfillmentType = 'DELIVERY'
    -- Completely ignore WALK_IN and PICKUP orders
    --------------------------------------------------------------------------
    IF :OLD.FulfillmentType != 'DELIVERY' THEN
        RETURN;  -- Skip this trigger logic entirely
    END IF;

    -- ==========================================================================
    -- SECTION A: HANDLE ORDER DELETION
    -- ==========================================================================
    IF DELETING THEN

        ----------------------------------------------------------------------
        -- Check if this order has an associated delivery
        ----------------------------------------------------------------------
        SELECT COUNT(*)
          INTO v_delivery_count
          FROM Deliveries
         WHERE OrderID = :OLD.OrderID;

        -- If no delivery exists, nothing to do; allow deletion to proceed
        IF v_delivery_count = 0 THEN
            RETURN;
        END IF;

        ----------------------------------------------------------------------
        -- BLOCK deletion for orders in active/completed delivery states
        ----------------------------------------------------------------------
        IF :OLD.OrderStatus IN ('READY_FOR_PICKUP', 'OUT_FOR_DELIVERY', 'COMPLETED') THEN
            RAISE_APPLICATION_ERROR(
                -20201,
                'Order ' || :OLD.OrderID || ' cannot be deleted because its ' ||
                'status is ''' || :OLD.OrderStatus || '''. ' ||
                'Orders with active or completed deliveries cannot be removed. ' ||
                'Please cancel the order first if you wish to void it.'
            );
        END IF;

        ----------------------------------------------------------------------
        -- For allowed deletions (e.g. UNPAID, IN_PROGRESS, CANCELLED),
        -- DELETE the delivery record so FK constraint does not block
        ----------------------------------------------------------------------
        DELETE FROM Deliveries
         WHERE OrderID = :OLD.OrderID;

    -- ==========================================================================
    -- SECTION B: HANDLE ORDER STATUS UPDATE
    -- ==========================================================================
    ELSIF UPDATING THEN

        ----------------------------------------------------------------------
        -- Only react when OrderStatus is being CHANGED to 'CANCELLED'
        -- (i.e., it was NOT cancelled before, but IS cancelled now)
        ----------------------------------------------------------------------
        IF :OLD.OrderStatus != 'CANCELLED'
           AND :NEW.OrderStatus = 'CANCELLED' THEN

            ------------------------------------------------------------------
            -- Check if a delivery record exists for this order
            ------------------------------------------------------------------
            SELECT COUNT(*)
              INTO v_delivery_count
              FROM Deliveries
             WHERE OrderID = :NEW.OrderID;

            IF v_delivery_count > 0 THEN
                ------------------------------------------------------------
                -- Set the delivery status to FAILED
                ------------------------------------------------------------
                UPDATE Deliveries
                   SET Status = 'FAILED', DeliveredDateTime = NULL
                 WHERE OrderID = :NEW.OrderID;
            END IF;

        END IF;

    END IF;

END TRG_UPDATE_DELIVERY_ON_ORDERS_CHANGE;
/



