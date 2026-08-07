SET SERVEROUTPUT ON SIZE UNLIMITED

-- ============================================================================
-- BEFORE TESTING: Verify prerequisites exist
-- ============================================================================
-- Make sure these objects exist from the previous script:
--   TYPE T_PO_LINE_ITEM
--   TYPE T_PO_LINE_ITEM_LIST
--   SEQUENCE SEQ_PO_ID
--   SEQUENCE SEQ_DELIVERY_ID
--   PROCEDURE SP_CREATE_PURCHASE_ORDER
--   PROCEDURE SP_ASSIGN_DELIVERY_TO_ORDER
-- ============================================================================

DECLARE
    v_count NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('PRE-TEST VALIDATION');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SELECT COUNT(*) INTO v_count FROM user_types WHERE type_name = 'T_PO_LINE_ITEM';
    DBMS_OUTPUT.PUT_LINE('T_PO_LINE_ITEM exists: ' || CASE WHEN v_count > 0 THEN 'YES' ELSE 'NO - RUN SETUP FIRST' END);

    SELECT COUNT(*) INTO v_count FROM user_sequences WHERE sequence_name = 'SEQ_PO_ID';
    DBMS_OUTPUT.PUT_LINE('SEQ_PO_ID exists: ' || CASE WHEN v_count > 0 THEN 'YES' ELSE 'NO - RUN SETUP FIRST' END);

    SELECT COUNT(*) INTO v_count FROM user_sequences WHERE sequence_name = 'SEQ_DELIVERY_ID';
    DBMS_OUTPUT.PUT_LINE('SEQ_DELIVERY_ID exists: ' || CASE WHEN v_count > 0 THEN 'YES' ELSE 'NO - RUN SETUP FIRST' END);

    SELECT COUNT(*) INTO v_count FROM user_procedures WHERE object_name = 'SP_CREATE_PURCHASE_ORDER';
    DBMS_OUTPUT.PUT_LINE('SP_CREATE_PURCHASE_ORDER exists: ' || CASE WHEN v_count > 0 THEN 'YES' ELSE 'NO - RUN SETUP FIRST' END);

    SELECT COUNT(*) INTO v_count FROM user_procedures WHERE object_name = 'SP_ASSIGN_DELIVERY_TO_ORDER';
    DBMS_OUTPUT.PUT_LINE('SP_ASSIGN_DELIVERY_TO_ORDER exists: ' || CASE WHEN v_count > 0 THEN 'YES' ELSE 'NO - RUN SETUP FIRST' END);

    SELECT COUNT(*) INTO v_count FROM Suppliers WHERE Status = 'ACTIVE';
    DBMS_OUTPUT.PUT_LINE('Active Suppliers: ' || v_count);

    SELECT COUNT(*) INTO v_count FROM Suppliers WHERE Status = 'INACTIVE';
    DBMS_OUTPUT.PUT_LINE('Inactive Suppliers: ' || v_count);

    SELECT COUNT(*) INTO v_count FROM Delivery_Companies WHERE Status = 'ACTIVE';
    DBMS_OUTPUT.PUT_LINE('Active Delivery Companies: ' || v_count);

    SELECT COUNT(*) INTO v_count FROM Delivery_Companies WHERE Status = 'INACTIVE';
    DBMS_OUTPUT.PUT_LINE('Inactive Delivery Companies: ' || v_count);

    SELECT COUNT(*) INTO v_count FROM Items;
    DBMS_OUTPUT.PUT_LINE('Total Items: ' || v_count);

    DBMS_OUTPUT.PUT_LINE('============================================================');
END;
/


-- ============================================================================
-- ============================================================================
-- SECTION A: TESTING SP_CREATE_PURCHASE_ORDER
-- ============================================================================
-- ============================================================================


-- ============================================================================
-- TEST A1: Happy Path - Create PO with 3 line items (Active Supplier SUP001)
-- Expected: SUCCESS - PO created with calculated total
-- Items based on existing PO patterns:
--   I0001 (Beras Super 5kg) cost ~12.85
--   I0003 (Tepung Gandum 1kg) cost ~2.72
--   I0008 (Beras Basmathi 5kg) cost ~13.04
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A1: Happy Path - 3 items, Active Supplier SUP001');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 200, 12.85),
            T_PO_LINE_ITEM('I0003', 350, 2.72),
            T_PO_LINE_ITEM('I0008', 150, 13.04)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 7,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - New PO ID = ' || v_new_po_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A2: Happy Path - Create PO with 5 line items (Active Supplier SUP004)
-- Expected: SUCCESS - PO created
-- Items based on frozen/canned goods supplier pattern:
--   I0025 (Sardin 425g) cost ~4.50
--   I0026 (Tuna Chunk 185g) cost ~2.84
--   I0028 (Jagung Manis 425g) cost ~6.30
--   I0030 (Baked Beans 415g) cost ~4.80
--   I0033 (Cendawan Sup 300g) cost ~2.60
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A2: Happy Path - 5 items, Active Supplier SUP004');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP004',
        p_staff_id               => 'S0035',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0025', 120, 4.50),
            T_PO_LINE_ITEM('I0026', 200, 2.84),
            T_PO_LINE_ITEM('I0028', 80, 6.30),
            T_PO_LINE_ITEM('I0030', 150, 4.80),
            T_PO_LINE_ITEM('I0033', 100, 2.60)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - New PO ID = ' || v_new_po_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A3: Happy Path - Create PO with single line item (Active Supplier SUP002)
-- Expected: SUCCESS - PO created with 1 item
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A3: Happy Path - Single item, Active Supplier SUP002');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP002',
        p_staff_id               => 'S0042',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0012', 250, 2.05)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 4,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - New PO ID = ' || v_new_po_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A4: Happy Path - Create PO with NULL expected delivery date
-- Expected: SUCCESS - PO created, ExpectedDeliveryDate is NULL
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A4: Happy Path - NULL expected delivery date');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP003',
        p_staff_id               => 'S0013',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0005', 100, 4.20),
            T_PO_LINE_ITEM('I0006', 80, 4.60)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => NULL,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - New PO ID = ' || v_new_po_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A5: Happy Path - Create PO with large quantity order
-- Expected: SUCCESS - Simulates bulk ordering pattern from existing data
-- Based on PO0001 which had quantities like 490, 564, 477
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A5: Happy Path - Large quantity bulk order');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S0005',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0101', 490, 4.65),
            T_PO_LINE_ITEM('I0102', 564, 4.49),
            T_PO_LINE_ITEM('I0103', 477, 4.40),
            T_PO_LINE_ITEM('I0024', 407, 1.82)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 10,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - New PO ID = ' || v_new_po_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A6: VALIDATION - INACTIVE Supplier (SUP012 - Legacy Foods Sdn Bhd)
-- Expected: FAILED - Supplier is INACTIVE
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A6: VALIDATION - INACTIVE Supplier SUP012');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with inactive supplier error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP012',
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 50, 12.85)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A7: VALIDATION - Non-existent Supplier
-- Expected: FAILED - Supplier does not exist
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A7: VALIDATION - Non-existent Supplier SUP999');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with supplier not found error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP999',
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 50, 12.85)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A8: VALIDATION - Non-existent Staff
-- Expected: FAILED - Staff does not exist
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A8: VALIDATION - Non-existent Staff S9999');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with staff not found error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S9999',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 50, 12.85)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A9: VALIDATION - Expected date BEFORE order date
-- Expected: FAILED - Date validation error
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A9: VALIDATION - Expected date before order date');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with date validation error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 50, 12.85)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE - 3,  -- 3 days BEFORE order date
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A10: VALIDATION - Non-existent Item in line
-- Expected: FAILED - Item not found
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A10: VALIDATION - Non-existent Item I9999');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with item not found error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 50, 12.85),
            T_PO_LINE_ITEM('I9999', 30, 5.00)   -- Invalid item
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A11: VALIDATION - Quantity is ZERO
-- Expected: FAILED - Quantity must be > 0
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A11: VALIDATION - Zero quantity');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with quantity validation error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 0, 12.85)   -- Zero quantity
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A12: VALIDATION - Negative quantity
-- Expected: FAILED - Quantity must be > 0
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A12: VALIDATION - Negative quantity');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with quantity validation error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP002',
        p_staff_id               => 'S0042',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0003', -10, 2.72)   -- Negative quantity
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A13: VALIDATION - Negative unit cost
-- Expected: FAILED - UnitCost must be >= 0
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A13: VALIDATION - Negative unit cost');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with cost validation error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP003',
        p_staff_id               => 'S0013',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0005', 50, -4.20)   -- Negative cost
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A14: VALIDATION - Empty line collection
-- Expected: FAILED - Must have at least one line item
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A14: VALIDATION - Empty line collection');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with empty collection error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(),  -- Empty collection
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A15: VALIDATION - NULL line collection
-- Expected: FAILED - Must have at least one line item
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A15: VALIDATION - NULL line collection');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with NULL collection error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S0050',
        p_lines                  => NULL,  -- NULL collection
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A16: VALIDATION - Duplicate items in line collection
-- Expected: FAILED - Duplicate ItemID detected
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A16: VALIDATION - Duplicate items in collection');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with duplicate item error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP001',
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 50, 12.85),
            T_PO_LINE_ITEM('I0003', 100, 2.72),
            T_PO_LINE_ITEM('I0001', 30, 12.50)   -- DUPLICATE I0001
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A17: VALIDATION - Fractional quantity (not whole number)
-- Expected: FAILED - Quantity must be whole number
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A17: VALIDATION - Fractional quantity (10.5)');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with whole number validation');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP005',
        p_staff_id               => 'S0036',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0035', 10.5, 1.50)   -- Fractional quantity
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A18: VALIDATION - NULL Supplier ID
-- Expected: FAILED - Supplier ID is required
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A18: VALIDATION - NULL Supplier ID');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with required field error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => NULL,
        p_staff_id               => 'S0050',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0001', 50, 12.85)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 5,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - This should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A19: Happy Path - Create PO using default order date (SYSDATE)
-- Expected: SUCCESS - Uses system date automatically
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A19: Happy Path - Default parameters (SYSDATE)');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP006',
        p_staff_id               => 'S0021',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0040', 100, 1.52),
            T_PO_LINE_ITEM('I0041', 80, 1.35)
        ),
        p_expected_delivery_date => SYSDATE + 6,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - New PO ID = ' || v_new_po_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST A20: Happy Path - Premium items with high unit cost
-- Expected: SUCCESS - Tests high-value PO
-- Based on existing data: I0098 (Pampers) cost ~30.16, I0117 (Beras Organik) ~37.25
-- ============================================================================
DECLARE
    v_new_po_id Purchase_Orders.PurchaseOrderID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST A20: Happy Path - High-value premium items');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_CREATE_PURCHASE_ORDER(
        p_supplier_id            => 'SUP009',
        p_staff_id               => 'S0060',
        p_lines                  => T_PO_LINE_ITEM_LIST(
            T_PO_LINE_ITEM('I0098', 100, 30.16),
            T_PO_LINE_ITEM('I0117', 50, 37.25),
            T_PO_LINE_ITEM('I0115', 30, 35.43)
        ),
        p_order_date             => SYSDATE,
        p_expected_delivery_date => SYSDATE + 14,
        p_commit                 => TRUE,
        p_new_purchase_order_id  => v_new_po_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - New PO ID = ' || v_new_po_id);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- VERIFY: Check all POs created in tests
-- ============================================================================
DECLARE
    v_count NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('VERIFICATION: Purchase Orders created during testing');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    FOR rec IN (
        SELECT po.PurchaseOrderID,
               po.OrderDate,
               po.ExpectedDeliveryDate,
               po.TotalAmount,
               po.Status,
               s.SupplierName,
               (SELECT COUNT(*) FROM Purchase_Order_Items poi
                WHERE poi.PurchaseOrderID = po.PurchaseOrderID) AS LineCount
          FROM Purchase_Orders po
          JOIN Suppliers s ON po.SupplierID = s.SupplierID
         WHERE po.PurchaseOrderID > 'PO1436'
         ORDER BY po.PurchaseOrderID
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            rec.PurchaseOrderID || ' | ' ||
            TO_CHAR(rec.OrderDate, 'YYYY-MM-DD') || ' | ' ||
            NVL(TO_CHAR(rec.ExpectedDeliveryDate, 'YYYY-MM-DD'), 'NULL') || ' | RM ' ||
            TO_CHAR(rec.TotalAmount, '99,999.00') || ' | ' ||
            rec.Status || ' | ' ||
            rec.SupplierName || ' | Lines: ' || rec.LineCount
        );
    END LOOP;

    SELECT COUNT(*) INTO v_count FROM Purchase_Orders WHERE PurchaseOrderID > 'PO1436';
    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Total new POs created: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('============================================================');
END;
/


-- ============================================================================
-- ============================================================================
-- SECTION B: TESTING SP_ASSIGN_DELIVERY_TO_ORDER
-- ============================================================================
-- ============================================================================


-- ============================================================================
-- TEST B1: Happy Path - Assign delivery to eligible order
-- Expected: SUCCESS - Delivery created with PENDING status
-- Uses DC001 (SwiftSend Logistics - ACTIVE)
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B1: Happy Path - Assign delivery (DC001)');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    -- Find an eligible delivery order (no existing delivery record)
    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible delivery order found');
            RETURN;
    END;

    DBMS_OUTPUT.PUT_LINE('Found eligible order: ' || v_order_id);

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC001',
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 4.90,
        p_delivery_address        => 'No. 15, Jalan Test 1',
        p_city                    => 'Kuala Lumpur',
        p_state                   => 'W.P. Kuala Lumpur',
        p_postcode                => 50000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - Delivery ID = ' || v_new_delivery);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B2: Happy Path - Assign delivery with different company (DC005)
-- Expected: SUCCESS - Delivery created
-- Uses DC005 (EcoShip Sdn Bhd - ACTIVE)
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B2: Happy Path - Assign delivery (DC005 EcoShip)');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible delivery order found');
            RETURN;
    END;

    DBMS_OUTPUT.PUT_LINE('Found eligible order: ' || v_order_id);

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC005',
        p_scheduled_delivery_date => SYSDATE + 3,
        p_delivery_fee            => 7.50,
        p_delivery_address        => 'No. 22, Jalan Eco 5',
        p_city                    => 'Shah Alam',
        p_state                   => 'Selangor',
        p_postcode                => 40000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - Delivery ID = ' || v_new_delivery);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B3: VALIDATION - INACTIVE Delivery Company (DC009 RiskyRoutes)
-- Expected: FAILED - Company is INACTIVE
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B3: VALIDATION - INACTIVE company DC009');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with inactive company error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible order found');
            RETURN;
    END;

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC009',   -- INACTIVE
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 4.90,
        p_delivery_address        => 'No. 1, Jalan Risky 1',
        p_city                    => 'Ipoh',
        p_state                   => 'Perak',
        p_postcode                => 30000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B4: VALIDATION - INACTIVE Delivery Company (DC010 Heritage Transport)
-- Expected: FAILED - Company is INACTIVE
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B4: VALIDATION - INACTIVE company DC010');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with inactive company error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible order found');
            RETURN;
    END;

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC010',   -- INACTIVE
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 3.50,
        p_delivery_address        => 'No. 5, Jalan Heritage 2',
        p_city                    => 'Melaka',
        p_state                   => 'Melaka',
        p_postcode                => 75000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B5: VALIDATION - Non-existent Delivery Company
-- Expected: FAILED - Company not found
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B5: VALIDATION - Non-existent company DC999');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with company not found error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible order found');
            RETURN;
    END;

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC999',   -- Does not exist
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 4.90,
        p_delivery_address        => 'No. 1, Jalan Fake 1',
        p_city                    => 'Johor Bahru',
        p_state                   => 'Johor',
        p_postcode                => 80000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B6: VALIDATION - Non-existent Order
-- Expected: FAILED - Order not found
-- ============================================================================
DECLARE
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B6: VALIDATION - Non-existent order O99999');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with order not found error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => 'O99999',   -- Does not exist
        p_delivery_company_id     => 'DC001',
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 4.90,
        p_delivery_address        => 'No. 1, Jalan Ghost 1',
        p_city                    => 'Penang',
        p_state                   => 'Penang',
        p_postcode                => 10000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B7: VALIDATION - Assign to order that ALREADY has a delivery
-- Expected: FAILED - Duplicate delivery
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B7: VALIDATION - Order already has delivery');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with duplicate delivery error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    -- Find an order that ALREADY has a delivery
    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
          JOIN Deliveries d ON o.OrderID = d.OrderID
         WHERE ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No order with delivery found');
            RETURN;
    END;

    DBMS_OUTPUT.PUT_LINE('Testing with order that has delivery: ' || v_order_id);

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC002',
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 4.90,
        p_delivery_address        => 'No. 1, Jalan Duplicate 1',
        p_city                    => 'Kuantan',
        p_state                   => 'Pahang',
        p_postcode                => 25000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B8: VALIDATION - Negative delivery fee
-- Expected: FAILED - Fee must be >= 0
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B8: VALIDATION - Negative delivery fee');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with fee validation error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible order found');
            RETURN;
    END;

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC001',
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => -5.00,   -- Negative fee
        p_delivery_address        => 'No. 1, Jalan Negative 1',
        p_city                    => 'Seremban',
        p_state                   => 'Negeri Sembilan',
        p_postcode                => 70000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B9: VALIDATION - Missing address fields
-- Expected: FAILED - Address fields required
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B9: VALIDATION - Missing address fields');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with missing address error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible order found');
            RETURN;
    END;

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC001',
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 4.90,
        p_delivery_address        => NULL,   -- Missing address
        p_city                    => NULL,   -- Missing city
        p_state                   => NULL,   -- Missing state
        p_postcode                => NULL,   -- Missing postcode
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B10: VALIDATION - Invalid postcode (not 5 digits)
-- Expected: FAILED - Postcode validation error
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B10: VALIDATION - Invalid postcode (999)');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with postcode validation error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible order found');
            RETURN;
    END;

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC003',
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 4.90,
        p_delivery_address        => 'No. 1, Jalan Bad Postcode',
        p_city                    => 'Alor Setar',
        p_state                   => 'Kedah',
        p_postcode                => 999,   -- Invalid: not 5 digits
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B11: Happy Path - RESCHEDULE existing delivery
-- Expected: SUCCESS - Scheduled date updated
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_delivery_id   Deliveries.DeliveryID%TYPE;
    v_old_date      DATE;
    v_new_date      DATE := SYSDATE + 10;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B11: Happy Path - RESCHEDULE delivery');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    -- Find a PENDING delivery to reschedule
    BEGIN
        SELECT d.OrderID, d.DeliveryID, d.ScheduledDeliveryDate
          INTO v_order_id, v_delivery_id, v_old_date
          FROM Deliveries d
         WHERE d.Status = 'PENDING'
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No PENDING delivery found');
            RETURN;
    END;

    DBMS_OUTPUT.PUT_LINE('Rescheduling: ' || v_delivery_id ||
                         ' (Order: ' || v_order_id || ')' ||
                         ' from ' || TO_CHAR(v_old_date, 'YYYY-MM-DD') ||
                         ' to ' || TO_CHAR(v_new_date, 'YYYY-MM-DD'));

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_scheduled_delivery_date => v_new_date,
        p_action                  => 'RESCHEDULE',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_delivery_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - Delivery rescheduled');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B12: VALIDATION - RESCHEDULE with no delivery record
-- Expected: FAILED - No delivery exists for this order
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_delivery_id   Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B12: VALIDATION - RESCHEDULE non-existent delivery');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with no delivery found error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    -- Find an order WITHOUT delivery
    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No order without delivery found');
            RETURN;
    END;

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_scheduled_delivery_date => SYSDATE + 5,
        p_action                  => 'RESCHEDULE',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_delivery_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/

-- ============================================================================
-- TEST B13: Happy Path - DELETE_PENDING on a PENDING delivery
-- Expected: SUCCESS - Delivery record deleted
-- Note: We first create a new delivery, then delete it
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
    v_delete_id     Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B13: Happy Path - DELETE_PENDING delivery');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    -- First create a delivery to delete
    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible order found');
            RETURN;
    END;

    -- Create the delivery first
    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC004',
        p_scheduled_delivery_date => SYSDATE + 3,
        p_delivery_fee            => 5.50,
        p_delivery_address        => 'No. 99, Jalan Delete Test 1',
        p_city                    => 'Kota Bharu',
        p_state                   => 'Kelantan',
        p_postcode                => 15000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('Created delivery: ' || v_new_delivery || ' - now deleting...');

    -- Now delete it
    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_action                  => 'DELETE_PENDING',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_delete_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - Delivery ' || v_delete_id || ' deleted');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B14: VALIDATION - DELETE_PENDING on DELIVERED delivery
-- Expected: FAILED - Only PENDING can be deleted
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_delivery_id   Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B14: VALIDATION - DELETE on DELIVERED delivery');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL - only PENDING can be deleted');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    -- Find a DELIVERED delivery
    BEGIN
        SELECT d.OrderID, d.DeliveryID
          INTO v_order_id, v_delivery_id
          FROM Deliveries d
         WHERE d.Status = 'DELIVERED'
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No DELIVERED delivery found');
            RETURN;
    END;

    DBMS_OUTPUT.PUT_LINE('Attempting delete on: ' || v_delivery_id || ' (DELIVERED)');

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_action                  => 'DELETE_PENDING',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_delivery_id
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B15: VALIDATION - Invalid action parameter
-- Expected: FAILED - Invalid action
-- ============================================================================
DECLARE
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B15: VALIDATION - Invalid action INVALID_ACTION');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with invalid action error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => 'O00001',
        p_action                  => 'INVALID_ACTION',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B16: VALIDATION - NULL Order ID
-- Expected: FAILED - Order ID required
-- ============================================================================
DECLARE
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B16: VALIDATION - NULL Order ID');
    DBMS_OUTPUT.PUT_LINE('Expected: Should FAIL with required field error');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => NULL,
        p_delivery_company_id     => 'DC001',
        p_scheduled_delivery_date => SYSDATE + 2,
        p_delivery_fee            => 4.90,
        p_delivery_address        => 'No. 1, Jalan Null 1',
        p_city                    => 'Kuala Lumpur',
        p_state                   => 'W.P. Kuala Lumpur',
        p_postcode                => 50000,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: UNEXPECTED SUCCESS - Should have failed!');
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: CORRECTLY REJECTED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B17: Happy Path - Assign with zero delivery fee (free delivery)
-- Expected: SUCCESS - Free delivery is valid
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B17: Happy Path - Zero delivery fee (free)');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    BEGIN
        SELECT o.OrderID INTO v_order_id
          FROM Orders o
         WHERE o.FulfillmentType = 'DELIVERY'
           AND o.OrderStatus <> 'CANCELLED'
           AND NOT EXISTS (
               SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
           )
           AND ROWNUM = 1;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            DBMS_OUTPUT.PUT_LINE('RESULT: SKIPPED - No eligible order found');
            RETURN;
    END;

    SP_ASSIGN_DELIVERY_TO_ORDER(
        p_order_id                => v_order_id,
        p_delivery_company_id     => 'DC007',
        p_scheduled_delivery_date => SYSDATE + 4,
        p_delivery_fee            => 0,   -- Free delivery
        p_delivery_address        => 'No. 10, Jalan Free Delivery 1',
        p_city                    => 'Petaling Jaya',
        p_state                   => 'Selangor',
        p_postcode                => 47300,
        p_action                  => 'ASSIGN',
        p_commit                  => TRUE,
        p_new_delivery_id         => v_new_delivery
    );

    DBMS_OUTPUT.PUT_LINE('RESULT: SUCCESS - Delivery ID = ' || v_new_delivery);
EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('RESULT: FAILED - ' || SQLERRM);
END;
/


-- ============================================================================
-- TEST B18: Happy Path - Assign using all ACTIVE companies DC001-DC008
-- This tests that ALL active companies work
-- ============================================================================
DECLARE
    v_order_id      Orders.OrderID%TYPE;
    v_new_delivery  Deliveries.DeliveryID%TYPE;
    v_success_count NUMBER := 0;
    v_fail_count    NUMBER := 0;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('TEST B18: Happy Path - Test all ACTIVE companies');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    FOR rec IN (
        SELECT DeliveryCompanyID, CompanyName
          FROM Delivery_Companies
         WHERE Status = 'ACTIVE'
         ORDER BY DeliveryCompanyID
    ) LOOP
        BEGIN
            SELECT o.OrderID INTO v_order_id
              FROM Orders o
             WHERE o.FulfillmentType = 'DELIVERY'
               AND o.OrderStatus <> 'CANCELLED'
               AND NOT EXISTS (
                   SELECT 1 FROM Deliveries d WHERE d.OrderID = o.OrderID
               )
               AND ROWNUM = 1;

            SP_ASSIGN_DELIVERY_TO_ORDER(
                p_order_id                => v_order_id,
                p_delivery_company_id     => rec.DeliveryCompanyID,
                p_scheduled_delivery_date => SYSDATE + 5,
                p_delivery_fee            => 6.00,
                p_delivery_address        => 'No. 1, Jalan Company Test',
                p_city                    => 'Test City',
                p_state                   => 'Test State',
                p_postcode                => 10000,
                p_action                  => 'ASSIGN',
                p_commit                  => TRUE,
                p_new_delivery_id         => v_new_delivery
            );

            DBMS_OUTPUT.PUT_LINE('  ' || rec.DeliveryCompanyID || ' (' ||
                                 rec.CompanyName || '): SUCCESS -> ' || v_new_delivery);
            v_success_count := v_success_count + 1;

        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                DBMS_OUTPUT.PUT_LINE('  ' || rec.DeliveryCompanyID || ': SKIPPED - no eligible order');
            WHEN OTHERS THEN
                DBMS_OUTPUT.PUT_LINE('  ' || rec.DeliveryCompanyID || ': FAILED - ' || SQLERRM);
                v_fail_count := v_fail_count + 1;
        END;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Active companies tested: ' || (v_success_count + v_fail_count));
    DBMS_OUTPUT.PUT_LINE('Successful: ' || v_success_count);
    DBMS_OUTPUT.PUT_LINE('Failed: ' || v_fail_count);
END;
/


-- ============================================================================
-- FINAL VERIFICATION: Summary of all deliveries created during testing
-- ============================================================================
DECLARE
    v_count NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('============================================================');
    DBMS_OUTPUT.PUT_LINE('FINAL VERIFICATION: Deliveries created during testing');
    DBMS_OUTPUT.PUT_LINE('============================================================');

    FOR rec IN (
        SELECT d.DeliveryID,
               d.TrackingNo,
               d.DeliveryFee,
               d.ScheduledDeliveryDate,
               d.Status,
               d.OrderID,
               dc.CompanyName
          FROM Deliveries d
          JOIN Delivery_Companies dc ON d.DeliveryCompanyID = dc.DeliveryCompanyID
         WHERE TO_NUMBER(REGEXP_SUBSTR(d.TrackingNo, '[0-9]+$')) > 7497
         ORDER BY TO_NUMBER(REGEXP_SUBSTR(d.TrackingNo, '[0-9]+$'))
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(
            rec.DeliveryID || ' | ' ||
            rec.TrackingNo || ' | RM ' ||
            TO_CHAR(rec.DeliveryFee, '99.00') || ' | ' ||
            TO_CHAR(rec.ScheduledDeliveryDate, 'YYYY-MM-DD') || ' | ' ||
            rec.Status || ' | ' ||
            rec.OrderID || ' | ' ||
            rec.CompanyName
        );
    END LOOP;

    SELECT COUNT(*) INTO v_count
      FROM Deliveries
     WHERE TO_NUMBER(REGEXP_SUBSTR(TrackingNo, '[0-9]+$')) > 7497;

    DBMS_OUTPUT.PUT_LINE('------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Total new deliveries created: ' || v_count);
    DBMS_OUTPUT.PUT_LINE('============================================================');
END;
/


-- ============================================================================
-- CLEANUP (OPTIONAL): Remove test data if needed
-- Uncomment to run
-- ============================================================================
/*
-- Delete test deliveries (tracking > 7497)
DELETE FROM Deliveries
WHERE TO_NUMBER(REGEXP_SUBSTR(TrackingNo, '[0-9]+$')) > 7497;

-- Delete test purchase order items
DELETE FROM Purchase_Order_Items
WHERE PurchaseOrderID IN (
    SELECT PurchaseOrderID FROM Purchase_Orders WHERE PurchaseOrderID > 'PO1436'
);

-- Delete test purchase orders
DELETE FROM Purchase_Orders WHERE PurchaseOrderID > 'PO1436';

COMMIT;

-- Reset sequences (requires DROP and recreate)
-- DROP SEQUENCE SEQ_PO_ID;
-- DROP SEQUENCE SEQ_DELIVERY_ID;
-- Then recreate with correct START WITH values
*/