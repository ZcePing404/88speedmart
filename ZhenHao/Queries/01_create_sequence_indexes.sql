SET SERVEROUTPUT ON
SET ECHO OFF

PROMPT ============================================================
PROMPT 01 - CREATE SEQUENCE AND INDEXES
PROMPT ============================================================

-- -----------------------------------------------------------------
-- EXTRA EFFORT 1: SEQUENCE
-- Used by PR_CREATE_RETURN_REQUEST to generate ReturnID values
-- such as R000000001, R000000002, ...
-- -----------------------------------------------------------------
DECLARE
    v_start_with NUMBER;
BEGIN
    -- Find the largest numeric portion of existing ReturnID values
    SELECT NVL(
               MAX(TO_NUMBER(SUBSTR(TRIM(ReturnID), 2))),
               0
           ) + 1
    INTO v_start_with
    FROM Return_Requests
    WHERE REGEXP_LIKE(TRIM(ReturnID), '^R[0-9]+$');

    -- Drop old sequence if it already exists
    BEGIN
        EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_RETURN_ID';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -2289 THEN
                RAISE;
            END IF;
    END;

    -- Recreate sequence from the correct next number
    EXECUTE IMMEDIATE
        'CREATE SEQUENCE SEQ_RETURN_ID ' ||
        'START WITH ' || v_start_with || ' ' ||
        'INCREMENT BY 1 ' ||
        'NOCACHE ' ||
        'NOCYCLE';

    DBMS_OUTPUT.PUT_LINE(
        'SEQ_RETURN_ID created. Next numeric value = ' ||
        v_start_with
    );
END;
/

-- -----------------------------------------------------------------
-- EXTRA EFFORT 2: INDEXES
-- Index 1 supports voucher/date analysis in Query 1 and Report 1.
-- Index 2 supports return validation, procedures, trigger and Report 2.
-- -----------------------------------------------------------------
BEGIN
    BEGIN
        EXECUTE IMMEDIATE 'DROP INDEX IDX_ORDERS_VOUCHER_DATE';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -1418 THEN
                RAISE;
            END IF;
    END;

    BEGIN
        EXECUTE IMMEDIATE 'DROP INDEX IDX_RETURN_ORDER_ITEM_STATUS';
    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE != -1418 THEN
                RAISE;
            END IF;
    END;
END;
/

CREATE INDEX IDX_ORDERS_VOUCHER_DATE
    ON Orders (VoucherID, OrderDateTime);

CREATE INDEX IDX_RETURN_ORDER_ITEM_STATUS
    ON Return_Requests (OrderID, ItemID, Status);

PROMPT Sequence and indexes created successfully.
