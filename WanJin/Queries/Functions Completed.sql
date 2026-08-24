-- ==================================================================================================
-- 1. FUNCTION: Branch Operational Status Checker
-- ==================================================================================================
CREATE OR REPLACE FUNCTION FN_IS_BRANCH_ACTIVE (
    p_branch_id IN Branches.BranchID%TYPE
) RETURN NUMBER
IS
    v_count NUMBER;
BEGIN
    IF p_branch_id IS NULL THEN 
		RETURN 0;
    END IF;

    SELECT COUNT(*)
    INTO v_count
    FROM Branches
    WHERE BranchID = p_branch_id AND ClosingDate IS NULL;

    IF v_count > 0 THEN
        RETURN 1; -- Branch exists and is active
    ELSE
        RETURN 0; -- Branch is closed or non-existent
    END IF;
EXCEPTION
    WHEN OTHERS THEN RETURN 0;
END FN_IS_BRANCH_ACTIVE;
/

-- ==================================================================================================
-- 2. FUNCTION: Item Unit Cost Calculation
-- ==================================================================================================
-- Falls back safely to Unit Cost, then 0 to prevent NULL multiplication)
CREATE OR REPLACE FUNCTION FN_GET_EFFECTIVE_ITEM_COST (
    p_avg_cost  IN NUMBER,
    p_unit_cost IN NUMBER
) RETURN NUMBER IS
BEGIN
    RETURN NVL(p_avg_cost, NVL(p_unit_cost, 0));
END;
/

-- ==================================================================================================
-- 3. FUNCTION: Stock Health Status Categorizer
-- ==================================================================================================
CREATE OR REPLACE FUNCTION FN_GET_STOCK_STATUS (
    p_qty_on_hand IN NUMBER,
    p_reorder_lvl IN NUMBER
) RETURN VARCHAR2 IS
    v_qoh NUMBER := NVL(p_qty_on_hand, 0);
    v_lvl NUMBER := NVL(p_reorder_lvl, 0);
BEGIN
    IF v_qoh <= v_lvl THEN
        RETURN 'LOW_STOCK';
    ELSIF v_qoh > (v_lvl * 2) THEN
        RETURN 'OVERSTOCK';
    ELSE
        RETURN 'NORMAL';
    END IF;
END;
/
-- ==================================================================================================
-- 4. FUNCTION: Active Staff Count Evaluator
-- ==================================================================================================
CREATE OR REPLACE FUNCTION FN_GET_ACTIVE_STAFF_COUNT (
    p_branch_id IN Staffs.BranchID%TYPE,
    p_role      IN Staffs.Role%TYPE DEFAULT NULL
) RETURN NUMBER
IS
    v_staff_count NUMBER := 0;
BEGIN
    IF p_branch_id IS NULL THEN
        RETURN 0;
    END IF;

    SELECT COUNT(*)
    INTO v_staff_count
    FROM Staffs
    WHERE BranchID = p_branch_id 
	AND ResignedDate IS NULL
	AND (p_role IS NULL OR UPPER(Role) = UPPER(p_role));

    RETURN v_staff_count;
	
EXCEPTION
    WHEN OTHERS THEN RETURN 0;
END FN_GET_ACTIVE_STAFF_COUNT;
/

-- ==================================================================================================
-- 5. FUNCTION: Currency Formatting Function
-- ==================================================================================================
CREATE OR REPLACE FUNCTION FN_FORMAT_RM (
    p_amount IN NUMBER
) RETURN VARCHAR2 IS
BEGIN
    RETURN 'RM ' || TRIM(TO_CHAR(NVL(p_amount, 0), '999,999,990.00'));
END;
/
