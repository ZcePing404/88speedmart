SET DEFINE ON
SET SERVEROUTPUT ON SIZE UNLIMITED

-- SEQUENCES
DECLARE
    v_member_start NUMBER := 1;
BEGIN
    -- Drop existing member sequence if it already exists.
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_MEMBER_ID';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    -- Determine next available MemberID number.
    SELECT NVL(MAX(TO_NUMBER(SUBSTR(MemberID, 2))), 0) + 1
      INTO v_member_start
      FROM Member_Profiles
     WHERE REGEXP_LIKE(MemberID, '^M[0-9]{4}$');

    -- Validate MemberID range.
    IF v_member_start > 9999 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'MemberID range M0001-M9999 has been exhausted.'
        );
    END IF;

    -- Create member sequence.
    EXECUTE IMMEDIATE
        'CREATE SEQUENCE SEQ_MEMBER_ID ' ||
        'START WITH ' || v_member_start || ' ' ||
        'INCREMENT BY 1 ' ||
        'MAXVALUE 9999 ' ||
        'NOCACHE NOCYCLE';

    DBMS_OUTPUT.PUT_LINE(
        'SEQ_MEMBER_ID created. Start value = ' || v_member_start
    );
END;
/

DECLARE
    v_point_start NUMBER := 1;
BEGIN
    -- Drop existing point transaction sequence if it already exists.
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_POINT_TRANSACTION_ID';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    -- Determine next available PointTransactionID number.
    SELECT NVL(
               MAX(TO_NUMBER(SUBSTR(PointTransactionID, 3))), 0) + 1
      INTO v_point_start
      FROM Point_Transactions
     WHERE REGEXP_LIKE(
               PointTransactionID,
               '^PT[0-9]{8}$'
           );

    -- Validate PointTransactionID range.
    IF v_point_start > 99999999 THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'PointTransactionID 8-digit range has been exhausted.'
        );
    END IF;

    -- Create point transaction sequence.
    EXECUTE IMMEDIATE
        'CREATE SEQUENCE SEQ_POINT_TRANSACTION_ID ' ||
        'START WITH ' || v_point_start || ' ' ||
        'INCREMENT BY 1 ' ||
        'MAXVALUE 99999999 ' ||
        'NOCACHE NOCYCLE';

    DBMS_OUTPUT.PUT_LINE(
        'SEQ_POINT_TRANSACTION_ID created. Start value = ' ||
        v_point_start
    );
END;
/


DECLARE
    v_next_order_no NUMBER;
BEGIN
    SELECT NVL(
               MAX(
                   CASE
                       WHEN REGEXP_LIKE(OrderID, '^O[0-9]+$')
                       THEN TO_NUMBER(SUBSTR(OrderID, 2))
                   END
               ),
               0
           ) + 1
      INTO v_next_order_no
      FROM Orders;

    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_ORDER_ID';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    EXECUTE IMMEDIATE
        'CREATE SEQUENCE SEQ_ORDER_ID ' ||
        'START WITH ' || v_next_order_no || ' ' ||
        'INCREMENT BY 1 NOCACHE NOCYCLE';
END;
/

-- REUSABLE FUNCTION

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
                -21010,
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
                'M' || LPAD(SEQ_MEMBER_ID.NEXTVAL, 4, '0');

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
