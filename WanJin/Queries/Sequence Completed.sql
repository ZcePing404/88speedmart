--=====================================
-- 1. Sequence for Branches (B001 – B999)
--=====================================
CREATE SEQUENCE SEQ_BRANCH_ID
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

DECLARE
    v_max_num NUMBER;
BEGIN
    -- Find the maximum numeric part of existing BranchIDs (format BXXX)
    SELECT NVL(MAX(TO_NUMBER(SUBSTR(BranchID, 2))), 0)
    INTO v_max_num
    FROM Branches
    WHERE REGEXP_LIKE(BranchID, '^B[0-9]{3}$');  -- Matches B001 to B999

    -- Drop and recreate the sequence with the correct start value
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_BRANCH_ID';
    EXECUTE IMMEDIATE 'CREATE SEQUENCE SEQ_BRANCH_ID START WITH ' || (v_max_num + 1) || 
                      ' INCREMENT BY 1 NOCACHE NOCYCLE';
    
    DBMS_OUTPUT.PUT_LINE('SEQ_BRANCH_ID seeded to start at: ' || (v_max_num + 1));
END;
/
--=====================================
-- 2. Sequence for Items (I0001 – I9999)
--=====================================

CREATE SEQUENCE SEQ_ITEM_ID
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

DECLARE
    v_max_num NUMBER;
BEGIN
    -- Find the maximum numeric part of existing ItemIDs (format IXXXX)
    SELECT NVL(MAX(TO_NUMBER(SUBSTR(ItemID, 2))), 0)
    INTO v_max_num
    FROM Items
    WHERE REGEXP_LIKE(ItemID, '^I[0-9]{4}$');  -- Matches I0001 to I9999

    -- Drop and recreate the sequence with the correct start value
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_ITEM_ID';
    EXECUTE IMMEDIATE 'CREATE SEQUENCE SEQ_ITEM_ID START WITH ' || (v_max_num + 1) || 
                      ' INCREMENT BY 1 NOCACHE NOCYCLE';
    
    DBMS_OUTPUT.PUT_LINE('SEQ_ITEM_ID seeded to start at: ' || (v_max_num + 1));
END;
/
--=====================================
-- 3. Sequence for Product_Categories (PC001 – PC999)
--=====================================
CREATE SEQUENCE SEQ_CATEGORY_ID
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

DECLARE
    v_max_num NUMBER;
BEGIN
    -- Find the maximum numeric part of existing CategoryIDs (format PCXXX)
    SELECT NVL(MAX(TO_NUMBER(SUBSTR(CategoryID, 3))), 0)
    INTO v_max_num
    FROM Product_Categories
    WHERE REGEXP_LIKE(CategoryID, '^PC[0-9]{3}$');  -- Matches PC001 to PC999

    -- Drop and recreate the sequence with the correct start value
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_CATEGORY_ID';
    EXECUTE IMMEDIATE 'CREATE SEQUENCE SEQ_CATEGORY_ID START WITH ' || (v_max_num + 1) || 
                      ' INCREMENT BY 1 NOCACHE NOCYCLE';
    
    DBMS_OUTPUT.PUT_LINE('SEQ_CATEGORY_ID seeded to start at: ' || (v_max_num + 1));
END;
/
--=====================================
-- 4. Sequence for Staffs (S0001 – S9999)
--=====================================
CREATE SEQUENCE SEQ_STAFF_ID
    START WITH 1
    INCREMENT BY 1
    NOCACHE
    NOCYCLE;

DECLARE
    v_max_num NUMBER;
BEGIN
    -- Find the maximum numeric part of existing StaffIDs (format SXXXX)
    SELECT NVL(MAX(TO_NUMBER(SUBSTR(StaffID, 2))), 0)
    INTO v_max_num
    FROM Staffs
    WHERE REGEXP_LIKE(StaffID, '^S[0-9]{4}$');  -- Matches S0001 to S9999

    -- Drop and recreate the sequence with the correct start value
    EXECUTE IMMEDIATE 'DROP SEQUENCE SEQ_STAFF_ID';
    EXECUTE IMMEDIATE 'CREATE SEQUENCE SEQ_STAFF_ID START WITH ' || (v_max_num + 1) || 
                      ' INCREMENT BY 1 NOCACHE NOCYCLE';
    
    DBMS_OUTPUT.PUT_LINE('SEQ_STAFF_ID seeded to start at: ' || (v_max_num + 1));
END;
/