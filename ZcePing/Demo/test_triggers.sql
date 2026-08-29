SET SERVEROUTPUT ON SIZE UNLIMITED
SET VERIFY OFF
SET FEEDBACK ON
SET LINESIZE 150
SET PAGESIZE 100
SET TRIMSPOOL ON

-- ============================================================
-- TRIGGER 1 DEMO: TRG_VALIDATE_POINT_TRANSACTION
-- ============================================================
PROMPT
PROMPT ============================================================
PROMPT VALIDATION + AUTOMATIC BALANCE SYNC
PROMPT ============================================================
PROMPT This demo checks:
PROMPT   1. Invalid EARN sign       - expects ORA-20020.
PROMPT   2. Invalid REDEEM sign     - expects ORA-20021.
PROMPT   3. Insufficient balance    - expects ORA-20022.
PROMPT   4. Non-existent member     - expects ORA-20023.
PROMPT   5. Valid EARN              - balance updates automatically.
PROMPT

ACCEPT p_member_id CHAR -
    PROMPT 'Existing Member ID: '

DECLARE
    v_bad_txn_id Point_Transactions.PointTransactionID%TYPE;
    v_good_txn_id Point_Transactions.PointTransactionID%TYPE;
    v_count      NUMBER;
    v_before     Member_Profiles.PointsBalance%TYPE;
    v_after      Member_Profiles.PointsBalance%TYPE;
BEGIN
    SELECT COUNT(*)
      INTO v_count
      FROM Member_Profiles
     WHERE MemberID = '&p_member_id';

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Demo member does not exist. Enter an existing MemberID.'
        );
    END IF;

    ------------------------------------------------------------
    -- TEST 1: INVALID EARN SIGN
    ------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('--- TEST 1: ORA-20020 INVALID EARN SIGN ---');
    v_bad_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    BEGIN
        INSERT INTO Point_Transactions (
            PointTransactionID, TransactionType, Points,
            TransactionDate, Remarks, MemberID, OrderID, VoucherID
        )
        VALUES (
            v_bad_txn_id, 'EARN', -10,
            SYSDATE, 'Expected ORA-20020', '&p_member_id', NULL, NULL
        );

        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - invalid EARN was accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20020 THEN
                DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - ORA-20020 triggered.');
                DBMS_OUTPUT.PUT_LINE('Message        : ' || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    DBMS_OUTPUT.PUT_LINE(CHR(10));

    ------------------------------------------------------------
    -- TEST 2: INVALID REDEEM SIGN
    ------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('--- TEST 2: ORA-20021 INVALID REDEEM SIGN ---');
    v_bad_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    BEGIN
        INSERT INTO Point_Transactions (
            PointTransactionID, TransactionType, Points,
            TransactionDate, Remarks, MemberID, OrderID, VoucherID
        )
        VALUES (
            v_bad_txn_id, 'REDEEM', 10,
            SYSDATE, 'Expected ORA-20021', '&p_member_id', NULL, NULL
        );

        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - positive REDEEM was accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20021 THEN
                DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - ORA-20021 triggered.');
                DBMS_OUTPUT.PUT_LINE('Message        : ' || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    DBMS_OUTPUT.PUT_LINE(CHR(10));

    ------------------------------------------------------------
    -- TEST 3: INSUFFICIENT BALANCE
    -- Deduct current balance + 1, so failure is guaranteed.
    ------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('--- TEST 3: ORA-20022 INSUFFICIENT BALANCE ---');

    SELECT PointsBalance
      INTO v_before
      FROM Member_Profiles
     WHERE MemberID = '&p_member_id';

    v_bad_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    BEGIN
        INSERT INTO Point_Transactions (
            PointTransactionID, TransactionType, Points,
            TransactionDate, Remarks, MemberID, OrderID, VoucherID
        )
        VALUES (
            v_bad_txn_id,
            'REDEEM',
            -(v_before + 1),
            SYSDATE,
            'Expected ORA-20022',
            '&p_member_id',
            NULL,
            NULL
        );

        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - overdraft was accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20022 THEN
                DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - ORA-20022 triggered.');
                DBMS_OUTPUT.PUT_LINE('Current balance: ' || v_before);
                DBMS_OUTPUT.PUT_LINE('Attempted      : -' || (v_before + 1));
                DBMS_OUTPUT.PUT_LINE('Message        : ' || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    DBMS_OUTPUT.PUT_LINE(CHR(10));

    ------------------------------------------------------------
    -- TEST 4: NON-EXISTENT MEMBER
    ------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('--- TEST 4: ORA-20023 NON-EXISTENT MEMBER ---');
    v_bad_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    BEGIN
        INSERT INTO Point_Transactions (
            PointTransactionID, TransactionType, Points,
            TransactionDate, Remarks, MemberID, OrderID, VoucherID
        )
        VALUES (
            v_bad_txn_id,
            'EARN',
            10,
            SYSDATE,
            'Expected ORA-20023',
            'M999999999',
            NULL,
            NULL
        );

        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - missing member was accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20023 THEN
                DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - ORA-20023 triggered.');
                DBMS_OUTPUT.PUT_LINE('Message        : ' || SQLERRM);
            ELSE
                RAISE;
            END IF;
    END;

    DBMS_OUTPUT.PUT_LINE(CHR(10));

    ------------------------------------------------------------
    -- TEST 5: VALID EARN + AUTOMATIC BALANCE UPDATE
    ------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('--- TEST 5: VALID EARN / AUTOMATIC BALANCE UPDATE ---');
    SAVEPOINT before_trigger1_valid_test;

    SELECT PointsBalance
      INTO v_before
      FROM Member_Profiles
     WHERE MemberID = '&p_member_id';

    v_good_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    INSERT INTO Point_Transactions (
        PointTransactionID, TransactionType, Points,
        TransactionDate, Remarks, MemberID, OrderID, VoucherID
    )
    VALUES (
        v_good_txn_id,
        'EARN',
        500,
        SYSDATE,
        'Trigger 1 valid balance-sync demonstration',
        '&p_member_id',
        NULL,
        NULL
    );

    SELECT PointsBalance
      INTO v_after
      FROM Member_Profiles
     WHERE MemberID = '&p_member_id';

    DBMS_OUTPUT.PUT_LINE('Transaction ID : ' || v_good_txn_id);
    DBMS_OUTPUT.PUT_LINE('Before balance : ' || v_before);
    DBMS_OUTPUT.PUT_LINE('Points earned  : 500');
    DBMS_OUTPUT.PUT_LINE('After balance  : ' || v_after);

    IF v_after = v_before + 500 THEN
        DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - Trigger 1 updated the balance.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - unexpected balance.');
    END IF;

    COMMIT;
    DBMS_OUTPUT.PUT_LINE('Demo EARN committed.');
END;
/

UNDEFINE p_member_id


-- ============================================================
-- TRIGGER 2 DEMO: TRG_REDEEM_VOUCHER_ON_ORDER
-- ============================================================
PROMPT
PROMPT ============================================================
PROMPT AUTOMATIC VOUCHER REDEMPTION ON ORDER
PROMPT ============================================================
PROMPT

PROMPT Eligible point vouchers:
COLUMN VoucherID       FORMAT A10        HEADING 'Voucher ID'
COLUMN VoucherName     FORMAT A30        HEADING 'Voucher Name'
COLUMN PointsRequired  FORMAT 999,990    HEADING 'Points'
COLUMN DiscountAmount  FORMAT 999,990.00 HEADING 'Discount'
COLUMN MinSpendAmount  FORMAT 999,990.00 HEADING 'Min Spend'
COLUMN StartDateText   FORMAT A10        HEADING 'Start Date'
COLUMN EndDateText     FORMAT A10        HEADING 'End Date'
COLUMN Status          FORMAT A8         HEADING 'Status'

ACCEPT p_customer_id CHAR -
    PROMPT 'Customer ID of ACTIVE member: '

ACCEPT p_voucher_id CHAR -
    PROMPT 'ACTIVE point Voucher ID: '

ACCEPT p_branch_id CHAR DEFAULT 'B001' -
    PROMPT 'Branch ID (default B001): '

ACCEPT p_subtotal NUMBER -
    PROMPT 'Order subtotal: '

ACCEPT p_commit CHAR DEFAULT 'N' -
    PROMPT 'Commit demo order? [Y/N] (default N): '

DECLARE
    v_member_id        Member_Profiles.MemberID%TYPE;
    v_member_status    Member_Profiles.Status%TYPE;
    v_before           Member_Profiles.PointsBalance%TYPE;
    v_after            Member_Profiles.PointsBalance%TYPE;
    v_final            Member_Profiles.PointsBalance%TYPE;

    v_order_no         NUMBER;
    v_order_id         Orders.OrderID%TYPE;

    v_voucher_name     Vouchers.VoucherName%TYPE;
    v_voucher_type     Vouchers.VoucherType%TYPE;
    v_points_required  Vouchers.PointsRequired%TYPE;
    v_discount_amount  Vouchers.DiscountAmount%TYPE;
    v_min_spend        Vouchers.MinSpendAmount%TYPE;
    v_start_date       Vouchers.StartDate%TYPE;
    v_end_date         Vouchers.EndDate%TYPE;
    v_voucher_status   Vouchers.Status%TYPE;

    v_order_date       TIMESTAMP;
    v_payment_date     TIMESTAMP;
    v_subtotal         NUMBER(14,2);
    v_order_discount   NUMBER(14,2);
    v_grand_total      NUMBER(14,2);

    v_txn_id           Point_Transactions.PointTransactionID%TYPE;
    v_txn_points       Point_Transactions.Points%TYPE;
    v_count            NUMBER;
BEGIN
    ------------------------------------------------------------
    -- Generate a new OrderID automatically from SEQ_ORDER_ID.
    -- Existing style is preserved: O00001, O00002, ...
    -- If the number grows beyond five digits, the ID expands while
    -- remaining within Orders.OrderID VARCHAR2(10).
    ------------------------------------------------------------
    v_order_no := SEQ_ORDER_ID.NEXTVAL;
    v_order_id :=
        'O' || LPAD(
            TO_CHAR(v_order_no),
            GREATEST(5, LENGTH(TO_CHAR(v_order_no))),
            '0'
        );

    IF LENGTH(v_order_id) > 10 THEN
        RAISE_APPLICATION_ERROR(
            -20042,
            'Generated OrderID exceeds the VARCHAR2(10) limit.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE('Generated Order ID: ' || v_order_id);

    ------------------------------------------------------------
    -- Validate the selected branch.
    ------------------------------------------------------------
    SELECT COUNT(*)
      INTO v_count
      FROM Branches
     WHERE BranchID = '&p_branch_id';

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20043,
            'Branch does not exist.'
        );
    END IF;

    ------------------------------------------------------------
    -- Read the selected member.
    ------------------------------------------------------------
    BEGIN
        SELECT MemberID, Status, PointsBalance
          INTO v_member_id, v_member_status, v_before
          FROM Member_Profiles
         WHERE CustomerID = '&p_customer_id';
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20044,
                'Customer is not a registered member.'
            );
    END;

    IF v_member_status <> 'ACTIVE' THEN
        RAISE_APPLICATION_ERROR(
            -20045,
            'Select an ACTIVE member for this demo.'
        );
    END IF;

    ------------------------------------------------------------
    -- Read the selected voucher.
    ------------------------------------------------------------
    BEGIN
        SELECT
            VoucherName,
            VoucherType,
            PointsRequired,
            DiscountAmount,
            MinSpendAmount,
            StartDate,
            EndDate,
            Status
          INTO
            v_voucher_name,
            v_voucher_type,
            v_points_required,
            v_discount_amount,
            v_min_spend,
            v_start_date,
            v_end_date,
            v_voucher_status
          FROM Vouchers
         WHERE VoucherID = '&p_voucher_id';
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20046,
                'Voucher does not exist.'
            );
    END;

    IF v_voucher_status <> 'ACTIVE' THEN
        RAISE_APPLICATION_ERROR(
            -20047,
            'Select an ACTIVE voucher for this demo.'
        );
    END IF;

    IF v_points_required <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20048,
            'Selected voucher does not require points.'
        );
    END IF;

    IF v_before < v_points_required THEN
        RAISE_APPLICATION_ERROR(
            -20049,
            'Member does not have enough points. Balance=' ||
            v_before || ', required=' || v_points_required || '.'
        );
    END IF;

    ------------------------------------------------------------
    -- Build a valid synthetic order automatically.
    ------------------------------------------------------------
    v_order_date   := CAST(v_start_date AS TIMESTAMP) + INTERVAL '10' HOUR;
    v_payment_date := v_order_date + INTERVAL '3' MINUTE;

    -- Stay safely above the voucher minimum spend.
    v_subtotal := &p_subtotal;

    -- DISCOUNT vouchers reduce the order total. FREE_DELIVERY
    -- vouchers do not reduce the merchandise subtotal here.
    IF v_voucher_type = 'DISCOUNT' THEN
        v_order_discount := LEAST(NVL(v_discount_amount, 0), v_subtotal);
    ELSE
        v_order_discount := 0;
    END IF;

    v_grand_total := v_subtotal - v_order_discount;

    SAVEPOINT before_trigger2_demo;

    ------------------------------------------------------------
    -- THIS SINGLE INSERT IS THE MAIN TRIGGER 2 DEMONSTRATION.
    ------------------------------------------------------------
    INSERT INTO Orders (
        OrderID,
        ContactName,
        ContactPhone,
        ContactEmail,
        FulfillmentType,
        OrderDateTime,
        OrderStatus,
        SubtotalAmount,
        VoucherDiscountAmount,
        MyKasihSubsidyTotal,
        GrandTotal,
        PaymentMethod,
        PaymentStatus,
        PaymentDateTime,
        CustomerID,
        BranchID,
        VoucherID,
        StaffID
    )
    VALUES (
        v_order_id,
        NULL,
        NULL,
        NULL,
        'DELIVERY',
        v_order_date,
        'COMPLETED',
        v_subtotal,
        v_order_discount,
        0,
        v_grand_total,
        'CARD',
        'PAID',
        v_payment_date,
        '&p_customer_id',
        '&p_branch_id',
        '&p_voucher_id',
        NULL
    );

    ------------------------------------------------------------
    -- Read the automatically generated results.
    ------------------------------------------------------------
    SELECT PointsBalance
      INTO v_after
      FROM Member_Profiles
     WHERE MemberID = v_member_id;

    SELECT PointTransactionID, Points
      INTO v_txn_id, v_txn_points
      FROM Point_Transactions
     WHERE OrderID = v_order_id
       AND VoucherID = '&p_voucher_id'
       AND TransactionType = 'REDEEM';

    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE('--- TRIGGER 2 SUCCESSFUL ORDER DEMO ---');
    DBMS_OUTPUT.PUT_LINE('Order ID       : ' || v_order_id);
    DBMS_OUTPUT.PUT_LINE('Order date     : ' || TO_CHAR(v_order_date, 'YYYY-MM-DD HH24:MI:SS'));
    DBMS_OUTPUT.PUT_LINE('Customer ID    : ' || '&p_customer_id');
    DBMS_OUTPUT.PUT_LINE('Member ID      : ' || v_member_id);
    DBMS_OUTPUT.PUT_LINE('Voucher        : ' || v_voucher_name || ' (' || '&p_voucher_id' || ')');
    DBMS_OUTPUT.PUT_LINE('Points required: ' || v_points_required);
    DBMS_OUTPUT.PUT_LINE('Before balance : ' || v_before);
    DBMS_OUTPUT.PUT_LINE('After balance  : ' || v_after);
    DBMS_OUTPUT.PUT_LINE('Point Txn ID   : ' || v_txn_id);
    DBMS_OUTPUT.PUT_LINE('Txn points     : ' || v_txn_points);

    IF v_after = v_before - v_points_required
       AND v_txn_points = -v_points_required
    THEN
        DBMS_OUTPUT.PUT_LINE('RESULT         : PASS');
        DBMS_OUTPUT.PUT_LINE('Order insertion automatically created the REDEEM transaction and deducted member points.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - unexpected point result.');
    END IF;

    ------------------------------------------------------------
    -- Keep or roll back the demonstration.
    ------------------------------------------------------------
    IF UPPER('&p_commit') = 'Y' THEN
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Demo order committed.');
    ELSE
        ROLLBACK TO before_trigger2_demo;
        DBMS_OUTPUT.PUT_LINE('Demo order, redemption transaction and balance change rolled back.');
    END IF;

    SELECT PointsBalance
      INTO v_final
      FROM Member_Profiles
     WHERE MemberID = v_member_id;

    DBMS_OUTPUT.PUT_LINE('Final balance  : ' || v_final);
END;
/

UNDEFINE p_customer_id
UNDEFINE p_voucher_id
UNDEFINE p_branch_id
UNDEFINE p_subtotal
UNDEFINE p_commit