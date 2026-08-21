-- -----------------------------------------------------------------
-- PROCEDURE 2 EXAMPLE: process return request.
-- Replace IDs with valid records in your data.
-- -----------------------------------------------------------------
SET SERVEROUTPUT ON
SET VERIFY OFF
SET LINESIZE 180
SET PAGESIZE 100

PROMPT
PROMPT ============================================================
PROMPT                PROCESS RETURN REQUEST
PROMPT ============================================================
PROMPT
PROMPT Pending Return Requests
PROMPT ------------------------------------------------------------

COLUMN ReturnID         FORMAT A10
COLUMN OrderID          FORMAT A12
COLUMN ItemID           FORMAT A8
COLUMN ReturnReason     FORMAT A15
COLUMN QuantityReturned FORMAT 999
COLUMN RequestDate      FORMAT A12
COLUMN Status           FORMAT A10

SELECT
    ReturnID,
    OrderID,
    ItemID,
    ReturnReason,
    QuantityReturned,
    TO_CHAR(RequestDate, 'DD-MON-YYYY') AS RequestDate,
    Status
FROM Return_Requests
WHERE Status = 'PENDING'
ORDER BY RequestDate, ReturnID;

PROMPT
PROMPT ============================================================
PROMPT Resolution Options
PROMPT ============================================================
PROMPT 1 - REFUND
PROMPT 2 - REPLACE
PROMPT 3 - REJECT
PROMPT ============================================================
PROMPT

ACCEPT p_return_id CHAR PROMPT 'Enter Return ID                : '
ACCEPT p_staff_id CHAR PROMPT 'Enter Staff ID                 : '
ACCEPT p_resolution_no NUMBER PROMPT 'Choose Resolution [1-3]       : '
ACCEPT p_refund_amount NUMBER PROMPT 'Enter Refund Amount (0 if N/A): '
ACCEPT p_remarks CHAR PROMPT 'Enter Processing Remarks       : '

DECLARE
    v_resolution    Return_Requests.ResolutionType%TYPE;
    v_refund_amount Return_Requests.RefundAmount%TYPE;
BEGIN

    -- Convert menu number into the actual resolution type
    v_resolution :=
        CASE &p_resolution_no
            WHEN 1 THEN 'REFUND'
            WHEN 2 THEN 'REPLACE'
            WHEN 3 THEN 'REJECT'
            ELSE NULL
        END;

    -- Validate menu selection
    IF v_resolution IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20030,
            'Invalid resolution. Please select a number from 1 to 3.'
        );
    END IF;

    -- Only REFUND should contain a refund amount.
    -- REPLACE and REJECT automatically use RM0.
    IF v_resolution = 'REFUND' THEN
        v_refund_amount := &p_refund_amount;
    ELSE
        v_refund_amount := 0;
    END IF;

    PR_PROCESS_RETURN_REQUEST(
        p_return_id     => UPPER('&p_return_id'),
        p_staff_id      => UPPER('&p_staff_id'),
        p_resolution    => v_resolution,
        p_refund_amount => v_refund_amount,
        p_remarks       => '&p_remarks'
    );

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('================================================');
    DBMS_OUTPUT.PUT_LINE('RETURN REQUEST PROCESSED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('================================================');
    DBMS_OUTPUT.PUT_LINE(
        'Return ID  : ' || UPPER('&p_return_id')
    );
    DBMS_OUTPUT.PUT_LINE(
        'Staff ID   : ' || UPPER('&p_staff_id')
    );
    DBMS_OUTPUT.PUT_LINE(
        'Resolution : ' || v_resolution
    );

    IF v_resolution = 'REFUND' THEN
        DBMS_OUTPUT.PUT_LINE(
            'Refund     : RM ' ||
            TO_CHAR(v_refund_amount, 'FM999G999G990D00')
        );
    ELSE
        DBMS_OUTPUT.PUT_LINE(
            'Refund     : RM 0.00'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE('================================================');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('');
        DBMS_OUTPUT.PUT_LINE('================================================');
        DBMS_OUTPUT.PUT_LINE('RETURN PROCESSING FAILED');
        DBMS_OUTPUT.PUT_LINE('================================================');
        DBMS_OUTPUT.PUT_LINE('Reason: ' || SQLERRM);
        DBMS_OUTPUT.PUT_LINE('================================================');
END;
/

UNDEFINE p_return_id
UNDEFINE p_staff_id
UNDEFINE p_resolution_no
UNDEFINE p_refund_amount
UNDEFINE p_remarks