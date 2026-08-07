SET SERVEROUTPUT ON SIZE UNLIMITED
SET DEFINE OFF

-- ============================================================================
-- 0. DROP OLD PROCEDURES / TYPES / SEQUENCES IF THEY EXIST
-- ============================================================================

BEGIN
    EXECUTE IMMEDIATE 'DROP PROCEDURE SP_CREATE_PURCHASE_ORDER';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP PROCEDURE SP_ASSIGN_DELIVERY_TO_ORDER';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TYPE T_PO_LINE_ITEM_LIST FORCE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/

BEGIN
    EXECUTE IMMEDIATE 'DROP TYPE T_PO_LINE_ITEM FORCE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -4043 THEN
            RAISE;
        END IF;
END;
/

DECLARE
    e_seq_not_exist EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_seq_not_exist, -2289);
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_PO_ID';
EXCEPTION
    WHEN e_seq_not_exist THEN
        NULL;
END;
/

DECLARE
    e_seq_not_exist EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_seq_not_exist, -2289);
BEGIN
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_DELIVERY_ID';
EXCEPTION
    WHEN e_seq_not_exist THEN
        NULL;
END;
/



-- ============================================================================
-- 1. CREATE SEQUENCES
-- ============================================================================
-- SEQ_PO_ID continues after the highest existing PurchaseOrderID.
-- SEQ_DELIVERY_ID continues after the highest existing DeliveryID/TrackingNo.
-- Since latest tracking number is TRK00007497, minimum next value is 7498.
-- ============================================================================

DECLARE
    v_max_po           NUMBER;
    v_max_delivery_id  NUMBER;
    v_max_tracking     NUMBER;
    v_next_po          NUMBER;
    v_next_delivery    NUMBER;
	v_next_tracking    NUMBER;
BEGIN
    SELECT NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(PurchaseOrderID, '[0-9]+$'))), 0)
      INTO v_max_po
      FROM Purchase_Orders;

    SELECT NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(DeliveryID, '[0-9]+$'))), 0)
      INTO v_max_delivery_id
      FROM Deliveries;

    SELECT NVL(MAX(TO_NUMBER(REGEXP_SUBSTR(TrackingNo, '[0-9]+$'))), 0)
      INTO v_max_tracking
      FROM Deliveries;

    v_next_po := v_max_po + 1;
    v_next_delivery := v_max_delivery_id + 1;
	v_next_tracking := v_max_tracking + 1;

    EXECUTE IMMEDIATE
        'CREATE SEQUENCE SEQ_PO_ID
         START WITH ' || v_next_po || '
         INCREMENT BY 1
         NOCACHE';

    EXECUTE IMMEDIATE
        'CREATE SEQUENCE SEQ_DELIVERY_ID
         START WITH ' || v_next_delivery || '
         INCREMENT BY 1
         NOCACHE';
		 
	EXECUTE IMMEDIATE
        'CREATE SEQUENCE SEQ_TRACKING_NO
         START WITH ' || v_next_tracking || '
         INCREMENT BY 1
         NOCACHE';

    DBMS_OUTPUT.PUT_LINE('SEQ_PO_ID will start with: ' || v_next_po);
    DBMS_OUTPUT.PUT_LINE('SEQ_DELIVERY_ID will start with: ' || v_next_delivery);
    DBMS_OUTPUT.PUT_LINE('SEQ_TRACKING_NO will start with: ' || v_next_tracking);
END;
/



-- ============================================================================
-- 2. CREATE INDEXES IF NOT EXISTS
-- ============================================================================

DECLARE
    v_count NUMBER;
BEGIN
    SELECT COUNT(*)
      INTO v_count
      FROM user_indexes
     WHERE index_name = 'IDX_PO_SUPPLIER_STATUS';

    IF v_count = 0 THEN
        EXECUTE IMMEDIATE
            'CREATE INDEX IDX_PO_SUPPLIER_STATUS
             ON Purchase_Orders (SupplierID, Status, OrderDate)';
        DBMS_OUTPUT.PUT_LINE('Index IDX_PO_SUPPLIER_STATUS created.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Index IDX_PO_SUPPLIER_STATUS already exists.');
    END IF;

    SELECT COUNT(*)
      INTO v_count
      FROM user_indexes
     WHERE index_name = 'IDX_DELIVERIES_COMPANY_DATE';

    IF v_count = 0 THEN
        EXECUTE IMMEDIATE
            'CREATE INDEX IDX_DELIVERIES_COMPANY_DATE
             ON Deliveries (DeliveryCompanyID, ScheduledDeliveryDate)';
        DBMS_OUTPUT.PUT_LINE('Index IDX_DELIVERIES_COMPANY_DATE created.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Index IDX_DELIVERIES_COMPANY_DATE already exists.');
    END IF;
END;
/



-- ============================================================================
-- 3. CREATE OBJECT TYPES FOR PURCHASE ORDER LINES
-- ============================================================================
-- This allows SP_CREATE_PURCHASE_ORDER to accept multiple PO lines in one call.
-- ============================================================================

CREATE OR REPLACE TYPE T_PO_LINE_ITEM AS OBJECT (
    ItemID          VARCHAR2(10),
    QuantityOrdered NUMBER,
    UnitCost        NUMBER
);
/

CREATE OR REPLACE TYPE T_PO_LINE_ITEM_LIST AS TABLE OF T_PO_LINE_ITEM;
/



-- ============================================================================
-- 4. STORED PROCEDURE 1: SP_CREATE_PURCHASE_ORDER
-- ============================================================================
-- Purpose:
--   Create one Purchase Order header and its line items.
--
-- Validation:
--   - Supplier must exist and must be ACTIVE.
--   - Staff must exist.
--   - Staff must not have resigned before the PO date.
--   - Expected delivery date cannot be before order date.
--   - PO line collection cannot be empty.
--   - Item must exist.
--   - Quantity must be > 0 and whole number.
--   - UnitCost must be >= 0.
--   - Duplicate ItemID in line collection is rejected.
--   - TotalAmount is calculated from line items.
--   - Status is set to PENDING.
--
-- Exceptions:
--   - RAISE_APPLICATION_ERROR for expected date before order date.
--   - PRAGMA EXCEPTION_INIT for FK violation, e.g. invalid supplier/staff/item.
-- ============================================================================

CREATE OR REPLACE PROCEDURE SP_CREATE_PURCHASE_ORDER (
    p_supplier_id             IN Suppliers.SupplierID%TYPE,
    p_staff_id                IN Staffs.StaffID%TYPE,
    p_lines                   IN T_PO_LINE_ITEM_LIST,
    p_order_date              IN Purchase_Orders.OrderDate%TYPE DEFAULT SYSDATE,
    p_expected_delivery_date  IN Purchase_Orders.ExpectedDeliveryDate%TYPE DEFAULT NULL,
    p_commit                  IN BOOLEAN DEFAULT TRUE,
    p_new_purchase_order_id   OUT Purchase_Orders.PurchaseOrderID%TYPE
) AS

    e_fk_violation EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_fk_violation, -2291);

    e_check_violation EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_check_violation, -2290);

    CURSOR c_supplier IS
        SELECT SupplierID, SupplierName, Status
          FROM Suppliers
         WHERE SupplierID = p_supplier_id;

    CURSOR c_staff IS
        SELECT StaffID, StaffName, ResignedDate
          FROM Staffs
         WHERE StaffID = p_staff_id;

    r_supplier c_supplier%ROWTYPE;
    r_staff    c_staff%ROWTYPE;

    v_seq            NUMBER;
    v_po_id          Purchase_Orders.PurchaseOrderID%TYPE;
    v_total_amount   NUMBER(14,2) := 0;
    v_line_total     NUMBER(14,2);
    v_item_id        Items.ItemID%TYPE;
    v_duplicate_item VARCHAR2(10);

BEGIN

    SAVEPOINT sp_create_po;

    p_new_purchase_order_id := NULL;

    --------------------------------------------------------------------------
    -- Basic mandatory-field validation
    --------------------------------------------------------------------------

    IF p_supplier_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Supplier ID is required.');
    END IF;

    IF p_staff_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20002, 'Staff ID is required.');
    END IF;

    IF p_lines IS NULL OR p_lines.COUNT = 0 THEN
        RAISE_APPLICATION_ERROR(-20003, 'Purchase order must have at least one line item.');
    END IF;

    IF p_order_date IS NULL THEN
        RAISE_APPLICATION_ERROR(-20004, 'Order date is required.');
    END IF;

    --------------------------------------------------------------------------
    -- Validation: expected delivery date cannot be before order date
    --------------------------------------------------------------------------

    IF p_expected_delivery_date IS NOT NULL
       AND TRUNC(p_expected_delivery_date) < TRUNC(p_order_date) THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'Expected delivery date cannot be before order date.'
        );
    END IF;

    --------------------------------------------------------------------------
    -- Validate supplier using explicit cursor
    --------------------------------------------------------------------------

    OPEN c_supplier;
    FETCH c_supplier INTO r_supplier;

    IF c_supplier%NOTFOUND THEN
        CLOSE c_supplier;
        RAISE_APPLICATION_ERROR(
            -20006,
            'Supplier ' || p_supplier_id || ' does not exist.'
        );
    END IF;

    CLOSE c_supplier;

    IF r_supplier.Status <> 'ACTIVE' THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'Supplier ' || r_supplier.SupplierName ||
            ' is not ACTIVE. Current status: ' || r_supplier.Status
        );
    END IF;

    --------------------------------------------------------------------------
    -- Validate staff using explicit cursor
    --------------------------------------------------------------------------

    OPEN c_staff;
    FETCH c_staff INTO r_staff;

    IF c_staff%NOTFOUND THEN
        CLOSE c_staff;
        RAISE_APPLICATION_ERROR(
            -20008,
            'Staff ' || p_staff_id || ' does not exist.'
        );
    END IF;

    CLOSE c_staff;

    IF r_staff.ResignedDate IS NOT NULL
       AND r_staff.ResignedDate < TRUNC(p_order_date) THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'Staff ' || r_staff.StaffName ||
            ' resigned before this purchase order date.'
        );
    END IF;

    --------------------------------------------------------------------------
    -- Validation: reject duplicate ItemID inside the input collection
    --------------------------------------------------------------------------

    BEGIN
        SELECT ItemID
          INTO v_duplicate_item
          FROM (
                SELECT t.ItemID
                  FROM TABLE(p_lines) t
                 GROUP BY t.ItemID
                HAVING COUNT(*) > 1
               )
         WHERE ROWNUM = 1;

        RAISE_APPLICATION_ERROR(
            -20010,
            'Duplicate ItemID found in PO line collection: ' || v_duplicate_item
        );
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            NULL; -- No duplicate found
    END;

    --------------------------------------------------------------------------
    -- Validate each line item and calculate TotalAmount
    --------------------------------------------------------------------------

    FOR r_line IN (
        SELECT ROWNUM line_no,
               t.ItemID,
               t.QuantityOrdered,
               t.UnitCost
          FROM TABLE(p_lines) t
    ) LOOP

        IF r_line.ItemID IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20011,
                'Line ' || r_line.line_no || ': ItemID cannot be NULL.'
            );
        END IF;

        IF r_line.QuantityOrdered IS NULL OR r_line.QuantityOrdered <= 0 THEN
            RAISE_APPLICATION_ERROR(
                -20012,
                'Line ' || r_line.line_no || ': QuantityOrdered must be greater than 0.'
            );
        END IF;

        -- Purchase_Order_Items.LineTotal check constraint expects exact QuantityOrdered * UnitCost.
        -- To avoid rounding issues, enforce whole-number quantities.
        IF TRUNC(r_line.QuantityOrdered) <> r_line.QuantityOrdered THEN
            RAISE_APPLICATION_ERROR(
                -20013,
                'Line ' || r_line.line_no || ': QuantityOrdered must be a whole number.'
            );
        END IF;

        IF r_line.UnitCost IS NULL OR r_line.UnitCost < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20014,
                'Line ' || r_line.line_no || ': UnitCost must be 0 or greater.'
            );
        END IF;

        -- Validate item exists
        BEGIN
            SELECT ItemID
              INTO v_item_id
              FROM Items
             WHERE ItemID = r_line.ItemID;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(
                    -20015,
                    'Line ' || r_line.line_no || ': Item ' ||
                    r_line.ItemID || ' does not exist.'
                );
        END;

        v_line_total   := ROUND(r_line.QuantityOrdered * r_line.UnitCost, 2);
        v_total_amount := v_total_amount + v_line_total;

    END LOOP;

    v_total_amount := ROUND(v_total_amount, 2);

    --------------------------------------------------------------------------
    -- Generate PurchaseOrderID
    --------------------------------------------------------------------------

    SELECT SEQ_PO_ID.NEXTVAL
      INTO v_seq
      FROM dual;

    v_po_id := 'PO' || LPAD(TO_CHAR(v_seq), 4, '0');

    --------------------------------------------------------------------------
    -- INSERT PO header
    --------------------------------------------------------------------------

    INSERT INTO Purchase_Orders (
        PurchaseOrderID,
        OrderDate,
        ExpectedDeliveryDate,
        ReceivedDate,
        TotalAmount,
        Status,
        SupplierID,
        StaffID
    ) VALUES (
        v_po_id,
        p_order_date,
        p_expected_delivery_date,
        NULL,
        v_total_amount,
        'PENDING',
        p_supplier_id,
        p_staff_id
    );

    --------------------------------------------------------------------------
    -- INSERT PO line items
    --------------------------------------------------------------------------

    FOR r_line IN (
        SELECT t.ItemID,
               t.QuantityOrdered,
               t.UnitCost
          FROM TABLE(p_lines) t
    ) LOOP

        v_line_total := ROUND(r_line.QuantityOrdered * r_line.UnitCost, 2);

        INSERT INTO Purchase_Order_Items (
            PurchaseOrderID,
            ItemID,
            QuantityOrdered,
            QuantityReceived,
            UnitCost,
            LineTotal
        ) VALUES (
            v_po_id,
            r_line.ItemID,
            r_line.QuantityOrdered,
            0,
            r_line.UnitCost,
            v_line_total
        );

    END LOOP;

    p_new_purchase_order_id := v_po_id;

    DBMS_OUTPUT.PUT_LINE('==================================================');
    DBMS_OUTPUT.PUT_LINE('PURCHASE ORDER CREATED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('==================================================');
    DBMS_OUTPUT.PUT_LINE('PO ID          : ' || v_po_id);
    DBMS_OUTPUT.PUT_LINE('Supplier       : ' || r_supplier.SupplierName);
    DBMS_OUTPUT.PUT_LINE('Staff          : ' || r_staff.StaffName);
    DBMS_OUTPUT.PUT_LINE('Order Date     : ' || TO_CHAR(p_order_date, 'YYYY-MM-DD'));
    DBMS_OUTPUT.PUT_LINE(
        'Expected Date  : ' ||
        NVL(TO_CHAR(p_expected_delivery_date, 'YYYY-MM-DD'), 'Not set')
    );
    DBMS_OUTPUT.PUT_LINE('Total Amount   : RM ' || TO_CHAR(v_total_amount, '999,999,990.00'));
    DBMS_OUTPUT.PUT_LINE('Status         : PENDING');
    DBMS_OUTPUT.PUT_LINE('==================================================');

    IF p_commit THEN
        COMMIT;
    END IF;

EXCEPTION
    WHEN e_fk_violation THEN
        ROLLBACK TO sp_create_po;
        RAISE_APPLICATION_ERROR(
            -20990,
            'Foreign key violation while creating purchase order. ' ||
            'Check supplier/staff/item. ' || SQLERRM
        );

    WHEN e_check_violation THEN
        ROLLBACK TO sp_create_po;
        RAISE_APPLICATION_ERROR(
            -20991,
            'Check constraint violation while creating purchase order. ' || SQLERRM
        );

    WHEN OTHERS THEN
        ROLLBACK TO sp_create_po;
        RAISE;

END SP_CREATE_PURCHASE_ORDER;
/

SHOW ERRORS PROCEDURE SP_CREATE_PURCHASE_ORDER;



-- ============================================================================
-- 5. STORED PROCEDURE 2: SP_ASSIGN_DELIVERY_TO_ORDER
-- ============================================================================
-- Purpose:
--   Assign a delivery company to a delivery-type order and create DELIVERIES row.
--
-- Actions:
--   ASSIGN          = INSERT new delivery record
--   RESCHEDULE      = UPDATE scheduled delivery date
--   DELETE_PENDING  = DELETE delivery record only if status is PENDING
--
-- Validation:
--   - Order must exist.
--   - Order must be delivery type.
--   - Order must not be cancelled.
--   - Order must not already have a delivery record for ASSIGN.
--   - Delivery company must exist and must be ACTIVE.
--   - Scheduled date cannot be before order date.
--   - Delivery fee cannot be negative.
--   - Address/city/state/postcode are required for ASSIGN.
--
-- Sequence:
--   SEQ_DELIVERY_ID generates matching DeliveryID and TrackingNo.
--   Example:
--     Sequence value 7498
--     DeliveryID  = D7498
--     TrackingNo  = TRK00007498
-- ============================================================================

CREATE OR REPLACE PROCEDURE SP_ASSIGN_DELIVERY_TO_ORDER (
    p_order_id                 IN Orders.OrderID%TYPE,
    p_delivery_company_id      IN Delivery_Companies.DeliveryCompanyID%TYPE DEFAULT NULL,
    p_scheduled_delivery_date  IN Deliveries.ScheduledDeliveryDate%TYPE DEFAULT NULL,
    p_delivery_fee             IN Deliveries.DeliveryFee%TYPE DEFAULT 0,
    p_delivery_address         IN Deliveries.DeliveryAddress%TYPE DEFAULT NULL,
    p_city                     IN Deliveries.City%TYPE DEFAULT NULL,
    p_state                    IN Deliveries.State%TYPE DEFAULT NULL,
    p_postcode                 IN Deliveries.PostCode%TYPE DEFAULT NULL,
    p_action                   IN VARCHAR2 DEFAULT 'ASSIGN',
    p_commit                   IN BOOLEAN DEFAULT TRUE,
    p_new_delivery_id          OUT Deliveries.DeliveryID%TYPE
) AS

    e_fk_violation EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_fk_violation, -2291);

    e_fk_child EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_fk_child, -2292);

    e_unique_violation EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_unique_violation, -1);

    e_check_violation EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_check_violation, -2290);

    e_resource_busy EXCEPTION;
    PRAGMA EXCEPTION_INIT(e_resource_busy, -54);

    CURSOR c_order IS
        SELECT OrderID,
               FulfillmentType,
               OrderStatus,
               CAST(OrderDateTime AS DATE) OrderDateOnly
          FROM Orders
         WHERE OrderID = p_order_id;

    CURSOR c_company IS
        SELECT DeliveryCompanyID,
               CompanyName,
               Status
          FROM Delivery_Companies
         WHERE DeliveryCompanyID = p_delivery_company_id;

    r_order   c_order%ROWTYPE;
    r_company c_company%ROWTYPE;

    v_action                 VARCHAR2(20);
    v_existing_delivery_id   Deliveries.DeliveryID%TYPE;
    v_existing_status        Deliveries.Status%TYPE;
    v_has_delivery           BOOLEAN := FALSE;

	v_delivery_id_seq		 NUMBER;
	v_tracking_no_seq		 NUMBER;
    v_delivery_id            Deliveries.DeliveryID%TYPE;
    v_tracking_no            Deliveries.TrackingNo%TYPE;
    v_same_day_count         NUMBER;

BEGIN

    SAVEPOINT sp_assign_delivery;

    p_new_delivery_id := NULL;

    v_action := UPPER(TRIM(NVL(p_action, 'ASSIGN')));

    --------------------------------------------------------------------------
    -- Basic validation
    --------------------------------------------------------------------------

    IF p_order_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20020, 'Order ID is required.');
    END IF;

    IF v_action NOT IN ('ASSIGN', 'RESCHEDULE', 'DELETE_PENDING') THEN
        RAISE_APPLICATION_ERROR(
            -20021,
            'Invalid action. Use ASSIGN, RESCHEDULE or DELETE_PENDING.'
        );
    END IF;

    --------------------------------------------------------------------------
    -- Validate order using explicit cursor
    --------------------------------------------------------------------------

    OPEN c_order;
    FETCH c_order INTO r_order;

    IF c_order%NOTFOUND THEN
        CLOSE c_order;
        RAISE_APPLICATION_ERROR(
            -20022,
            'Order ' || p_order_id || ' does not exist.'
        );
    END IF;

    CLOSE c_order;

    IF r_order.OrderStatus = 'CANCELLED' THEN
        RAISE_APPLICATION_ERROR(
            -20023,
            'Order ' || p_order_id || ' is cancelled. Cannot assign or modify delivery.'
        );
    END IF;

    IF r_order.FulfillmentType <> 'DELIVERY' THEN
        RAISE_APPLICATION_ERROR(
            -20024,
            'Order ' || p_order_id || ' is not a delivery-type order.'
        );
    END IF;

    --------------------------------------------------------------------------
    -- Check whether order already has delivery record
    -- FOR UPDATE locks the delivery row if it exists.
    --------------------------------------------------------------------------

    BEGIN
        SELECT DeliveryID,
               Status
          INTO v_existing_delivery_id,
               v_existing_status
          FROM Deliveries
         WHERE OrderID = p_order_id
         FOR UPDATE OF DeliveryID;

        v_has_delivery := TRUE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_has_delivery := FALSE;
    END;

    IF v_action = 'ASSIGN' AND v_has_delivery THEN
        RAISE_APPLICATION_ERROR(
            -20025,
            'Order ' || p_order_id ||
            ' already has delivery record: ' || v_existing_delivery_id ||
            '. Use RESCHEDULE or DELETE_PENDING.'
        );
    END IF;

    IF v_action IN ('RESCHEDULE', 'DELETE_PENDING') AND NOT v_has_delivery THEN
        RAISE_APPLICATION_ERROR(
            -20026,
            'No delivery record exists for order ' || p_order_id || '.'
        );
    END IF;

    --------------------------------------------------------------------------
    -- ACTION: RESCHEDULE
    --------------------------------------------------------------------------

    IF v_action = 'RESCHEDULE' THEN

        IF p_scheduled_delivery_date IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20027,
                'Scheduled delivery date is required for RESCHEDULE.'
            );
        END IF;

        IF TRUNC(p_scheduled_delivery_date) < TRUNC(r_order.OrderDateOnly) THEN
            RAISE_APPLICATION_ERROR(
                -20028,
                'Scheduled delivery date cannot be before order date.'
            );
        END IF;

        UPDATE Deliveries
           SET ScheduledDeliveryDate = p_scheduled_delivery_date
         WHERE OrderID = p_order_id;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20029,
                'Unable to reschedule delivery. No row updated.'
            );
        END IF;

        p_new_delivery_id := v_existing_delivery_id;

        DBMS_OUTPUT.PUT_LINE('==================================================');
        DBMS_OUTPUT.PUT_LINE('DELIVERY RESCHEDULED SUCCESSFULLY');
        DBMS_OUTPUT.PUT_LINE('==================================================');
        DBMS_OUTPUT.PUT_LINE('Delivery ID : ' || v_existing_delivery_id);
        DBMS_OUTPUT.PUT_LINE('Order ID    : ' || p_order_id);
        DBMS_OUTPUT.PUT_LINE(
            'New Date    : ' || TO_CHAR(p_scheduled_delivery_date, 'YYYY-MM-DD')
        );
        DBMS_OUTPUT.PUT_LINE('==================================================');

    --------------------------------------------------------------------------
    -- ACTION: DELETE_PENDING
    --------------------------------------------------------------------------

    ELSIF v_action = 'DELETE_PENDING' THEN

        IF v_existing_status <> 'PENDING' THEN
            RAISE_APPLICATION_ERROR(
                -20030,
                'Only PENDING deliveries can be deleted. Current status: ' ||
                v_existing_status
            );
        END IF;

        DELETE FROM Deliveries
         WHERE DeliveryID = v_existing_delivery_id;

        IF SQL%ROWCOUNT = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20031,
                'Unable to delete delivery. No row deleted.'
            );
        END IF;

        p_new_delivery_id := v_existing_delivery_id;

        DBMS_OUTPUT.PUT_LINE('==================================================');
        DBMS_OUTPUT.PUT_LINE('PENDING DELIVERY DELETED SUCCESSFULLY');
        DBMS_OUTPUT.PUT_LINE('==================================================');
        DBMS_OUTPUT.PUT_LINE('Delivery ID : ' || v_existing_delivery_id);
        DBMS_OUTPUT.PUT_LINE('Order ID    : ' || p_order_id);
        DBMS_OUTPUT.PUT_LINE('==================================================');

    --------------------------------------------------------------------------
    -- ACTION: ASSIGN
    --------------------------------------------------------------------------

    ELSE

        IF p_delivery_company_id IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20032,
                'Delivery Company ID is required for ASSIGN.'
            );
        END IF;

        IF p_scheduled_delivery_date IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20033,
                'Scheduled delivery date is required for ASSIGN.'
            );
        END IF;

        IF p_delivery_address IS NULL
           OR p_city IS NULL
           OR p_state IS NULL
           OR p_postcode IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20034,
                'Delivery address, city, state and postcode are required for ASSIGN.'
            );
        END IF;

        IF p_delivery_fee IS NULL OR p_delivery_fee < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20035,
                'Delivery fee must be 0 or greater.'
            );
        END IF;

        -- Your DDL uses NUMBER(5) postcode with a 5-digit regex check.
        -- This validation avoids inserting a 4-digit numeric postcode.
        IF p_postcode NOT BETWEEN 10000 AND 99999 THEN
            RAISE_APPLICATION_ERROR(
                -20036,
                'Postcode must be a valid 5-digit postcode, e.g. 50000.'
            );
        END IF;

        IF TRUNC(p_scheduled_delivery_date) < TRUNC(r_order.OrderDateOnly) THEN
            RAISE_APPLICATION_ERROR(
                -20037,
                'Scheduled delivery date cannot be before order date.'
            );
        END IF;

        ----------------------------------------------------------------------
        -- Validate delivery company using explicit cursor
        ----------------------------------------------------------------------

        OPEN c_company;
        FETCH c_company INTO r_company;

        IF c_company%NOTFOUND THEN
            CLOSE c_company;
            RAISE_APPLICATION_ERROR(
                -20038,
                'Delivery company ' || p_delivery_company_id || ' does not exist.'
            );
        END IF;

        CLOSE c_company;

        IF r_company.Status <> 'ACTIVE' THEN
            RAISE_APPLICATION_ERROR(
                -20039,
                'Delivery company ' || r_company.CompanyName ||
                ' is not ACTIVE. Current status: ' || r_company.Status
            );
        END IF;

        ----------------------------------------------------------------------
        -- Simple capacity retrieval for decision support
        -- Uses IDX_DELIVERIES_COMPANY_DATE if available.
        ----------------------------------------------------------------------

        SELECT COUNT(*)
          INTO v_same_day_count
          FROM Deliveries
         WHERE DeliveryCompanyID = p_delivery_company_id
           AND ScheduledDeliveryDate = p_scheduled_delivery_date;

        IF v_same_day_count > 100 THEN
            DBMS_OUTPUT.PUT_LINE(
                'WARNING: ' || r_company.CompanyName ||
                ' already has ' || v_same_day_count ||
                ' deliveries scheduled on ' ||
                TO_CHAR(p_scheduled_delivery_date, 'YYYY-MM-DD') || '.'
            );
        END IF;

        ----------------------------------------------------------------------
        -- Generate DeliveryID and TrackingNo from same sequence value
        ----------------------------------------------------------------------

        SELECT SEQ_DELIVERY_ID.NEXTVAL
          INTO v_delivery_id_seq
          FROM dual;
		  
		SELECT SEQ_TRACKING_NO.NEXTVAL
		  INTO v_tracking_no_seq
		  FROM dual;

        v_delivery_id := 'D' || LPAD(TO_CHAR(v_delivery_id_seq), 4, '0');
        v_tracking_no := 'TRK' || LPAD(TO_CHAR(v_tracking_no_seq), 8, '0');

        ----------------------------------------------------------------------
        -- INSERT delivery record
        ----------------------------------------------------------------------

        INSERT INTO Deliveries (
            DeliveryID,
            DeliveryAddress,
            City,
            State,
            PostCode,
            TrackingNo,
            DeliveryFee,
            ScheduledDeliveryDate,
            DeliveredDateTime,
            Status,
            OrderID,
            DeliveryCompanyID
        ) VALUES (
            v_delivery_id,
            p_delivery_address,
            p_city,
            p_state,
            p_postcode,
            v_tracking_no,
            p_delivery_fee,
            p_scheduled_delivery_date,
            NULL,
            'PENDING',
            p_order_id,
            p_delivery_company_id
        );

        p_new_delivery_id := v_delivery_id;

        DBMS_OUTPUT.PUT_LINE('==================================================');
        DBMS_OUTPUT.PUT_LINE('DELIVERY ASSIGNED SUCCESSFULLY');
        DBMS_OUTPUT.PUT_LINE('==================================================');
        DBMS_OUTPUT.PUT_LINE('Delivery ID   : ' || v_delivery_id);
        DBMS_OUTPUT.PUT_LINE('Tracking No   : ' || v_tracking_no);
        DBMS_OUTPUT.PUT_LINE('Order ID      : ' || p_order_id);
        DBMS_OUTPUT.PUT_LINE('Company       : ' || r_company.CompanyName);
        DBMS_OUTPUT.PUT_LINE(
            'Scheduled On  : ' || TO_CHAR(p_scheduled_delivery_date, 'YYYY-MM-DD')
        );
        DBMS_OUTPUT.PUT_LINE('Delivery Fee  : RM ' || TO_CHAR(p_delivery_fee, '999,999,990.00'));
        DBMS_OUTPUT.PUT_LINE('Status        : PENDING');
        DBMS_OUTPUT.PUT_LINE('==================================================');

    END IF;

    IF p_commit THEN
        COMMIT;
    END IF;

EXCEPTION
    WHEN e_resource_busy THEN
        ROLLBACK TO sp_assign_delivery;
        RAISE_APPLICATION_ERROR(
            -20992,
            'Delivery record is locked by another session. Please try again.'
        );

    WHEN e_unique_violation THEN
        ROLLBACK TO sp_assign_delivery;
        RAISE_APPLICATION_ERROR(
            -20993,
            'Duplicate delivery assignment or tracking conflict. ' || SQLERRM
        );

    WHEN e_fk_violation THEN
        ROLLBACK TO sp_assign_delivery;
        RAISE_APPLICATION_ERROR(
            -20994,
            'Foreign key violation while assigning delivery. ' ||
            'Check order/delivery company. ' || SQLERRM
        );

    WHEN e_fk_child THEN
        ROLLBACK TO sp_assign_delivery;
        RAISE_APPLICATION_ERROR(
            -20995,
            'Cannot delete delivery because related child records exist, ' ||
            'for example feedback records. ' || SQLERRM
        );

    WHEN e_check_violation THEN
        ROLLBACK TO sp_assign_delivery;
        RAISE_APPLICATION_ERROR(
            -20996,
            'Check constraint violation while assigning delivery. ' || SQLERRM
        );

    WHEN OTHERS THEN
        ROLLBACK TO sp_assign_delivery;
        RAISE;

END SP_ASSIGN_DELIVERY_TO_ORDER;
/

SHOW ERRORS PROCEDURE SP_ASSIGN_DELIVERY_TO_ORDER;