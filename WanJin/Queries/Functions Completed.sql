--Used in Report 2, item_detail_cur
CREATE OR REPLACE FUNCTION fn_stock_status (
    p_quantity_on_hand IN NUMBER,
    p_reorder_level    IN NUMBER
)
RETURN VARCHAR2
DETERMINISTIC
IS
BEGIN
    IF p_quantity_on_hand IS NULL
       OR p_reorder_level IS NULL THEN
        RETURN 'UNKNOWN';

    ELSIF p_quantity_on_hand <= p_reorder_level THEN
        RETURN 'REORDER';

    ELSIF p_quantity_on_hand > p_reorder_level * 2 THEN
        RETURN 'OVERSTOCK';

    ELSE
        RETURN 'NORMAL';
    END IF;
END;
/


-- RPT_BRANCH_INVENTORY and PRC_RPT_STOCK_ANALYSIS
CREATE OR REPLACE FUNCTION fn_format_rm (
    p_amount IN NUMBER
)
RETURN VARCHAR2
DETERMINISTIC
IS
BEGIN
    RETURN 'RM ' ||
           TO_CHAR(
               NVL(p_amount, 0),
               'FM999,999,999,990.00'
           );
END;
/