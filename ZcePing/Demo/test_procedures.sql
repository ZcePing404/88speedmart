SET SERVEROUTPUT ON SIZE UNLIMITED
SET VERIFY OFF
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
