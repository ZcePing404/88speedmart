/*====================================================================================================
TRIGGER DOCUMENTATION: TGR_BRANCH_CLOSURE
====================================================================================================
1. PURPOSE & OVERVIEW
   Enforces end-to-end operational decommissioning governance when a branch is marked for closure 
   (ClosingDate updated). The trigger performs multi-table validations to prevent premature closure 
   and automatically purges zero-balance stock tracking records upon successful validation.

2. BUSINESS RULES & SYSTEM POLICY ENFORCEMENT
   * Rule 1: Temporal Integrity
     - Closing Date cannot precede the branch's original Opening Date.
   * Rule 2: Zero Inventory Policy
     - Branch cannot close if any stock item has a positive quantity (QuantityOnHand > 0).
   * Rule 3: Workforce Offboarding & Reassignment
     - Branch cannot close while active staff remain assigned to it (ResignedDate IS NULL).
   * Rule 4: Transaction & Order Schedule Lockout
     - Branch cannot close if orders are timestamped on or after the proposed Closing Date.
     - Branch cannot close if open, unfulfilled, or pending customer orders exist.
   * Rule 5: Automated Inventory Record Decommissioning
     - Upon passing all validation gates, empty inventory rows (QuantityOnHand = 0) for the branch 
       are automatically purged to optimize database storage and prevent stale inventory references.
====================================================================================================*/
CREATE OR REPLACE TRIGGER TGR_BRANCH_CLOSURE
BEFORE UPDATE OF ClosingDate ON Branches
FOR EACH ROW
DECLARE
    v_stock_count     NUMBER;
    v_active_staff    NUMBER;
    v_future_orders   NUMBER;
    v_pending_orders  NUMBER;
BEGIN
    -- STEP 1: DETECT CLOSING DATE INITIALIZATION OR MODIFICATION
    IF :NEW.ClosingDate IS NOT NULL
       AND (
            :OLD.ClosingDate IS NULL OR :NEW.ClosingDate <> :OLD.ClosingDate
       )
    THEN
        -- STEP 2: TEMPORAL VALIDATION
        IF :NEW.ClosingDate < :OLD.OpeningDate THEN
            RAISE_APPLICATION_ERROR(-20814, 'Closure Failed: Closing date (' || TO_CHAR(:NEW.ClosingDate, 'YYYY-MM-DD') ||') cannot be earlier than opening date (' || TO_CHAR(:OLD.OpeningDate, 'YYYY-MM-DD') || ').');
        END IF;

        -- STEP 3: PHYSICAL INVENTORY VALIDATION
        SELECT COUNT(*)
        INTO v_stock_count
        FROM Stocks
        WHERE BranchID = :OLD.BranchID AND QuantityOnHand > 0;

        IF v_stock_count > 0 THEN
            RAISE_APPLICATION_ERROR(-20815, 'Closure Failed: Branch ' || :OLD.BranchID || ' still holds ' || v_stock_count || ' line item(s) with active stock on hand.');
        END IF;

        -- STEP 4: WORKFORCE OFFBOARDING VALIDATION
        v_active_staff := fn_get_active_staff_count(:OLD.BranchID);

        IF v_active_staff > 0 THEN
            RAISE_APPLICATION_ERROR(
                -20816, 'Closure Failed: Branch ' || :OLD.BranchID || ' has ' || v_active_staff || ' active staff member(s). Reassign or terminate staff first.'
            );
        END IF;

        -- STEP 5: OVERLAPPING ORDER TIMESTAMP VALIDATION
        SELECT COUNT(*)
        INTO v_future_orders
        FROM Orders
        WHERE BranchID = :OLD.BranchID
          AND OrderDateTime >= :NEW.ClosingDate;

        IF v_future_orders > 0 THEN
            RAISE_APPLICATION_ERROR(-20817, 'Closure Failed: Branch ' || :OLD.BranchID || ' has ' || v_future_orders || ' customer order(s) dated on or after the closing date (' ||
				TO_CHAR(:NEW.ClosingDate, 'YYYY-MM-DD HH24:MI:SS') || ').');
        END IF;

        -- STEP 6: UNFULFILLED / PENDING ORDERS VALIDATION
        SELECT COUNT(*)
        INTO v_pending_orders
        FROM Orders
        WHERE BranchID = :OLD.BranchID AND OrderStatus IN ('UNPAID', 'IN_PROGRESS', 'READY_FOR_PICKUP','OUT_FOR_DELIVERY');

        IF v_pending_orders > 0 THEN
            RAISE_APPLICATION_ERROR(-20818, 'Closure Failed: Branch ' || :OLD.BranchID || ' has ' || v_pending_orders || ' unfulfilled or in-progress order(s).');
        END IF;

        -- STEP 7: AUTOMATED SYSTEM CLEANUP
        -- Purge zero-quantity inventory rows to clean up database references for closed branch
        DELETE FROM Stocks
        WHERE BranchID = :OLD.BranchID AND QuantityOnHand = 0;

    END IF;
END;
/

/*/-- Verification Test Query
UPDATE Branches
SET ClosingDate = GREATEST(SYSDATE, OpeningDate)
WHERE BranchID = 'B002';*/

/*
====================================================================================================
2nd TRIGGER : TRG_ENSURE_MINIMAL_STAFF **But if the branch need to be closed, allow the min staff
====================================================================================================
PURPOSE:
  Monitors UPDATE operations on the Staffs table to ensure operational branches maintain at least
  1 active staff member (ResignedDate IS NULL) for every essential role (Manager, Admin, Cashier,
  Stock Staff).

TUTOR EXPLANATION / TECHNICAL HIGHLIGHTS:
  1. WHY COMPOUND TRIGGER?
     Traditional row-level triggers fail with "ORA-04091: Table is mutating" when querying the same 
     table being updated (Staffs). A COMPOUND TRIGGER solves this by separating row-level tracking 
     from statement-level aggregation.

  2. 2-STAGE EXECUTION PATTERN:
     - Stage 1 (BEFORE EACH ROW): Captures affected BranchIDs into an in-memory set (associative array).
     - Stage 2 (AFTER STATEMENT): Executes ONCE per UPDATE statement to aggregate active staff counts 
       and check for role shortages across all captured branches.

  3. BUSINESS LOGIC & INTERACTIVE OVERRIDE:
     - An active staff member is strictly defined as having 'ResignedDate IS NULL'.
     - Closed branches ('ClosingDate IS NOT NULL') are automatically exempt from staff checks.
     - If a role drops to 0 active staff, execution is BLOCKED via RAISE_APPLICATION_ERROR, 
       instructing the user to either ROLLBACK or run 'PKG_STAFF_POLICY.enable_override' to proceed.
	   
	   
PACKAGE SPECIFICATION: PKG_STAFF_POLICY
================================================----------------====================================
PURPOSE:
  Provides session-level state control for staffing minimum policy enforcement.

TUTOR EXPLANATION / KEY ARCHITECTURAL CONCEPT:
  - Database triggers cannot interactively prompt a user with a "Yes/No" dialog during SQL execution.
  - To solve this, this package stores a session variable (g_allow_override) that acts as a 
    temporary "policy override toggle" for the current user connection.
  - When enabled, it informs the trigger to bypass raising an error, allowing zero-staff updates.
  
  
====================================================================================================
*/
CREATE OR REPLACE PACKAGE PKG_STAFF_POLICY IS
    PROCEDURE enable_override;
    PROCEDURE disable_override;
    FUNCTION is_override_enabled RETURN BOOLEAN;
END PKG_STAFF_POLICY;
/

CREATE OR REPLACE PACKAGE BODY PKG_STAFF_POLICY IS
    g_allow_override BOOLEAN := FALSE;

    PROCEDURE enable_override IS
    BEGIN
        g_allow_override := TRUE;
        DBMS_OUTPUT.PUT_LINE('[POLICY NOTICE] Staffing minimum override ENABLED for current session.');
    END enable_override;

    PROCEDURE disable_override IS
    BEGIN
        g_allow_override := FALSE;
        DBMS_OUTPUT.PUT_LINE('[POLICY NOTICE] Staffing minimum override DISABLED for current session.');
    END disable_override;

    FUNCTION is_override_enabled RETURN BOOLEAN IS
    BEGIN
        RETURN NVL(g_allow_override, FALSE);
    END is_override_enabled;
END PKG_STAFF_POLICY;
/

CREATE OR REPLACE TRIGGER TRG_ENSURE_MINIMAL_STAFF
FOR UPDATE ON Staffs
COMPOUND TRIGGER

    -- GLOBAL DECLARATIONS AND IN-MEMORY BRANCH TRACKER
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

    -- ROW-LEVEL TIMING POINT: CAPTURE AFFECTED BRANCHES ON UPDATE
    BEFORE EACH ROW IS
    BEGIN
        -- Monitor changes to Role, BranchID, or ResignedDate
        IF UPDATING('ROLE') OR UPDATING('BRANCHID') OR UPDATING('RESIGNEDDATE') THEN
            -- Track origin branch if the staff member was active (ResignedDate IS NULL)
            IF :OLD.ResignedDate IS NULL THEN
                add_branch(:OLD.BranchID);
            END IF;
            
            -- Track target branch if the staff member remains active (ResignedDate IS NULL)
            IF :NEW.ResignedDate IS NULL THEN
                add_branch(:NEW.BranchID);
            END IF;
        END IF;
    END BEFORE EACH ROW;

    -- STATEMENT-LEVEL TIMING POINT: AGGREGATE AND EVALUATE ACTIVE STAFF COMPLIANCE
    AFTER STATEMENT IS
        v_branch_id     Staffs.BranchID%TYPE;
        v_manager       NUMBER;
        v_admin         NUMBER;
        v_cashier       NUMBER;
        v_stock_staff   NUMBER;
        v_missing_roles VARCHAR2(500);
        v_warning_msg   VARCHAR2(1000);
    BEGIN
        v_branch_id := v_affected_branches.FIRST;

        WHILE v_branch_id IS NOT NULL LOOP

            IF fn_is_branch_active(v_branch_id) = 1 THEN
                -- Count ACTIVE staff members strictly where ResignedDate IS NULL
				v_manager    := fn_get_active_staff_count(v_branch_id, 'MANAGER');
                v_admin      := fn_get_active_staff_count(v_branch_id, 'ADMIN');
                v_cashier    := fn_get_active_staff_count(v_branch_id, 'CASHIER');
                v_stock_staff:= fn_get_active_staff_count(v_branch_id, 'STOCK_STAFF');

                -- Identify roles with 0 active staff
                v_missing_roles := NULL;
                IF v_manager < 1     THEN v_missing_roles := v_missing_roles || 'MANAGER, '; END IF;
                IF v_admin < 1       THEN v_missing_roles := v_missing_roles || 'ADMIN, '; END IF;
                IF v_cashier < 1     THEN v_missing_roles := v_missing_roles || 'CASHIER, '; END IF;
                IF v_stock_staff < 1 THEN v_missing_roles := v_missing_roles || 'STOCK_STAFF, '; END IF;

                
                -- COMPLIANCE WARNING AND OVERRIDE CONTROL
                IF v_missing_roles IS NOT NULL THEN
                    v_missing_roles := RTRIM(v_missing_roles, ', ');

                    v_warning_msg := 'STAFFING COMPLIANCE WARNING: Operational Branch ' || v_branch_id ||' will have 0 active staff for role: [' || v_missing_roles || '].';

                    -- Output warning text to DBMS output
                    DBMS_OUTPUT.PUT_LINE(RPAD('!', 120, '!'));
                    DBMS_OUTPUT.PUT_LINE(v_warning_msg);
                    DBMS_OUTPUT.PUT_LINE(RPAD('!', 120, '!'));

                    -- Restrict transaction unless session override is explicitly enabled
                    IF NOT PKG_STAFF_POLICY.is_override_enabled THEN
                        RAISE_APPLICATION_ERROR(
                            -20819,
                            v_warning_msg || CHR(10) ||
                            '> TO PROCEED WITH 0 ACTIVE STAFF -> Run "EXEC PKG_STAFF_POLICY.enable_override;" and retry.' || CHR(10) ||
                            '> TO CANCEL                      -> Run "ROLLBACK;" to preserve active staff allocations.'
                        );
                    ELSE
                        DBMS_OUTPUT.PUT_LINE('[OVERRIDE ACTIVE] Active staff deficit approved for current session.');
                    END IF;
                END IF;
            END IF;

            v_branch_id := v_affected_branches.NEXT(v_branch_id);
        END LOOP;
    END AFTER STATEMENT;

END TRG_ENSURE_MINIMAL_STAFF;
/
-- Statement 1
-- Step 1: Enable override for current SQL session
--EXEC PKG_STAFF_POLICY.enable_override;

-- Step 2: Execute staff update or resignation statement (S0002/3 is Manager for B001)
--UPDATE Staffs 
--SET ResignedDate = NULL 
--WHERE StaffID = 'S0002';

--COMMIT;

-- Step 3: Reset session flag back to default protection
--EXEC PKG_STAFF_POLICY.disable_override;

-- Statement 2: Fails trigger validation (Raises -20819 error)
--UPDATE Staffs SET ResignedDate = SYSDATE WHERE StaffID = 'ST101';