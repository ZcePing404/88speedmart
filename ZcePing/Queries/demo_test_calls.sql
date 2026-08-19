SET SERVEROUTPUT ON SIZE UNLIMITED
SET VERIFY OFF
SET LINESIZE 200

-- Report 1: choose one member that has point activity in the period.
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


-- TRIGGER
PROMPT
PROMPT ============================================================
PROMPT POINT BALANCE TRIGGER DEMO
PROMPT ============================================================
PROMPT

ACCEPT p_member_id CHAR -
    PROMPT 'Member ID: '

ACCEPT p_adjust_points NUMBER DEFAULT 50 -
    PROMPT 'Adjustment points (e.g. 50 or -50) (default 50): '

ACCEPT p_commit CHAR DEFAULT 'N' -
    PROMPT 'Commit demo transaction? [Y/N] (default N): '

DECLARE
    v_before NUMBER;
    v_after  NUMBER;
    v_txn_id Point_Transactions.PointTransactionID%TYPE;
BEGIN
    v_before := FN_GET_POINT_BALANCE('&p_member_id');

    v_txn_id :=
        'PT' || LPAD(SEQ_POINT_TRANSACTION_ID.NEXTVAL, 8, '0');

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
        &p_adjust_points,
        SYSDATE,
        'Trigger demonstration',
        '&p_member_id',
        NULL,
        NULL
    );

    v_after := FN_GET_POINT_BALANCE('&p_member_id');

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('Transaction ID : ' || v_txn_id);
    DBMS_OUTPUT.PUT_LINE('Member ID      : ' || '&p_member_id');
    DBMS_OUTPUT.PUT_LINE('Before balance : ' || v_before);
    DBMS_OUTPUT.PUT_LINE('Adjustment     : ' || &p_adjust_points);
    DBMS_OUTPUT.PUT_LINE('After balance  : ' || v_after);

    IF UPPER('&p_commit') = 'Y' THEN
        COMMIT;
        DBMS_OUTPUT.PUT_LINE('Demo transaction committed.');
    ELSE
        ROLLBACK;
        DBMS_OUTPUT.PUT_LINE('Demo transaction rolled back.');
    END IF;
END;
/

UNDEFINE p_member_id
UNDEFINE p_adjust_points
UNDEFINE p_commit
