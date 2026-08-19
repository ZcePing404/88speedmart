-- ==================================================================
-- 4. TRIGGERS (**3 – Enforcing Business Rules)
-- ==================================================================
-- ==========================================================
-- Trigger 1: Prevent closing a branch that still has stock
-- ==========================================================
CREATE OR REPLACE TRIGGER trg_prevent_branch_close_stock
BEFORE UPDATE OF ClosingDate ON Branches
FOR EACH ROW
DECLARE
    v_stock_item_count NUMBER;
BEGIN
    -- Run only when the branch is being closed or its closing date changes
    IF :NEW.ClosingDate IS NOT NULL
       AND (
            :OLD.ClosingDate IS NULL
            OR :NEW.ClosingDate <> :OLD.ClosingDate
       )
    THEN
        SELECT COUNT(*)
        INTO v_stock_item_count
        FROM Stocks
        WHERE BranchID = :OLD.BranchID
          AND QuantityOnHand > 0;

        IF v_stock_item_count > 0 THEN
            RAISE_APPLICATION_ERROR(
                -20120,
                'Branch ' || :OLD.BranchID ||
                ' cannot be closed because it still has stock on hand.'
            );
        END IF;
    END IF;
END;
/

UPDATE Branches
SET ClosingDate = GREATEST(SYSDATE, OpeningDate)
WHERE BranchID = 'B002';
-- ==========================================================
-- Trigger 2: Ensure each active branch retains minimum staff
-- Policy: each open branch needs at least one staff member
-- in each role: MANAGER, ADMIN, CASHIER, STOCK_STAFF.
-- ==========================================================
CREATE OR REPLACE TRIGGER trg_ensure_minimal_staff
FOR UPDATE OR DELETE ON Staffs
COMPOUND TRIGGER

    -- Stores each affected branch once only
    TYPE t_branch_set IS TABLE OF PLS_INTEGER INDEX BY VARCHAR2(10);
    v_affected_branches t_branch_set;

    PROCEDURE add_branch (
        p_branch_id IN Staffs.BranchID%TYPE
    )
    IS
    BEGIN
        IF p_branch_id IS NOT NULL THEN
            v_affected_branches(p_branch_id) := 1;
        END IF;
    END add_branch;

    BEFORE EACH ROW IS
    BEGIN
        -- Deleting an active staff member may cause a shortage
        IF DELETING THEN
            IF :OLD.ResignedDate IS NULL THEN
                add_branch(:OLD.BranchID);
            END IF;

        -- Only role, branch, and resignation changes affect staffing
        ELSIF UPDATING('ROLE')
           OR UPDATING('BRANCHID')
           OR UPDATING('RESIGNEDDATE')
        THEN
            -- Check the staff member's former active branch
            IF :OLD.ResignedDate IS NULL THEN
                add_branch(:OLD.BranchID);
            END IF;

            -- Check the staff member's new active branch
            IF :NEW.ResignedDate IS NULL THEN
                add_branch(:NEW.BranchID);
            END IF;
        END IF;
    END BEFORE EACH ROW;

    AFTER STATEMENT IS
        v_branch_id   Staffs.BranchID%TYPE;
        v_open_branch NUMBER;
        v_manager     NUMBER;
        v_admin       NUMBER;
        v_cashier     NUMBER;
        v_stock_staff NUMBER;
    BEGIN
        v_branch_id := v_affected_branches.FIRST;

        WHILE v_branch_id IS NOT NULL LOOP

            -- The rule applies only to an open branch
            SELECT COUNT(*)
            INTO v_open_branch
            FROM Branches
            WHERE BranchID = v_branch_id
              AND ClosingDate IS NULL;

            IF v_open_branch > 0 THEN
                SELECT
                    COUNT(CASE WHEN Role = 'MANAGER' THEN 1 END),
                    COUNT(CASE WHEN Role = 'ADMIN' THEN 1 END),
                    COUNT(CASE WHEN Role = 'CASHIER' THEN 1 END),
                    COUNT(CASE WHEN Role = 'STOCK_STAFF' THEN 1 END)
                INTO
                    v_manager,
                    v_admin,
                    v_cashier,
                    v_stock_staff
                FROM Staffs
                WHERE BranchID = v_branch_id
                  AND ResignedDate IS NULL;

                IF v_manager < 1 THEN
                    RAISE_APPLICATION_ERROR(
                        -20140,
                        'Open branch ' || v_branch_id ||
                        ' must have at least one MANAGER.'
                    );
                END IF;

                IF v_admin < 1 THEN
                    RAISE_APPLICATION_ERROR(
                        -20141,
                        'Open branch ' || v_branch_id ||
                        ' must have at least one ADMIN.'
                    );
                END IF;

                IF v_cashier < 1 THEN
                    RAISE_APPLICATION_ERROR(
                        -20142,
                        'Open branch ' || v_branch_id ||
                        ' must have at least one CASHIER.'
                    );
                END IF;

                IF v_stock_staff < 1 THEN
                    RAISE_APPLICATION_ERROR(
                        -20143,
                        'Open branch ' || v_branch_id ||
                        ' must have at least one STOCK_STAFF.'
                    );
                END IF;
            END IF;

            v_branch_id := v_affected_branches.NEXT(v_branch_id);
        END LOOP;
    END AFTER STATEMENT;

END;
/

UPDATE Staffs
SET ResignedDate = GREATEST(SYSDATE, HireDate)
WHERE StaffID = 'S0002';