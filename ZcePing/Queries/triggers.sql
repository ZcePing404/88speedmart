SET SERVEROUTPUT ON SIZE UNLIMITED

-- TRIGGER 1: VALIDATE POINT TRANSACTION + KEEP MEMBER BALANCE IN SYNC
CREATE OR REPLACE TRIGGER TRG_VALIDATE_POINT_TRANSACTION
BEFORE INSERT
ON Point_Transactions
FOR EACH ROW
DECLARE
    v_balance Member_Profiles.PointsBalance%TYPE;
BEGIN
    -- EARN must add points.
    IF :NEW.TransactionType = 'EARN'
       AND :NEW.Points <= 0
    THEN
        RAISE_APPLICATION_ERROR(
            -20020,
            'EARN point transaction must contain positive points.'
        );
    END IF;

    -- REDEEM / REFUND / EXPIRED must deduct points.
    IF :NEW.TransactionType IN ('REDEEM', 'REFUND', 'EXPIRED')
       AND :NEW.Points >= 0
    THEN
        RAISE_APPLICATION_ERROR(
            -20021,
            :NEW.TransactionType ||
            ' point transaction must contain negative points.'
        );
    END IF;

    -- Lock the member row while validating the balance.
    BEGIN
        SELECT NVL(PointsBalance, 0)
          INTO v_balance
          FROM Member_Profiles
         WHERE MemberID = :NEW.MemberID
         FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20023,
                'Point transaction rejected: member does not exist.'
            );
    END;

    -- Prevent the resulting balance from becoming negative.
    IF v_balance + :NEW.Points < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20022,
            'Point transaction rejected: insufficient point balance.'
        );
    END IF;

    -- Keep the stored member balance synchronized with every valid point transaction.
    UPDATE Member_Profiles
       SET PointsBalance = v_balance + :NEW.Points
     WHERE MemberID = :NEW.MemberID;
END;
/

SHOW ERRORS TRIGGER TRG_VALIDATE_POINT_TRANSACTION;


-- TRIGGER 2: AUTOMATIC VOUCHER POINT REDEMPTION WHEN AN ORDER IS PAID
CREATE OR REPLACE TRIGGER TRG_REDEEM_VOUCHER_ON_ORDER
AFTER INSERT OR UPDATE
ON Orders
FOR EACH ROW
DECLARE
    v_member_id       Member_Profiles.MemberID%TYPE;
    v_member_status   Member_Profiles.Status%TYPE;
    v_balance         Member_Profiles.PointsBalance%TYPE;

    v_voucher_name    Vouchers.VoucherName%TYPE;
    v_points_required Vouchers.PointsRequired%TYPE;
    v_voucher_status  Vouchers.Status%TYPE;
    v_start_date      Vouchers.StartDate%TYPE;
    v_end_date        Vouchers.EndDate%TYPE;
    v_min_spend       Vouchers.MinSpendAmount%TYPE;

    v_txn_id          Point_Transactions.PointTransactionID%TYPE;
    v_pending_txn     Point_Transactions.PointTransactionID%TYPE;
    v_existing        NUMBER;
BEGIN
    IF UPDATING
       AND :OLD.PaymentStatus = 'PAID'
       AND NVL(:OLD.VoucherID, '#') <> NVL(:NEW.VoucherID, '#')
    THEN
        RAISE_APPLICATION_ERROR(
            -20031,
            'Voucher cannot be changed after an order has been paid.'
        );
    END IF;

    IF :NEW.VoucherID IS NOT NULL
       AND :NEW.PaymentStatus = 'PAID'
       AND (
            INSERTING
            OR
            (UPDATING AND :OLD.PaymentStatus <> 'PAID')
       )
    THEN
        BEGIN
            SELECT
                VoucherName,
                PointsRequired,
                Status,
                StartDate,
                EndDate,
                MinSpendAmount
              INTO
                v_voucher_name,
                v_points_required,
                v_voucher_status,
                v_start_date,
                v_end_date,
                v_min_spend
              FROM Vouchers
             WHERE VoucherID = :NEW.VoucherID;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(
                    -20024,
                    'Voucher ' || :NEW.VoucherID || ' does not exist.'
                );
        END;

        IF NVL(v_points_required, 0) > 0 THEN
            IF v_voucher_status <> 'ACTIVE' THEN
                RAISE_APPLICATION_ERROR(
                    -20025,
                    'Voucher is not ACTIVE.'
                );
            END IF;

            IF TRUNC(CAST(:NEW.OrderDateTime AS DATE))
               NOT BETWEEN TRUNC(v_start_date) AND TRUNC(v_end_date)
            THEN
                RAISE_APPLICATION_ERROR(
                    -20026,
                    'Voucher is not valid on the order date.'
                );
            END IF;

            IF :NEW.SubtotalAmount < v_min_spend THEN
                RAISE_APPLICATION_ERROR(
                    -20027,
                    'Order does not meet the voucher minimum spend. ' ||
                    'Minimum spend = RM' ||
                    TO_CHAR(v_min_spend, 'FM9999990.00')
                );
            END IF;

            IF :NEW.CustomerID IS NULL THEN
                RAISE_APPLICATION_ERROR(
                    -20028,
                    'Guest order cannot redeem a point voucher.'
                );
            END IF;

            BEGIN
                SELECT
                    MemberID,
                    Status,
                    PointsBalance
                  INTO
                    v_member_id,
                    v_member_status,
                    v_balance
                  FROM Member_Profiles
                 WHERE CustomerID = :NEW.CustomerID
                 FOR UPDATE;
            EXCEPTION
                WHEN NO_DATA_FOUND THEN
                    RAISE_APPLICATION_ERROR(
                        -20029,
                        'Customer is not a registered member.'
                    );
            END;

            IF v_member_status <> 'ACTIVE' THEN
                RAISE_APPLICATION_ERROR(
                    -20030,
                    'Only ACTIVE members can redeem point vouchers.'
                );
            END IF;

            SELECT COUNT(*)
              INTO v_existing
              FROM Point_Transactions
             WHERE OrderID = :NEW.OrderID
               AND VoucherID = :NEW.VoucherID
               AND TransactionType = 'REDEEM';

            IF v_existing = 0 THEN
                BEGIN
                    SELECT PointTransactionID
                      INTO v_pending_txn
                      FROM Point_Transactions
                     WHERE MemberID = v_member_id
                       AND VoucherID = :NEW.VoucherID
                       AND TransactionType = 'REDEEM'
                       AND Points = -v_points_required
                       AND OrderID IS NULL
                       AND ROWNUM = 1;

                    UPDATE Point_Transactions
                       SET OrderID = :NEW.OrderID,
                           Remarks = SUBSTR(
                               NVL(Remarks, '') ||
                               ' | Applied to order ' || :NEW.OrderID,
                               1,
                               500
                           )
                     WHERE PointTransactionID = v_pending_txn;

                EXCEPTION
                    WHEN NO_DATA_FOUND THEN
                        IF v_balance < v_points_required THEN
                            RAISE_APPLICATION_ERROR(
                                -20032,
                                'Insufficient points. Balance=' ||
                                v_balance || ', required=' ||
                                v_points_required || '.'
                            );
                        END IF;

                        v_txn_id :=
                            'PT' ||
                            LPAD(
                                SEQ_POINT_TRANSACTION_ID.NEXTVAL,
                                8,
                                '0'
                            );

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
                            'REDEEM',
                            -v_points_required,
                            CAST(:NEW.PaymentDateTime AS DATE),
                            'Automatic voucher redemption for order ' ||
                            :NEW.OrderID || ': ' || v_voucher_name,
                            v_member_id,
                            :NEW.OrderID,
                            :NEW.VoucherID
                        );
                END;
            END IF;
        END IF;
    END IF;
END;
/

SHOW ERRORS TRIGGER TRG_REDEEM_VOUCHER_ON_ORDER;
