SET SERVEROUTPUT ON SIZE UNLIMITED
SET VERIFY OFF
SET LINESIZE 200

-- -- Report 1: choose one member that has point activity in the period.
PROMPT
PROMPT MEMBER POINT TRANSACTION STATEMENT
PROMPT

ACCEPT p_member_id CHAR -
    PROMPT 'Member ID: '

ACCEPT p_start_date CHAR DEFAULT '2025-01-01' -
    PROMPT 'Start date [YYYY-MM-DD] (default 2025-01-01): '

ACCEPT p_end_date CHAR DEFAULT '2026-06-30' -
    PROMPT 'End date   [YYYY-MM-DD] (default 2026-06-30): '

ACCEPT p_rows_per_page NUMBER DEFAULT 15 -
    PROMPT 'Rows per page (default 15): '
PROMPT
BEGIN
    PR_MEMBER_POINT_STATEMENT(
        p_member_id     => '&p_member_id',
        p_start_date    => TO_DATE('&p_start_date', 'YYYY-MM-DD'),
        p_end_date      => TO_DATE('&p_end_date', 'YYYY-MM-DD'),
        p_rows_per_page => &p_rows_per_page
    );
END;
/

UNDEFINE p_member_id
UNDEFINE p_start_date
UNDEFINE p_end_date
UNDEFINE p_rows_per_page

-- Report 2: monthly MyKasih report.
PROMPT
PROMPT AVAILABLE BRANCHES
PROMPT

COLUMN BranchID   HEADING 'BRANCH ID' FORMAT A10
COLUMN BranchName HEADING 'BRANCH NAME' FORMAT A30

SELECT BranchID, BranchName
FROM Branches
ORDER BY BranchName;

CLEAR COLUMNS

PROMPT
PROMPT MYKASIH MONTHLY ENTITLEMENT UTILIZATION REPORT
PROMPT

ACCEPT p_branch_id CHAR -
    PROMPT 'Branch ID: '

ACCEPT p_year NUMBER DEFAULT 2026 -
    PROMPT 'Year (default 2026): '

ACCEPT p_month NUMBER DEFAULT 6 -
    PROMPT 'Month 1-12 (default 6): '

ACCEPT p_rows_per_page NUMBER DEFAULT 15 -
    PROMPT 'Rows per page (default 15): '
PROMPT

BEGIN
    PR_MYKASIH_ENTITLEMENT_REPORT(
        p_branch_id     => '&p_branch_id',
        p_year          => &p_year,
        p_month         => &p_month,
        p_rows_per_page => &p_rows_per_page
    );
END;
/

UNDEFINE p_branch_id
UNDEFINE p_year
UNDEFINE p_month
UNDEFINE p_rows_per_page

-- DATA-CHANGING PROCEDURE

PROMPT
PROMPT ============================================================
PROMPT REGISTER / UPGRADE MEMBER
PROMPT ============================================================
PROMPT

ACCEPT p_customer_id CHAR -
    PROMPT 'Customer ID: '

ACCEPT p_tier_id CHAR -
    PROMPT 'Tier ID: '

ACCEPT p_commit CHAR DEFAULT 'Y' -
    PROMPT 'Commit changes? [Y/N] (default Y): '

BEGIN
    PR_REGISTER_OR_UPGRADE_MEMBER(
        p_customer_id => '&p_customer_id',
        p_tier_id     => '&p_tier_id'
    );

    IF UPPER('&p_commit') = 'Y' THEN
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Changes committed.');
    ELSE
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Changes rolled back.');
    END IF;
END;
/

UNDEFINE p_customer_id
UNDEFINE p_tier_id
UNDEFINE p_commit

PROMPT
PROMPT ============================================================
PROMPT REDEEM MEMBER POINTS
PROMPT ============================================================
PROMPT

ACCEPT p_member_id CHAR -
    PROMPT 'Member ID: '

ACCEPT p_voucher_id CHAR -
    PROMPT 'Voucher ID: '

ACCEPT p_commit CHAR DEFAULT 'Y' -
    PROMPT 'Commit changes? [Y/N] (default Y): '

DECLARE
    v_txn_id Point_Transactions.PointTransactionID%TYPE;
BEGIN
    PR_REDEEM_MEMBER_POINTS(
        p_member_id      => '&p_member_id',
        p_voucher_id     => '&p_voucher_id',
        p_transaction_id => v_txn_id
    );

    DBMS_OUTPUT.PUT_LINE('Created transaction: ' || v_txn_id);

    IF UPPER('&p_commit') = 'Y' THEN
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Changes committed.');
    ELSE
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Changes rolled back.');
    END IF;
END;
/

UNDEFINE p_member_id
UNDEFINE p_voucher_id
UNDEFINE p_commit


-- ============================================================
-- TRIGGER 1 DEMO: TRG_VALIDATE_POINT_TRANSACTION
-- ============================================================

PROMPT
PROMPT ============================================================
PROMPT TRIGGER 1: TRG_VALIDATE_POINT_TRANSACTION DEMO
PROMPT ============================================================
PROMPT This demo performs:
PROMPT   1. Invalid EARN sign       - expects ORA-20020.
PROMPT   2. Invalid REDEEM sign     - expects ORA-20021.
PROMPT   3. Insufficient balance    - expects ORA-20022.
PROMPT   4. Non-existent member     - expects ORA-20023.
PROMPT

ACCEPT p_member_id CHAR -
    PROMPT 'Existing Member ID: '

DECLARE
    v_bad_txn_id Point_Transactions.PointTransactionID%TYPE;
    v_count      NUMBER;
BEGIN
    -- Validate demo member
    SELECT COUNT(*) INTO v_count FROM Member_Profiles WHERE MemberID = '&p_member_id';

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20031, 'Demo member does not exist. Please enter an existing MemberID.');
    END IF;


    -- ========================================================
    -- TEST 1: INVALID EARN SIGN
    -- EXPECTED: ORA-20020
    -- ========================================================
    DBMS_OUTPUT.PUT_LINE('--- TEST 1: ORA-20020 INVALID EARN SIGN ---');
    v_bad_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    BEGIN
        INSERT INTO Point_Transactions (PointTransactionID, TransactionType, Points, TransactionDate, Remarks, MemberID, OrderID, VoucherID) VALUES (v_bad_txn_id, 'EARN', -10, SYSDATE, 'Expected ORA-20020', '&p_member_id', NULL, NULL);
        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - invalid EARN was accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20020 THEN
                DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - ORA-20020 triggered.');
                DBMS_OUTPUT.PUT_LINE('Message        : ' || REGEXP_SUBSTR(SQLERRM, '^[^' || CHR(10) || ']+'));
            ELSE
                RAISE;
            END IF;
    END;

    DBMS_OUTPUT.PUT_LINE(CHR(10));


    -- ========================================================
    -- TEST 2: INVALID REDEEM SIGN
    -- EXPECTED: ORA-20021
    -- ========================================================
    DBMS_OUTPUT.PUT_LINE('--- TEST 2: ORA-20021 INVALID REDEEM SIGN ---');
    v_bad_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    BEGIN
        INSERT INTO Point_Transactions (PointTransactionID, TransactionType, Points, TransactionDate, Remarks, MemberID, OrderID, VoucherID) VALUES (v_bad_txn_id, 'REDEEM', 10, SYSDATE, 'Expected ORA-20021', '&p_member_id', NULL, NULL);
        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - positive REDEEM was accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20021 THEN
                DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - ORA-20021 triggered.');
                DBMS_OUTPUT.PUT_LINE('Message        : ' || REGEXP_SUBSTR(SQLERRM, '^[^' || CHR(10) || ']+'));
            ELSE
                RAISE;
            END IF;
    END;

    DBMS_OUTPUT.PUT_LINE(CHR(10));


    -- ========================================================
    -- TEST 3: INSUFFICIENT BALANCE
    -- MEMBER M0427 CURRENT BALANCE = 0
    -- EXPECTED: ORA-20022
    -- ========================================================
    DBMS_OUTPUT.PUT_LINE('--- TEST 3: ORA-20022 INSUFFICIENT BALANCE ---');
    v_bad_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    BEGIN
        INSERT INTO Point_Transactions (PointTransactionID, TransactionType, Points, TransactionDate, Remarks, MemberID, OrderID, VoucherID) VALUES (v_bad_txn_id, 'REDEEM', -1, SYSDATE, 'Expected ORA-20022', 'M0427', NULL, NULL);
        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - overdraft transaction was accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20022 THEN
                DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - ORA-20022 triggered.');
                DBMS_OUTPUT.PUT_LINE('Member ID      : M0427');
                DBMS_OUTPUT.PUT_LINE('Current balance: ' || FN_GET_POINT_BALANCE('M0427'));
                DBMS_OUTPUT.PUT_LINE('Redeem points  : -1');
                DBMS_OUTPUT.PUT_LINE('Message        : ' || REGEXP_SUBSTR(SQLERRM, '^[^' || CHR(10) || ']+'));
            ELSE
                RAISE;
            END IF;
    END;

    DBMS_OUTPUT.PUT_LINE(CHR(10));


    -- ========================================================
    -- TEST 4: NON-EXISTENT MEMBER
    -- EXPECTED: ORA-20023
    -- ========================================================
    DBMS_OUTPUT.PUT_LINE('--- TEST 4: ORA-20023 NON-EXISTENT MEMBER ---');
    v_bad_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    BEGIN
        INSERT INTO Point_Transactions (PointTransactionID, TransactionType, Points, TransactionDate, Remarks, MemberID, OrderID, VoucherID) VALUES (v_bad_txn_id, 'EARN', 10, SYSDATE, 'Expected ORA-20023', 'M9999', NULL, NULL);
        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - missing member was accepted.');
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20023 THEN
                DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - ORA-20023 triggered.');
                DBMS_OUTPUT.PUT_LINE('Test Member ID : M9999');
                DBMS_OUTPUT.PUT_LINE('Message        : ' || REGEXP_SUBSTR(SQLERRM, '^[^' || CHR(10) || ']+'));
            ELSE
                RAISE;
            END IF;
    END;
END;
/
UNDEFINE p_member_id

-- ============================================================
-- TRIGGER 2 DEMO: TRG_SYNC_MEMBER_POINT_BALANCE
-- This demo performs:
-- 1. Inserts a valid EARN transaction.
-- 2. Compares member balance before and after insertion.
-- 3. Confirms automatic balance synchronisation.
-- ============================================================

PROMPT
PROMPT ============================================================
PROMPT TRIGGER 2: TRG_SYNC_MEMBER_POINT_BALANCE DEMO
PROMPT ============================================================
PROMPT

ACCEPT p_member_id CHAR -
    PROMPT 'Existing Member ID: '

ACCEPT p_earn_points NUMBER DEFAULT 50 -
    PROMPT 'Positive EARN points (default 50): '

ACCEPT p_commit CHAR DEFAULT 'N' -
    PROMPT 'Commit valid demo transaction? [Y/N] (default N): '

DECLARE
    v_before  Member_Profiles.PointsBalance%TYPE;
    v_after   Member_Profiles.PointsBalance%TYPE;
    v_final   Member_Profiles.PointsBalance%TYPE;
    v_txn_id  Point_Transactions.PointTransactionID%TYPE;
    v_count   NUMBER;
BEGIN
    -- ========================================================
    -- VALIDATE DEMO INPUT
    -- ========================================================
    IF &p_earn_points <= 0 THEN
        RAISE_APPLICATION_ERROR(-20030, 'Please enter a positive EARN value.');
    END IF;

    SELECT COUNT(*) INTO v_count FROM Member_Profiles WHERE MemberID = '&p_member_id';

    IF v_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20031, 'Demo member does not exist. Please enter an existing MemberID.');
    END IF;


    -- ========================================================
    -- TEST 1: VALID EARN / AUTOMATIC BALANCE SYNC
    -- ========================================================
    SAVEPOINT before_sync_demo;

    v_before := FN_GET_POINT_BALANCE('&p_member_id');
    v_txn_id := 'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

    INSERT INTO Point_Transactions (PointTransactionID, TransactionType, Points, TransactionDate, Remarks, MemberID, OrderID, VoucherID) VALUES (v_txn_id, 'EARN', &p_earn_points, SYSDATE, 'Balance synchronization trigger demonstration', '&p_member_id', NULL, NULL);

    v_after := FN_GET_POINT_BALANCE('&p_member_id');

    DBMS_OUTPUT.PUT_LINE('--- TEST 1: VALID EARN / BALANCE SYNC ---');
    DBMS_OUTPUT.PUT_LINE('Transaction ID : ' || v_txn_id);
    DBMS_OUTPUT.PUT_LINE('Member ID      : ' || '&p_member_id');
    DBMS_OUTPUT.PUT_LINE('Before balance : ' || v_before);
    DBMS_OUTPUT.PUT_LINE('Points earned  : ' || &p_earn_points);
    DBMS_OUTPUT.PUT_LINE('After balance  : ' || v_after);

    IF v_after = v_before + &p_earn_points THEN
        DBMS_OUTPUT.PUT_LINE('RESULT         : PASS - balance automatically updated.');
    ELSE
        DBMS_OUTPUT.PUT_LINE('RESULT         : FAIL - unexpected balance.');
    END IF;

    DBMS_OUTPUT.PUT_LINE(CHR(10));


    -- ========================================================
    -- COMMIT / ROLLBACK DEMO TRANSACTION
    -- ========================================================
    IF UPPER('&p_commit') = 'Y' THEN
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Demo transaction committed.');
    ELSE
        ROLLBACK TO before_sync_demo;
        DBMS_OUTPUT.PUT_LINE('Demo transaction rolled back.');
    END IF;

    v_final := FN_GET_POINT_BALANCE('&p_member_id');
    DBMS_OUTPUT.PUT_LINE('Final balance  : ' || v_final);
END;
/

UNDEFINE p_member_id
UNDEFINE p_earn_points
UNDEFINE p_commit