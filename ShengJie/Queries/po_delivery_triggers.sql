SET SERVEROUTPUT ON SIZE UNLIMITED
SET DEFINE OFF
SET SQLBLANKLINES ON

CREATE OR REPLACE TRIGGER TRG_UPDATE_STOCK_ON_PO_RECEIVED
AFTER UPDATE ON Purchase_Orders
FOR EACH ROW
WHEN (OLD.Status != 'RECEIVED' AND NEW.Status = 'RECEIVED')

DECLARE
    v_branch_id     Staffs.BranchID%TYPE;
    v_stock_exists  NUMBER;

	CURSOR c_po_items IS
        SELECT ItemID, QuantityOrdered, QuantityReceived
          FROM Purchase_Order_Items
         WHERE PurchaseOrderID = :NEW.PurchaseOrderID;

BEGIN
    IF :NEW.ReceivedDate IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20101,
            'PO ' || :NEW.PurchaseOrderID || ': Cannot mark as RECEIVED ' ||
            'without a ReceivedDate. Please set the ReceivedDate first.'
        );
    END IF;

    IF TRUNC(:NEW.ReceivedDate) < TRUNC(:NEW.OrderDate) THEN
        RAISE_APPLICATION_ERROR(
            -20102,
            'PO ' || :NEW.PurchaseOrderID || ': ReceivedDate (' ||
            TO_CHAR(:NEW.ReceivedDate, 'YYYY-MM-DD') ||
            ') cannot be earlier than OrderDate (' ||
            TO_CHAR(:NEW.OrderDate, 'YYYY-MM-DD') || ').'
        );
    END IF;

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

    FOR rec_item IN c_po_items LOOP
        SELECT COUNT(*)
          INTO v_stock_exists
          FROM Stocks
         WHERE BranchID = v_branch_id
           AND ItemID   = rec_item.ItemID;

        IF v_stock_exists > 0 THEN
            UPDATE Stocks
               SET QuantityOnHand = QuantityOnHand + rec_item.QuantityReceived
             WHERE BranchID = v_branch_id
               AND ItemID   = rec_item.ItemID;
        ELSE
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
                10,
                50
            );
        END IF;

    END LOOP;

END TRG_UPDATE_STOCK_ON_PO_RECEIVED;
/


CREATE OR REPLACE TRIGGER TRG_UPDATE_DELIVERY_ON_ORDERS_CHANGE
BEFORE DELETE OR UPDATE ON Orders
FOR EACH ROW

DECLARE
    v_delivery_count    NUMBER;
    v_delivery_id       Deliveries.DeliveryID%TYPE;

BEGIN
    IF :OLD.FulfillmentType != 'DELIVERY' THEN
        RETURN;
    END IF;

    IF DELETING THEN
        SELECT COUNT(*)
          INTO v_delivery_count
          FROM Deliveries
         WHERE OrderID = :OLD.OrderID;

        IF v_delivery_count = 0 THEN
            RETURN;
        END IF;

        IF :OLD.OrderStatus IN ('READY_FOR_PICKUP', 'OUT_FOR_DELIVERY', 'COMPLETED') THEN
            RAISE_APPLICATION_ERROR(
                -20201,
                'Order ' || :OLD.OrderID || ' cannot be deleted because its ' ||
                'status is ''' || :OLD.OrderStatus || '''. ' ||
                'Orders with active or completed deliveries cannot be removed. ' ||
                'Please cancel the order first if you wish to void it.'
            );
        END IF;

        DELETE FROM Deliveries
         WHERE OrderID = :OLD.OrderID;

    ELSIF UPDATING THEN

        IF :OLD.OrderStatus != 'CANCELLED'
           AND :NEW.OrderStatus = 'CANCELLED' THEN

            SELECT COUNT(*)
              INTO v_delivery_count
              FROM Deliveries
             WHERE OrderID = :NEW.OrderID;

            IF v_delivery_count > 0 THEN

                UPDATE Deliveries
                   SET Status = 'FAILED', DeliveredDateTime = NULL
                 WHERE OrderID = :NEW.OrderID;
            END IF;

        END IF;

    END IF;

END TRG_UPDATE_DELIVERY_ON_ORDERS_CHANGE;
/



