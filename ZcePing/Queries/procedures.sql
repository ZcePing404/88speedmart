SET DEFINE OFF
SET SERVEROUTPUT ON SIZE UNLIMITED

-- ============================================================
-- TASK 8: ONE SEQUENCE
-- Shared ID generator for new MemberID and PointTransactionID.
-- ============================================================

DECLARE
    v_start NUMBER := 1;
BEGIN
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_ZP_REFERENCE';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    SELECT GREATEST(
               NVL((
                   SELECT MAX(
                       TO_NUMBER(REGEXP_SUBSTR(MemberID, '[0-9]+$'))
                   )
                   FROM Member_Profiles
                   WHERE REGEXP_LIKE(MemberID, '[0-9]+$')
               ), 0),
               NVL((
                   SELECT MAX(
                       TO_NUMBER(REGEXP_SUBSTR(PointTransactionID, '[0-9]+$'))
                   )
                   FROM Point_Transactions
                   WHERE REGEXP_LIKE(PointTransactionID, '[0-9]+$')
               ), 0)
           ) + 1
      INTO v_start
      FROM dual;

    EXECUTE IMMEDIATE
        'CREATE SEQUENCE SEQ_ZP_REFERENCE ' ||
        'START WITH ' || v_start || ' ' ||
        'INCREMENT BY 1 NOCACHE NOCYCLE';

    DBMS_OUTPUT.PUT_LINE(
        'SEQ_ZP_REFERENCE created. Start value = ' || v_start
    );
END;
/

-- ============================================================
-- TASK 8: REUSABLE FUNCTION
-- ============================================================

CREATE OR REPLACE FUNCTION FN_GET_POINT_BALANCE (
    p_member_id IN Member_Profiles.MemberID%TYPE
)
RETURN NUMBER
IS
    v_balance Member_Profiles.PointsBalance%TYPE;
BEGIN
    SELECT PointsBalance
      INTO v_balance
      FROM Member_Profiles
     WHERE MemberID = p_member_id;

    RETURN v_balance;

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Member ' || p_member_id || ' does not exist.'
        );
END;
/

SHOW ERRORS FUNCTION FN_GET_POINT_BALANCE;

-- ============================================================
-- PROCEDURE 1
-- REGISTER NEW MEMBER OR CHANGE/RENEW AN EXISTING MEMBER TIER
--
-- Data manipulation:
--   INSERT for new membership
--   UPDATE for existing membership
-- Validation:
--   customer and tier must exist
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_REGISTER_OR_UPGRADE_MEMBER (
    p_customer_id IN Customers.CustomerID%TYPE,
    p_tier_id     IN Member_Tiers.TierID%TYPE
)
IS
    v_customer_name Customers.CustomerName%TYPE;
    v_tier_name     Member_Tiers.TierName%TYPE;
    v_annual_fee    Member_Tiers.AnnualFee%TYPE;

    v_member_id     Member_Profiles.MemberID%TYPE;
    v_old_tier      Member_Profiles.TierID%TYPE;
    v_old_expiry    Member_Profiles.ExpiryDate%TYPE;
BEGIN
    BEGIN
        SELECT CustomerName
          INTO v_customer_name
          FROM Customers
         WHERE CustomerID = p_customer_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20010,
                'Customer ' || p_customer_id || ' does not exist.'
            );
    END;

    BEGIN
        SELECT TierName, AnnualFee
          INTO v_tier_name, v_annual_fee
          FROM Member_Tiers
         WHERE TierID = p_tier_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20011,
                'Membership tier ' || p_tier_id || ' does not exist.'
            );
    END;

    BEGIN
        SELECT MemberID, TierID, ExpiryDate
          INTO v_member_id, v_old_tier, v_old_expiry
          FROM Member_Profiles
         WHERE CustomerID = p_customer_id
         FOR UPDATE;

        UPDATE Member_Profiles
           SET TierID = p_tier_id,
               Status = 'ACTIVE',
               ExpiryDate =
                   ADD_MONTHS(
                       GREATEST(TRUNC(v_old_expiry), TRUNC(SYSDATE)),
                       12
                   )
         WHERE MemberID = v_member_id;

        DBMS_OUTPUT.PUT_LINE('Membership updated successfully.');
        DBMS_OUTPUT.PUT_LINE('Member ID   : ' || v_member_id);
        DBMS_OUTPUT.PUT_LINE('Customer    : ' || v_customer_name);
        DBMS_OUTPUT.PUT_LINE('Old Tier ID : ' || v_old_tier);
        DBMS_OUTPUT.PUT_LINE('New Tier    : ' || v_tier_name);
        DBMS_OUTPUT.PUT_LINE(
            'Annual Fee  : RM ' || TO_CHAR(v_annual_fee, 'FM999,990.00')
        );

    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            v_member_id :=
                'M' || LPAD(SEQ_ZP_REFERENCE.NEXTVAL, 8, '0');

            INSERT INTO Member_Profiles (
                MemberID,
                JoinDate,
                ExpiryDate,
                PointsBalance,
                Status,
                CustomerID,
                TierID
            )
            VALUES (
                v_member_id,
                TRUNC(SYSDATE),
                ADD_MONTHS(TRUNC(SYSDATE), 12),
                0,
                'ACTIVE',
                p_customer_id,
                p_tier_id
            );

            DBMS_OUTPUT.PUT_LINE('New membership registered successfully.');
            DBMS_OUTPUT.PUT_LINE('Member ID  : ' || v_member_id);
            DBMS_OUTPUT.PUT_LINE('Customer   : ' || v_customer_name);
            DBMS_OUTPUT.PUT_LINE('Tier       : ' || v_tier_name);
            DBMS_OUTPUT.PUT_LINE(
                'Annual Fee : RM ' || TO_CHAR(v_annual_fee, 'FM999,990.00')
            );
    END;
END;
/

SHOW ERRORS PROCEDURE PR_REGISTER_OR_UPGRADE_MEMBER;

-- ============================================================
-- PROCEDURE 2
-- REDEEM MEMBER POINTS FOR A VOUCHER
--
-- Important integration:
--   This procedure INSERTS the REDEEM point transaction.
--   TRG_SYNC_MEMBER_POINT_BALANCE then updates PointsBalance
--   automatically. The procedure must NOT deduct the balance again.
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_REDEEM_MEMBER_POINTS (
    p_member_id      IN  Member_Profiles.MemberID%TYPE,
    p_voucher_id     IN  Vouchers.VoucherID%TYPE,
    p_transaction_id OUT Point_Transactions.PointTransactionID%TYPE
)
IS
    v_member_status  Member_Profiles.Status%TYPE;
    v_balance        Member_Profiles.PointsBalance%TYPE;

    v_voucher_name   Vouchers.VoucherName%TYPE;
    v_points_needed  Vouchers.PointsRequired%TYPE;
    v_voucher_status Vouchers.Status%TYPE;
    v_start_date     Vouchers.StartDate%TYPE;
    v_end_date       Vouchers.EndDate%TYPE;
BEGIN
    BEGIN
        SELECT Status, PointsBalance
          INTO v_member_status, v_balance
          FROM Member_Profiles
         WHERE MemberID = p_member_id
         FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20012,
                'Member ' || p_member_id || ' does not exist.'
            );
    END;

    IF v_member_status <> 'ACTIVE' THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'Only ACTIVE members can redeem points.'
        );
    END IF;

    BEGIN
        SELECT
            VoucherName,
            PointsRequired,
            Status,
            StartDate,
            EndDate
          INTO
            v_voucher_name,
            v_points_needed,
            v_voucher_status,
            v_start_date,
            v_end_date
          FROM Vouchers
         WHERE VoucherID = p_voucher_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20014,
                'Voucher ' || p_voucher_id || ' does not exist.'
            );
    END;

    IF v_voucher_status <> 'ACTIVE'
       OR TRUNC(SYSDATE)
          NOT BETWEEN TRUNC(v_start_date) AND TRUNC(v_end_date)
    THEN
        RAISE_APPLICATION_ERROR(
            -20015,
            'Voucher is not active for the current date.'
        );
    END IF;

    IF NVL(v_points_needed, 0) <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20016,
            'Selected voucher does not require redeemable points.'
        );
    END IF;

    IF v_balance < v_points_needed THEN
        RAISE_APPLICATION_ERROR(
            -20017,
            'Insufficient points. Balance=' || v_balance ||
            ', required=' || v_points_needed || '.'
        );
    END IF;

    p_transaction_id :=
        'PT' || LPAD(SEQ_ZP_REFERENCE.NEXTVAL, 8, '0');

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
        p_transaction_id,
        'REDEEM',
        -v_points_needed,
        SYSDATE,
        'Redeemed for voucher: ' || v_voucher_name,
        p_member_id,
        NULL,
        p_voucher_id
    );

    DBMS_OUTPUT.PUT_LINE('Point redemption successful.');
    DBMS_OUTPUT.PUT_LINE('Transaction ID : ' || p_transaction_id);
    DBMS_OUTPUT.PUT_LINE('Member ID      : ' || p_member_id);
    DBMS_OUTPUT.PUT_LINE('Voucher        : ' || v_voucher_name);
    DBMS_OUTPUT.PUT_LINE('Points used    : ' || v_points_needed);
    DBMS_OUTPUT.PUT_LINE(
        'New balance    : ' || FN_GET_POINT_BALANCE(p_member_id)
    );
END;
/

SHOW ERRORS PROCEDURE PR_REDEEM_MEMBER_POINTS;
