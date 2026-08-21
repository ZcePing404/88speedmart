-- -----------------------------------------------------------------
-- PROCEDURE 1 EXAMPLE: create return request.
-- Replace OrderID and ItemID with a COMPLETED order/item in your data.
-- -----------------------------------------------------------------
SET SERVEROUTPUT ON
SET VERIFY OFF

PROMPT
PROMPT ============================================================
PROMPT              CREATE RETURN REQUEST
PROMPT ============================================================
PROMPT
PROMPT Return Reasons
PROMPT =====================
PROMPT 1 - MISSING
PROMPT 2 - WRONG_ITEM
PROMPT 3 - EXPIRED
PROMPT 4 - BROKEN
PROMPT 5 - OTHER
PROMPT
PROMPT ============================================================

ACCEPT p_order_id CHAR PROMPT 'Enter Order ID              : '
ACCEPT p_item_id CHAR PROMPT 'Enter Item ID               : '
ACCEPT p_quantity NUMBER PROMPT 'Enter Quantity to Return    : '
ACCEPT p_reason_no NUMBER PROMPT 'Choose Return Reason [1-5]  : '
ACCEPT p_remarks CHAR PROMPT 'Enter Remarks               : '

DECLARE
    v_return_id    Return_Requests.ReturnID%TYPE;
    v_reason       Return_Requests.ReturnReason%TYPE;
BEGIN
    v_reason :=
        CASE &p_reason_no
            WHEN 1 THEN 'MISSING'
            WHEN 2 THEN 'WRONG_ITEM'
            WHEN 3 THEN 'EXPIRED'
            WHEN 4 THEN 'BROKEN'
            WHEN 5 THEN 'OTHER'
            ELSE NULL
        END;

    IF v_reason IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20020,
            'Invalid return reason. Please select a number from 1 to 5.'
        );
    END IF;

    PR_CREATE_RETURN_REQUEST(
        p_order_id          => UPPER('&p_order_id'),
        p_item_id           => UPPER('&p_item_id'),
        p_quantity_returned => &p_quantity,
        p_return_reason     => v_reason,
        p_remarks           => '&p_remarks',
        p_return_id         => v_return_id
    );

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('==============================================');
    DBMS_OUTPUT.PUT_LINE('RETURN REQUEST CREATED SUCCESSFULLY');
    DBMS_OUTPUT.PUT_LINE('==============================================');
    DBMS_OUTPUT.PUT_LINE('Return ID : ' || v_return_id);
    DBMS_OUTPUT.PUT_LINE('Order ID  : ' || UPPER('&p_order_id'));
    DBMS_OUTPUT.PUT_LINE('Item ID   : ' || UPPER('&p_item_id'));
    DBMS_OUTPUT.PUT_LINE('Quantity  : ' || &p_quantity);
    DBMS_OUTPUT.PUT_LINE('Reason    : ' || v_reason);
    DBMS_OUTPUT.PUT_LINE('Status    : PENDING');
    DBMS_OUTPUT.PUT_LINE('==============================================');

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('');
        DBMS_OUTPUT.PUT_LINE('==============================================');
        DBMS_OUTPUT.PUT_LINE('RETURN REQUEST FAILED');
        DBMS_OUTPUT.PUT_LINE('==============================================');
        DBMS_OUTPUT.PUT_LINE(SQLERRM);
        DBMS_OUTPUT.PUT_LINE('==============================================');
END;
/

UNDEFINE p_order_id
UNDEFINE p_item_id
UNDEFINE p_quantity
UNDEFINE p_reason_no
UNDEFINE p_remarks