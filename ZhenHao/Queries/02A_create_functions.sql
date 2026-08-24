-- ============================================================
-- USER-DEFINED FUNCTIONS
-- ============================================================

SET SERVEROUTPUT ON

PROMPT
PROMPT ============================================================
PROMPT 02A - USER-DEFINED FUNCTIONS
PROMPT ============================================================


-- ============================================================
-- FUNCTION 1
-- Returns the quantity of an ordered item that can still
-- be requested for return.
-- ============================================================

CREATE OR REPLACE FUNCTION FN_REMAINING_RETURN_QTY (
    p_order_id IN Ordered_Items.OrderID%TYPE,
    p_item_id  IN Ordered_Items.ItemID%TYPE
)
RETURN NUMBER
IS
    v_ordered_qty   Ordered_Items.Quantity%TYPE;
    v_returned_qty  NUMBER := 0;
BEGIN

    SELECT Quantity
    INTO v_ordered_qty
    FROM Ordered_Items
    WHERE OrderID = p_order_id
      AND ItemID = p_item_id;

    SELECT NVL(SUM(QuantityReturned), 0)
    INTO v_returned_qty
    FROM Return_Requests
    WHERE OrderID = p_order_id
      AND ItemID = p_item_id
      AND Status NOT IN ('REJECTED', 'CANCELLED');

    RETURN GREATEST(
        v_ordered_qty - v_returned_qty,
        0
    );

EXCEPTION
    WHEN NO_DATA_FOUND THEN
        RETURN NULL;
END;
/

SHOW ERRORS FUNCTION FN_REMAINING_RETURN_QTY;


-- ============================================================
-- FUNCTION 2
-- Calculates a percentage safely and prevents division by zero.
-- ============================================================

CREATE OR REPLACE FUNCTION FN_CALC_PERCENT (
    p_value IN NUMBER,
    p_total IN NUMBER
)
RETURN NUMBER
DETERMINISTIC
IS
BEGIN

    IF NVL(p_total, 0) = 0 THEN
        RETURN 0;
    END IF;

    RETURN ROUND(
        NVL(p_value, 0) / p_total * 100,
        2
    );

END;
/

SHOW ERRORS FUNCTION FN_CALC_PERCENT;


-- ============================================================
-- FUNCTION 3
-- Formats a numeric monetary amount in Malaysian Ringgit.
-- ============================================================

CREATE OR REPLACE FUNCTION FN_FORMAT_RM (
    p_amount IN NUMBER
)
RETURN VARCHAR2
DETERMINISTIC
IS
BEGIN

    RETURN
        'RM ' ||
        TO_CHAR(
            NVL(p_amount, 0),
            'FM999G999G999G990D00'
        );

END;
/

SHOW ERRORS FUNCTION FN_FORMAT_RM;


PROMPT
PROMPT ============================================================
PROMPT USER-DEFINED FUNCTIONS CREATED
PROMPT ============================================================