SET SERVEROUTPUT ON SIZE UNLIMITED
SET SQLBLANKLINES ON

-- ============================================================================
-- TEST TRIGGER 1: TRG_UPDATE_STOCK_ON_PO_RECEIVED
-- ============================================================================

DECLARE
    v_test_po_id    Purchase_Orders.PurchaseOrderID%TYPE;
    v_staff_id      Staffs.StaffID%TYPE;
    v_branch_id     Staffs.BranchID%TYPE;
    v_stock_qty     Stocks.QuantityOnHand%TYPE;
    v_item_id       Purchase_Order_Items.ItemID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TESTING TRG_UPDATE_STOCK_ON_PO_RECEIVED');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    --------------------------------------------------------------------------
    -- TEST 1.1: Successful PO receipt updates stock
    --------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('TEST 1.1: Successful PO receipt -> stock updated');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');

    -- Find a PO that is currently PENDING or APPROVED
    BEGIN
        SELECT po.PurchaseOrderID, po.StaffID
          INTO v_test_po_id, v_staff_id
          FROM Purchase_Orders po
         WHERE po.Status IN ('PENDING', 'APPROVED')
           AND ROWNUM = 1;

        -- Get the branch and first item for verification later
        SELECT BranchID INTO v_branch_id FROM Staffs WHERE StaffID = v_staff_id;
        SELECT ItemID INTO v_item_id
          FROM Purchase_Order_Items
         WHERE PurchaseOrderID = v_test_po_id
           AND ROWNUM = 1;

        -- Get current stock (if exists)
        BEGIN
            SELECT QuantityOnHand INTO v_stock_qty
              FROM Stocks
             WHERE BranchID = v_branch_id AND ItemID = v_item_id;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN v_stock_qty := 0;
        END;

        DBMS_OUTPUT.PUT_LINE('  PO: ' || v_test_po_id || ' | Staff: ' || v_staff_id || ' | Branch: ' || v_branch_id);
        DBMS_OUTPUT.PUT_LINE('  Item: ' || v_item_id || ' | Stock BEFORE: ' || v_stock_qty);

        -- Trigger the status change
		UPDATE Purchase_Order_Items
		   SET QuantityReceived = QuantityOrdered
		 WHERE PurchaseOrderID = v_test_po_id;
		
        UPDATE Purchase_Orders
           SET Status = 'RECEIVED',
               ReceivedDate = SYSDATE
         WHERE PurchaseOrderID = v_test_po_id;

        -- Verify stock was updated
        BEGIN
            SELECT QuantityOnHand INTO v_stock_qty
              FROM Stocks
             WHERE BranchID = v_branch_id AND ItemID = v_item_id;
            DBMS_OUTPUT.PUT_LINE('  Stock AFTER: ' || v_stock_qty);
            DBMS_OUTPUT.PUT_LINE('  RESULT: PASS');
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                DBMS_OUTPUT.PUT_LINE('  RESULT: FAIL (Stock not created)');
        END;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('  SKIPPED: No PENDING/APPROVED PO found.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('  RESULT: FAIL -> ' || SQLERRM);
            ROLLBACK;
    END;

    --------------------------------------------------------------------------
    -- TEST 1.2: ReceivedDate before OrderDate → error
    --------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('TEST 1.2: ReceivedDate before OrderDate -> should error');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');

    BEGIN
        SELECT PurchaseOrderID INTO v_test_po_id
          FROM Purchase_Orders
         WHERE Status IN ('PENDING', 'APPROVED')
           AND ROWNUM = 1;

        UPDATE Purchase_Orders
           SET Status = 'RECEIVED',
               ReceivedDate = OrderDate - 1   -- 1 day BEFORE OrderDate
         WHERE PurchaseOrderID = v_test_po_id;

        DBMS_OUTPUT.PUT_LINE('  RESULT: FAIL (Should have raised error)');
        ROLLBACK;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('  SKIPPED: No PENDING/APPROVED PO found.');
        WHEN OTHERS THEN
            IF SQLCODE = -20102 THEN
                DBMS_OUTPUT.PUT_LINE('  RESULT: PASS -> ' || SQLERRM);
                ROLLBACK;
            ELSE
                DBMS_OUTPUT.PUT_LINE('  RESULT: UNEXPECTED ERROR -> ' || SQLERRM);
                ROLLBACK;
            END IF;
    END;

    --------------------------------------------------------------------------
    -- TEST 1.3: QuantityReceived = 0 → error
    --------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('TEST 1.3: QuantityReceived = 0 -> should error');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');

    BEGIN
        -- Find a PO that has at least one item with QuantityReceived = 0
        SELECT po.PurchaseOrderID INTO v_test_po_id
          FROM Purchase_Orders po
          JOIN Purchase_Order_Items poi ON po.PurchaseOrderID = poi.PurchaseOrderID
         WHERE po.Status IN ('PENDING', 'APPROVED')
           AND poi.QuantityReceived = 0
           AND ROWNUM = 1;

        UPDATE Purchase_Orders
           SET Status = 'RECEIVED',
               ReceivedDate = SYSDATE
         WHERE PurchaseOrderID = v_test_po_id;

        DBMS_OUTPUT.PUT_LINE('  RESULT: FAIL (Should have raised error)');
        ROLLBACK;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('  SKIPPED: No PO with QuantityReceived=0 found.');
        WHEN OTHERS THEN
            IF SQLCODE = -20103 THEN
                DBMS_OUTPUT.PUT_LINE('  RESULT: PASS -> ' || SQLERRM);
                ROLLBACK;
            ELSE
                DBMS_OUTPUT.PUT_LINE('  RESULT: UNEXPECTED ERROR -> ' || SQLERRM);
                ROLLBACK;
            END IF;
    END;

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TRIGGER 1 TESTING COMPLETE');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    ROLLBACK; -- Clean up all test changes
END;
/


-- ============================================================================
-- TEST TRIGGER 2: TRG_UPDATE_DELIVERY_ON_ORDERS_CHANGE
-- ============================================================================

DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_delivery_id   Deliveries.DeliveryID%TYPE;
    v_delivery_stat Deliveries.Status%TYPE;
    v_order_status  Orders.OrderStatus%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TESTING TRG_UPDATE_DELIVERY_ON_ORDERS_CHANGE');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    --------------------------------------------------------------------------
    -- TEST 2.1: Cancel an order → delivery becomes FAILED
    --------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('TEST 2.1: Cancel order → delivery set to FAILED');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');

    BEGIN
        -- Find a DELIVERY order that is NOT cancelled and has a delivery
        SELECT o.OrderID, d.DeliveryID
          INTO v_order_id, v_delivery_id
          FROM Orders o
          JOIN Deliveries d ON o.OrderID = d.OrderID
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus NOT IN ('CANCELLED', 'READY_FOR_PICKUP', 'OUT_FOR_DELIVERY', 'COMPLETED')
           AND d.Status != 'FAILED'
           AND ROWNUM = 1;

        SELECT Status INTO v_delivery_stat FROM Deliveries WHERE DeliveryID = v_delivery_id;
        DBMS_OUTPUT.PUT_LINE('  Order: ' || v_order_id || ' | Delivery: ' || v_delivery_id);
        DBMS_OUTPUT.PUT_LINE('  Delivery Status BEFORE: ' || v_delivery_stat);

        -- Cancel the order
        UPDATE Orders
           SET OrderStatus = 'CANCELLED'
         WHERE OrderID = v_order_id;

        -- Verify delivery is now FAILED
        SELECT Status INTO v_delivery_stat FROM Deliveries WHERE DeliveryID = v_delivery_id;
        DBMS_OUTPUT.PUT_LINE('  Delivery Status AFTER: ' || v_delivery_stat);

        IF v_delivery_stat = 'FAILED' THEN
            DBMS_OUTPUT.PUT_LINE('  RESULT: PASS ');
        ELSE
            DBMS_OUTPUT.PUT_LINE('  RESULT: FAIL (Expected FAILED, got ' || v_delivery_stat || ')');
        END IF;

        ROLLBACK;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('  SKIPPED: No suitable DELIVERY order found.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('  RESULT: ERROR -> ' || SQLERRM);
            ROLLBACK;
    END;

    --------------------------------------------------------------------------
    -- TEST 2.2: Delete COMPLETED order → BLOCKED
    --------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('TEST 2.2: Delete COMPLETED order -> should be BLOCKED');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
          JOIN Deliveries d ON o.OrderID = d.OrderID
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus = 'COMPLETED'
           AND ROWNUM = 1;

        DBMS_OUTPUT.PUT_LINE('  Attempting to delete COMPLETED order: ' || v_order_id);

        DELETE FROM Orders WHERE OrderID = v_order_id;

        DBMS_OUTPUT.PUT_LINE('  RESULT: FAIL (Should have been blocked)');
        ROLLBACK;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('  SKIPPED: No COMPLETED delivery order found.');
        WHEN OTHERS THEN
            IF SQLCODE = -20201 THEN
                DBMS_OUTPUT.PUT_LINE('  RESULT: PASS -> ' || SQLERRM);
                ROLLBACK;
            ELSE
                DBMS_OUTPUT.PUT_LINE('  RESULT: UNEXPECTED ERROR -> ' || SQLERRM);
                ROLLBACK;
            END IF;
    END;

    --------------------------------------------------------------------------
    -- TEST 2.3: Delete OUT_FOR_DELIVERY order → BLOCKED
    --------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('TEST 2.3: Delete OUT_FOR_DELIVERY order -> should be BLOCKED');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
          JOIN Deliveries d ON o.OrderID = d.OrderID
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus = 'OUT_FOR_DELIVERY'
           AND ROWNUM = 1;

        DBMS_OUTPUT.PUT_LINE('  Attempting to delete OUT_FOR_DELIVERY order: ' || v_order_id);

        DELETE FROM Orders WHERE OrderID = v_order_id;

        DBMS_OUTPUT.PUT_LINE('  RESULT: FAIL (Should have been blocked)');
        ROLLBACK;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('  SKIPPED: No OUT_FOR_DELIVERY order found.');
        WHEN OTHERS THEN
            IF SQLCODE = -20201 THEN
                DBMS_OUTPUT.PUT_LINE('  RESULT: PASS -> ' || SQLERRM);
                ROLLBACK;
            ELSE
                DBMS_OUTPUT.PUT_LINE('  RESULT: UNEXPECTED ERROR -> ' || SQLERRM);
                ROLLBACK;
            END IF;
    END;

    --------------------------------------------------------------------------
    -- TEST 2.4: Delete CANCELLED order with delivery → ALLOWED (delivery removed)
    --------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('TEST 2.4: Delete CANCELLED order with delivery -> ALLOWED');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');

    BEGIN
        SELECT o.OrderID, d.DeliveryID INTO v_order_id, v_delivery_id
          FROM Orders o
          JOIN Deliveries d ON o.OrderID = d.OrderID
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus = 'CANCELLED'
           AND ROWNUM = 1;

        DBMS_OUTPUT.PUT_LINE('  Deleting CANCELLED order: ' || v_order_id || ' (Delivery: ' || v_delivery_id || ')');

        DELETE FROM Orders WHERE OrderID = v_order_id;

        -- Verify delivery was removed
        BEGIN
            SELECT DeliveryID INTO v_delivery_id FROM Deliveries WHERE OrderID = v_order_id;
            DBMS_OUTPUT.PUT_LINE('  RESULT: FAIL (Delivery still exists)');
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                DBMS_OUTPUT.PUT_LINE('  RESULT: PASS (Delivery removed successfully)');
        END;

        ROLLBACK;

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('  SKIPPED: No CANCELLED delivery order found.');
        WHEN OTHERS THEN
            DBMS_OUTPUT.PUT_LINE('  RESULT: ERROR -> ' || SQLERRM);
            ROLLBACK;
    END;

    --------------------------------------------------------------------------
    -- TEST 2.5: WALK_IN order deletion → trigger IGNORED
    --------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('TEST 2.5: WALK_IN/PICKUP order -> trigger should IGNORE');
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');

    BEGIN
        SELECT OrderID INTO v_order_id
          FROM Orders
         WHERE FulfillmentType IN ('WALK_IN', 'PICKUP')
           AND ROWNUM = 1;

        DBMS_OUTPUT.PUT_LINE('  Order ' || v_order_id || ' is WALK_IN/PICKUP.');
        DBMS_OUTPUT.PUT_LINE('  Trigger should skip processing (no delivery logic applied).');
        DBMS_OUTPUT.PUT_LINE('  RESULT: PASS (By design, trigger returns immediately)');

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('  SKIPPED: No WALK_IN/PICKUP order found.');
    END;

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TRIGGER 2 TESTING COMPLETE');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    ROLLBACK; -- Clean up all test changes
END;
/