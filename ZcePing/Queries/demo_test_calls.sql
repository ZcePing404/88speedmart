SET SERVEROUTPUT ON SIZE UNLIMITED

PROMPT ============================================================
PROMPT REPORT DEMOS
PROMPT ============================================================

-- Report 1: choose one member that has point activity in the period.
DECLARE
    v_member_id Member_Profiles.MemberID%TYPE;
BEGIN
    SELECT MIN(MemberID)
      INTO v_member_id
      FROM Point_Transactions
     WHERE TransactionDate >= DATE '2022-01-01'
       AND TransactionDate <  DATE '2026-07-01';

    IF v_member_id IS NOT NULL THEN
        PR_MEMBER_POINT_STATEMENT(
            p_member_id     => v_member_id,
            p_start_date    => DATE '2025-01-01',
            p_end_date      => DATE '2026-06-30',
            p_rows_per_page => 15
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE('No member point activity found.');
    END IF;
END;
/

-- Report 2: monthly MyKasih report.
BEGIN
    PR_MONTHLY_MYKASIH_REPORT(
        p_year          => 2022,
        p_month         => 1,
        p_rows_per_page => 15
    );
END;
/

PROMPT ============================================================
PROMPT DATA-CHANGING PROCEDURE EXAMPLES
PROMPT Keep commented until valid IDs are selected.
PROMPT ============================================================

/*
BEGIN
    PR_REGISTER_OR_UPGRADE_MEMBER(
        p_customer_id => 'C0001',
        p_tier_id     => 'T002'
    );
    ROLLBACK;
END;
/
*/

/*
DECLARE
    v_txn_id Point_Transactions.PointTransactionID%TYPE;
BEGIN
    PR_REDEEM_MEMBER_POINTS(
        p_member_id      => 'M0001',
        p_voucher_id     => 'V040',
        p_transaction_id => v_txn_id
    );

    DBMS_OUTPUT.PUT_LINE('Created transaction: ' || v_txn_id);
    ROLLBACK;
END;
/
*/

PROMPT ============================================================
PROMPT OPTIONAL OPERATIONAL TRIGGER DEMO
PROMPT Demonstrates automatic PointsBalance synchronization.
PROMPT ============================================================

/*
DECLARE
    v_member_id Member_Profiles.MemberID%TYPE;
    v_before    NUMBER;
    v_after     NUMBER;
    v_txn_id    Point_Transactions.PointTransactionID%TYPE;
BEGIN
    SELECT MIN(MemberID)
      INTO v_member_id
      FROM Member_Profiles
     WHERE Status = 'ACTIVE';

    v_before := FN_GET_POINT_BALANCE(v_member_id);
    v_txn_id := 'PT' || LPAD(SEQ_ZP_REFERENCE.NEXTVAL, 8, '0');

    INSERT INTO Point_Transactions (
        PointTransactionID,
        TransactionType,
        Points,
        TransactionDate,
        Remarks,
        MemberID,
        OrderID,
        VoucherID
    )
    VALUES (
        v_txn_id,
        'ADJUST',
        50,
        SYSDATE,
        'Trigger demonstration',
        v_member_id,
        NULL,
        NULL
    );

    v_after := FN_GET_POINT_BALANCE(v_member_id);

    DBMS_OUTPUT.PUT_LINE('Member ID : ' || v_member_id);
    DBMS_OUTPUT.PUT_LINE('Before    : ' || v_before);
    DBMS_OUTPUT.PUT_LINE('After +50 : ' || v_after);

    ROLLBACK;
END;
/
*/
