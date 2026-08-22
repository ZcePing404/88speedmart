SET SERVEROUTPUT ON SIZE UNLIMITED

-- ============================================================
-- TRIGGER 1 - VALIDATE NEW POINT TRANSACTION
--
-- Point_Transactions is treated as an append-only transaction
-- history. Normal business operations create NEW transactions;
-- they do not edit or delete old transactions.
--
-- Enforces on INSERT:
--   EARN must be positive.
--   REDEEM / REFUND / EXPIRED must be negative.
--   ADJUST may be positive or negative.
--   The member must exist.
--   The new transaction must not make PointsBalance negative.
-- ============================================================

CREATE OR REPLACE TRIGGER TRG_VALIDATE_POINT_TRANSACTION
BEFORE INSERT
ON Point_Transactions
FOR EACH ROW
DECLARE
    v_balance Member_Profiles.PointsBalance%TYPE;
BEGIN
    -- EARN adds points.
    IF :NEW.TransactionType = 'EARN'
       AND :NEW.Points <= 0
    THEN
        RAISE_APPLICATION_ERROR(
            -20020,
            'EARN point transaction must contain positive points.'
        );
    END IF;

    -- These transaction types deduct points.
    IF :NEW.TransactionType IN ('REDEEM', 'REFUND', 'EXPIRED')
       AND :NEW.Points >= 0
    THEN
        RAISE_APPLICATION_ERROR(
            -20021,
            :NEW.TransactionType ||
            ' point transaction must contain negative points.'
        );
    END IF;

    -- Lock the member row while checking the current balance.
    -- This also prevents two concurrent deductions from both
    -- using the same old balance.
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

    -- Prevent the member balance from becoming negative.
    IF v_balance + :NEW.Points < 0 THEN
        RAISE_APPLICATION_ERROR(
            -20022,
            'Point transaction rejected: balance cannot become negative.'
        );
    END IF;
END;
/

SHOW ERRORS TRIGGER TRG_VALIDATE_POINT_TRANSACTION;

-- ============================================================
-- TRIGGER 2 - AUTOMATIC MEMBER POINT BALANCE SYNCHRONISATION
--
-- Runs only after a valid Point_Transactions row is inserted.
-- The validation trigger runs first. If validation fails, this
-- trigger never executes.
-- ============================================================

CREATE OR REPLACE TRIGGER TRG_SYNC_MEMBER_POINT_BALANCE
AFTER INSERT
ON Point_Transactions
FOR EACH ROW
BEGIN
    UPDATE Member_Profiles
       SET PointsBalance = NVL(PointsBalance, 0) + :NEW.Points
     WHERE MemberID = :NEW.MemberID;
END;
/

SHOW ERRORS TRIGGER TRG_SYNC_MEMBER_POINT_BALANCE;
