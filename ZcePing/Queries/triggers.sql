SET SERVEROUTPUT ON SIZE UNLIMITED
-- ============================================================
-- TRIGGER 1 - VALIDATION / SYSTEM-WIDE POINT POLICY
--
-- Enforces:
--   EARN must be positive.
--   REDEEM / REFUND / EXPIRED must be negative.
--   Updating a transaction cannot change its MemberID.
--   INSERT / UPDATE / DELETE cannot cause a negative balance.
-- ============================================================

CREATE OR REPLACE TRIGGER TRG_VALIDATE_POINT_TRANSACTION
BEFORE INSERT OR UPDATE OR DELETE
ON Point_Transactions
FOR EACH ROW
DECLARE
    v_balance Member_Profiles.PointsBalance%TYPE;
BEGIN
    IF INSERTING OR UPDATING THEN
        IF :NEW.TransactionType = 'EARN'
           AND :NEW.Points <= 0
        THEN
            RAISE_APPLICATION_ERROR(
                -20020,
                'EARN point transaction must contain positive points.'
            );
        END IF;

        IF :NEW.TransactionType IN ('REDEEM', 'REFUND', 'EXPIRED')
           AND :NEW.Points >= 0
        THEN
            RAISE_APPLICATION_ERROR(
                -20021,
                :NEW.TransactionType ||
                ' point transaction must contain negative points.'
            );
        END IF;
    END IF;

    IF INSERTING THEN
        BEGIN
            SELECT PointsBalance
              INTO v_balance
              FROM Member_Profiles
             WHERE MemberID = :NEW.MemberID;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(
                    -20023,
                    'Point transaction rejected: member does not exist.'
                );
        END;

        IF v_balance + :NEW.Points < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20022,
                'Point transaction rejected: balance cannot become negative.'
            );
        END IF;

    ELSIF UPDATING THEN
        IF :NEW.MemberID <> :OLD.MemberID THEN
            RAISE_APPLICATION_ERROR(
                -20024,
                'MemberID cannot be changed on an existing point transaction.'
            );
        END IF;

        SELECT PointsBalance
          INTO v_balance
          FROM Member_Profiles
         WHERE MemberID = :OLD.MemberID;

        IF v_balance - :OLD.Points + :NEW.Points < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20022,
                'Point transaction update would make the balance negative.'
            );
        END IF;

    ELSIF DELETING THEN
        SELECT PointsBalance
          INTO v_balance
          FROM Member_Profiles
         WHERE MemberID = :OLD.MemberID;

        IF v_balance - :OLD.Points < 0 THEN
            RAISE_APPLICATION_ERROR(
                -20025,
                'Deleting this transaction would make the balance negative.'
            );
        END IF;
    END IF;
END;
/

SHOW ERRORS TRIGGER TRG_VALIDATE_POINT_TRANSACTION;

-- ============================================================
-- TRIGGER 2 - OPERATIONAL / AUTOMATIC BALANCE SYNCHRONISATION
--
-- Purpose:
--   Automatically keep Member_Profiles.PointsBalance synchronized
--   whenever Point_Transactions is INSERTed, UPDATEd or DELETEd.
--
-- This is an operational trigger, not only a validation trigger.
-- ============================================================

CREATE OR REPLACE TRIGGER TRG_SYNC_MEMBER_POINT_BALANCE
AFTER INSERT OR UPDATE OR DELETE
ON Point_Transactions
FOR EACH ROW
BEGIN
    IF INSERTING THEN
        UPDATE Member_Profiles
           SET PointsBalance = PointsBalance + :NEW.Points
         WHERE MemberID = :NEW.MemberID;

    ELSIF UPDATING THEN
        UPDATE Member_Profiles
           SET PointsBalance =
               PointsBalance - :OLD.Points + :NEW.Points
         WHERE MemberID = :NEW.MemberID;

    ELSIF DELETING THEN
        UPDATE Member_Profiles
           SET PointsBalance = PointsBalance - :OLD.Points
         WHERE MemberID = :OLD.MemberID;
    END IF;
END;
/

SHOW ERRORS TRIGGER TRG_SYNC_MEMBER_POINT_BALANCE;
