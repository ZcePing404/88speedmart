/*====================================================================================================
PROCEDURE DOCUMENTATION: PR_STOCK_TRANSFER_RECOMMEND
====================================================================================================
1. OPERATIONAL CONTEXT & PURPOSE
   Operates as an internal decision-support advisor executed prior to initiating external vendor 
   procurement. It identifies understocked items at a target branch and pairs them with operational 
   branches holding surplus stock. By identifying existing internal inventory that can be relocated 
   directly, it eliminates unnecessary purchasing costs and avoids generating redundant Purchase Orders.

2. LOGIC & WORKFLOW
   * Eligibility Validation: Validates target branch eligibility using fn_is_branch_active.
   * Stock Matching: Performs a self-join on VW_STOCK_BASE to match target items flagged as 
     'LOW_STOCK' against active candidate branches holding 'OVERSTOCK'.
   * Safe Buffer Calculation: Calculates transfer amounts using LEAST(Destination Reorder Quantity, 
     Source Excess Buffer) to ensure the releasing location retains adequate safety stock.
   * Optimal Source Ranking: Ranks candidate source branches via ROW_NUMBER() by available surplus, 
     outputting a single optimal internal transfer option per shortage item.
====================================================================================================*/
CREATE OR REPLACE PROCEDURE PR_STOCK_TRANSFER_RECOMMEND (
    p_destination_branch_id IN Branches.BranchID%TYPE
)
IS
    v_has_result    BOOLEAN := FALSE;
BEGIN
    ------------------------------------------------------------------------------------------------
    -- STEP 1: INPUT VALIDATION AND OPERATIONAL STATUS CHECK
    -- Validates that the requested destination branch exists and is currently active.
    ------------------------------------------------------------------------------------------------
    IF p_destination_branch_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20801, 'Destination Branch ID is required.');
    END IF;

    -- Applied fn_is_branch_active (Fixed parameter variable to p_destination_branch_id)
    IF fn_is_branch_active(p_destination_branch_id) = 0 THEN
        RAISE_APPLICATION_ERROR(-20802, 'Destination branch does not exist or is closed.');
    END IF;

    ------------------------------------------------------------------------------------------------
    -- STEP 2: DISPLAY REPORT HEADER
    ------------------------------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE('Stock Transfer Recommendations for Branch: ' || p_destination_branch_id);
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Item ID', 12) ||
        RPAD('Item Name', 35) ||
        RPAD('Source Branch', 18) ||
        RPAD('Destination Qty', 18) ||
        RPAD('Source Qty', 14) ||
        'Suggested Transfer'
    );
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 115, '-'));

    ------------------------------------------------------------------------------------------------
    -- STEP 3: MATCH DEFICIT ITEMS WITH OPTIMAL OVERSTOCKED SOURCE BRANCHES
    ------------------------------------------------------------------------------------------------
    FOR rec IN (
        WITH TransferOptions AS (
            SELECT
                D.ItemID,
                D.ItemName,
                D.BranchID AS DestinationBranchID,
                D.QuantityOnHand AS DestinationQuantityOnHand,
                D.ReorderLevel AS DestinationReorderLevel,
                D.ReorderQuantity,

                S.BranchID AS SourceBranchID,
                S.BranchName AS SourceBranchName,
                S.QuantityOnHand AS SourceQuantityOnHand,
                S.ReorderLevel AS SourceReorderLevel,

                -- Calculate safe transfer quantity without draining source below its reorder level
                LEAST(
                    D.ReorderQuantity,
                    S.QuantityOnHand - S.ReorderLevel
                ) AS SuggestedTransferQuantity,

                -- Rank candidate source branches by highest surplus stock buffer
                ROW_NUMBER() OVER (
                    PARTITION BY D.BranchID, D.ItemID
                    ORDER BY
                        (S.QuantityOnHand - S.ReorderLevel) DESC,
                        S.BranchID
                ) AS SourceRank

            FROM VW_STOCK_BASE D
            -- Join base view against itself to align destination items with other branches
            JOIN VW_STOCK_BASE S
                ON D.ItemID = S.ItemID
               AND D.BranchID <> S.BranchID
            WHERE D.BranchID = p_destination_branch_id
              -- Applied p_destination_branch_id for destination shortage logic
              AND FN_GET_STOCK_STATUS(D.QuantityOnHand, D.ReorderLevel) = 'LOW_STOCK'
              -- Applied p_destination_branch_id for source overstock logic
              AND FN_GET_STOCK_STATUS(S.QuantityOnHand, S.ReorderLevel) = 'OVERSTOCK'
              -- Applied fn_is_branch_active for source branch operational status must be ACTIVE
              AND fn_is_branch_active(S.BranchID) = 1
        )
        SELECT
            ItemID,
            ItemName,
            SourceBranchID,
            SourceBranchName,
            DestinationQuantityOnHand,
            SourceQuantityOnHand,
            SuggestedTransferQuantity
        FROM TransferOptions
        WHERE SourceRank = 1  -- Filter only the top-ranked source branch per item
        ORDER BY ItemName
    )
    LOOP
        v_has_result := TRUE;

        DBMS_OUTPUT.PUT_LINE(
            RPAD(rec.ItemID, 12) ||
            RPAD(SUBSTR(rec.ItemName, 1, 35), 35) ||
            RPAD(rec.SourceBranchID, 18) ||
            RPAD(TO_CHAR(rec.DestinationQuantityOnHand), 18) ||
            RPAD(TO_CHAR(rec.SourceQuantityOnHand), 14) ||
            TO_CHAR(rec.SuggestedTransferQuantity)
        );
    END LOOP;

    ------------------------------------------------------------------------------------------------
    -- STEP 4: EXCEPTION / EMPTY RESULT HANDLING
    ------------------------------------------------------------------------------------------------
    IF NOT v_has_result THEN
        DBMS_OUTPUT.PUT_LINE(
            'No stock transfer recommendation is available for this branch.'
        );
    END IF;
END PR_STOCK_TRANSFER_RECOMMEND;
/

/*====================================================================================================
PROCEDURE DOCUMENTATION: PR_STOCK_TRANSFER
====================================================================================================
1. OPERATIONAL CONTEXT & PURPOSE
   Executes instant, real-time inventory adjustments directly between two active branch ledgers. 
   Because internal store-to-store transfers occur immediately without intermediary logistics delays, 
   this procedure bypasses formal Purchase Order creation, vendor billing, and Delivery Order 
   paperwork—instantly synchronizing physical stock counts across locations.

2. LOGIC & WORKFLOW
   Executed under an isolated transaction SAVEPOINT (transfer_stock), enforcing multi-layered safeguards:
   * Role-Based Security & Governance: Locks the staff record (FOR UPDATE) to verify the initiator 
     is active, assigned to the releasing source branch, and holds an authorized role 
     (MANAGER, ADMIN, or STOCK_STAFF).
   * Entity & Operational Checks: Confirms product existence in the catalog and verifies that 
     both source and destination branches are operational via fn_is_branch_active.
   * Concurrency Locks & Buffer Protection: Locks source inventory (FOR UPDATE) and enforces physical 
     stock availability. Crucially verifies that deducting the requested quantity will not breach 
     the source branch's safety reorder threshold.
   * Direct Ledger Synchronization: Simultaneously updates inventory balances by deducting stock 
     from the source and adding to the destination. If the item is newly introduced to the destination 
     store, dynamic UPSERT logic automatically initializes a new record in Stocks with inherited 
     reorder threshold parameters.
====================================================================================================*/
CREATE OR REPLACE PROCEDURE PR_STOCK_TRANSFER (
    p_item_id               IN VARCHAR2,
    p_source_branch_id      IN VARCHAR2,
    p_destination_branch_id IN VARCHAR2,
    p_quantity              IN NUMBER,
    p_staff_id              IN VARCHAR2
)
IS
    v_staff_role             Staffs.Role%TYPE;
    v_staff_branch_id         Staffs.BranchID%TYPE;
    v_resigned_date           Staffs.ResignedDate%TYPE;
    v_source_quantity         Stocks.QuantityOnHand%TYPE;
    v_source_reorder_level    Stocks.ReorderLevel%TYPE;
    v_source_reorder_quantity Stocks.ReorderQuantity%TYPE;

    v_item_count              NUMBER;
BEGIN
    -- Define transaction savepoint for safe rollback in case of runtime failure
    SAVEPOINT transfer_stock;

    ------------------------------------------------------------------------------------------------
    -- STEP 1: VALIDATE REQUIRED INPUT PARAMETERS AND BASIC LOGIC
    ------------------------------------------------------------------------------------------------
    IF p_item_id IS NULL
       OR p_source_branch_id IS NULL
       OR p_destination_branch_id IS NULL
       OR p_staff_id IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20801,
            'Item ID, source branch ID, destination branch ID, and staff ID are required.'
        );
    END IF;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20802,
            'Transfer quantity must be greater than zero.'
        );
    END IF;

    IF p_source_branch_id = p_destination_branch_id THEN
        RAISE_APPLICATION_ERROR(
            -20803,
            'Source branch and destination branch cannot be the same.'
        );
    END IF;

    ------------------------------------------------------------------------------------------------
    -- STEP 2: STAFF AUTHENTICATION, AUTHORIZATION AND CONCURRENCY LOCK
    ------------------------------------------------------------------------------------------------
    BEGIN
        -- Lock staff record to verify employment status and branch assignment
        SELECT Role, BranchID, ResignedDate
        INTO v_staff_role, v_staff_branch_id, v_resigned_date
        FROM Staffs
        WHERE StaffID = p_staff_id
        FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20804, 'Staff ID does not exist.');
    END;

    -- Ensure staff member is currently active
    IF v_resigned_date IS NOT NULL THEN
        RAISE_APPLICATION_ERROR(
            -20805,
            'Resigned staff are not allowed to transfer stock.'
        );
    END IF;

    -- Enforce role-based access permissions
    IF v_staff_role NOT IN ('MANAGER', 'ADMIN', 'STOCK_STAFF') THEN
        RAISE_APPLICATION_ERROR(
            -20806,
            'Only MANAGER, ADMIN, or STOCK_STAFF can transfer stock.'
        );
    END IF;

    -- Confirm staff operates from the source branch releasing inventory
    IF v_staff_branch_id <> p_source_branch_id THEN
        RAISE_APPLICATION_ERROR(
            -20807,
            'The staff member must belong to the source branch.'
        );
    END IF;

    ------------------------------------------------------------------------------------------------
    -- STEP 3: MASTER ENTITY VALIDATIONS (ITEM AND BRANCHES)
    ------------------------------------------------------------------------------------------------
    -- Validate item catalog existence
    SELECT COUNT(*)
    INTO v_item_count
    FROM Items
    WHERE ItemID = p_item_id;

    IF v_item_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20808, 'Item ID does not exist.');
    END IF;

    -- Validate source branch existence and operational status
	IF fn_is_branch_active(p_source_branch_id) = 0 THEN
		RAISE_APPLICATION_ERROR(-20809, 'Source branch does not exist or is already closed.');
	END IF;

    -- Validate destination branch existence and operational status
	IF fn_is_branch_active(p_destination_branch_id) = 0 THEN
		RAISE_APPLICATION_ERROR(-20810, 'Destination branch does not exist or is already closed.');
	END IF;

    ------------------------------------------------------------------------------------------------
    -- STEP 4: SOURCE STOCK AVAILABILITY AND SAFETY LEVEL VERIFICATION
    ------------------------------------------------------------------------------------------------
    BEGIN
        -- Lock source stock row to ensure concurrent transactional safety
        SELECT QuantityOnHand, ReorderLevel, ReorderQuantity
        INTO v_source_quantity,
             v_source_reorder_level,
             v_source_reorder_quantity
        FROM Stocks
        WHERE BranchID = p_source_branch_id
          AND ItemID = p_item_id
        FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20811,
                'The source branch does not have a stock record for this item.'
            );
    END;

    -- Check physical availability
    IF v_source_quantity < p_quantity THEN
        RAISE_APPLICATION_ERROR(
            -20812,
            'Insufficient stock quantity at the source branch.'
        );
    END IF;

    -- Enforce safety threshold: transfer must not breach source reorder level
    IF v_source_quantity - p_quantity < v_source_reorder_level THEN
        RAISE_APPLICATION_ERROR(
            -20813,
            'Transfer would reduce source branch stock below its reorder level.'
        );
    END IF;

    ------------------------------------------------------------------------------------------------
    -- STEP 5: EXECUTE INVENTORY TRANSFER (DEDUCT AND ADD/INSERT)
    ------------------------------------------------------------------------------------------------
    -- Deduct stock from source branch
    UPDATE Stocks
    SET QuantityOnHand = QuantityOnHand - p_quantity
    WHERE BranchID = p_source_branch_id
      AND ItemID = p_item_id;

    -- Increment stock at destination branch
    UPDATE Stocks
    SET QuantityOnHand = QuantityOnHand + p_quantity
    WHERE BranchID = p_destination_branch_id
      AND ItemID = p_item_id;

    -- Dynamic Stock Creation: Automatically insert stock record if item is new to destination branch
    IF SQL%ROWCOUNT = 0 THEN
        INSERT INTO Stocks (
            BranchID,
            ItemID,
            QuantityOnHand,
            ReorderLevel,
            ReorderQuantity
        )
        VALUES (
            p_destination_branch_id,
            p_item_id,
            p_quantity,
            v_source_reorder_level,
            v_source_reorder_quantity
        );
    END IF;

    -- Transaction commitment is left to the caller application context.

EXCEPTION
    WHEN OTHERS THEN
        -- Rollback all changes to savepoint upon encountering any error
        ROLLBACK TO transfer_stock;
        RAISE;
END;
/