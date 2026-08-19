-- ==========================================================
-- Procedure 1: Show recommended stock transfers
-- ==========================================================
CREATE OR REPLACE PROCEDURE pr_stock_transfer_recommend (
    p_branch_id IN Branches.BranchID%TYPE
)
IS
    v_branch_count NUMBER;
    v_has_result   BOOLEAN := FALSE;
BEGIN
    -- Validate branch ID
    IF p_branch_id IS NULL THEN
        RAISE_APPLICATION_ERROR(-20001, 'Branch ID is required.');
    END IF;

    SELECT COUNT(*)
    INTO v_branch_count
    FROM Branches
    WHERE BranchID = p_branch_id
      AND ClosingDate IS NULL;

    IF v_branch_count = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Branch does not exist or the branch is closed.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE('Stock Transfer Recommendations for Branch: ' || p_branch_id);
    DBMS_OUTPUT.PUT_LINE(
        RPAD('Item ID', 12) ||
        RPAD('Item Name', 35) ||
        RPAD('Source Branch', 18) ||
        RPAD('Destination Qty', 18) ||
        RPAD('Source Qty', 14) ||
        'Suggested Transfer'
    );
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 115, '-'));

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

                LEAST(
                    D.ReorderQuantity,
                    S.QuantityOnHand - S.ReorderLevel
                ) AS SuggestedTransferQuantity,

                ROW_NUMBER() OVER (
                    PARTITION BY D.BranchID, D.ItemID
                    ORDER BY
                        (S.QuantityOnHand - S.ReorderLevel) DESC,
                        S.BranchID
                ) AS SourceRank

            FROM VW_STOCK_BASE D
            JOIN VW_STOCK_BASE S
                ON D.ItemID = S.ItemID
               AND D.BranchID <> S.BranchID
            JOIN Branches SourceBranch
                ON S.BranchID = SourceBranch.BranchID
            WHERE D.BranchID = p_branch_id
              AND D.QuantityOnHand <= D.ReorderLevel
              AND S.QuantityOnHand > S.ReorderLevel * 2
              AND SourceBranch.ClosingDate IS NULL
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
        WHERE SourceRank = 1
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

    IF NOT v_has_result THEN
        DBMS_OUTPUT.PUT_LINE(
            'No stock transfer recommendation is available for this branch.'
        );
    END IF;
END;
/

EXEC pr_stock_transfer_recommend('B002');
-- ==========================================================
-- Procedure 2: Transfer stock between branches
-- Only MANAGER, ADMIN, and STOCK_STAFF are allowed.
-- ==========================================================
CREATE OR REPLACE PROCEDURE pr_stock_transfer (
    p_item_id               IN VARCHAR2,
    p_source_branch_id      IN VARCHAR2,
    p_destination_branch_id IN VARCHAR2,
    p_quantity              IN NUMBER,
    p_staff_id              IN VARCHAR2
)
IS
    v_staff_role              Staffs.Role%TYPE;
    v_staff_branch_id         Staffs.BranchID%TYPE;
    v_resigned_date           Staffs.ResignedDate%TYPE;

    v_source_quantity         Stocks.QuantityOnHand%TYPE;
    v_source_reorder_level    Stocks.ReorderLevel%TYPE;
    v_source_reorder_quantity Stocks.ReorderQuantity%TYPE;

    v_item_count              NUMBER;
    v_source_branch_count     NUMBER;
    v_destination_branch_count NUMBER;
BEGIN
    SAVEPOINT transfer_stock;

    -- 1. Validate required input
    IF p_item_id IS NULL
       OR p_source_branch_id IS NULL
       OR p_destination_branch_id IS NULL
       OR p_staff_id IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Item ID, source branch ID, destination branch ID, and staff ID are required.'
        );
    END IF;

    IF p_quantity IS NULL OR p_quantity <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Transfer quantity must be greater than zero.'
        );
    END IF;

    IF p_source_branch_id = p_destination_branch_id THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'Source branch and destination branch cannot be the same.'
        );
    END IF;

    -- 2. Validate staff and lock the staff record
    BEGIN
        SELECT Role, BranchID, ResignedDate
        INTO v_staff_role, v_staff_branch_id, v_resigned_date
        FROM Staffs
        WHERE StaffID = p_staff_id
        FOR UPDATE;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(-20004, 'Staff ID does not exist.');
    END;

    -- 3. Only active staff can transfer stock
    IF v_resigned_date IS NOT NULL THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'Resigned staff are not allowed to transfer stock.'
        );
    END IF;

    -- 4. Role-based access control
    IF v_staff_role NOT IN ('MANAGER', 'ADMIN', 'STOCK_STAFF') THEN
        RAISE_APPLICATION_ERROR(
            -20006,
            'Only MANAGER, ADMIN, or STOCK_STAFF can transfer stock.'
        );
    END IF;

    -- Staff must work at the source branch
    IF v_staff_branch_id <> p_source_branch_id THEN
        RAISE_APPLICATION_ERROR(
            -20007,
            'The staff member must belong to the source branch.'
        );
    END IF;

    -- 5. Validate item
    SELECT COUNT(*)
    INTO v_item_count
    FROM Items
    WHERE ItemID = p_item_id;

    IF v_item_count = 0 THEN
        RAISE_APPLICATION_ERROR(-20008, 'Item ID does not exist.');
    END IF;

    -- 6. Validate source branch
    SELECT COUNT(*)
    INTO v_source_branch_count
    FROM Branches
    WHERE BranchID = p_source_branch_id
      AND ClosingDate IS NULL;

    IF v_source_branch_count = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20009,
            'Source branch does not exist or is already closed.'
        );
    END IF;

    -- 7. Validate destination branch
    SELECT COUNT(*)
    INTO v_destination_branch_count
    FROM Branches
    WHERE BranchID = p_destination_branch_id
      AND ClosingDate IS NULL;

    IF v_destination_branch_count = 0 THEN
        RAISE_APPLICATION_ERROR(
            -20010,
            'Destination branch does not exist or is already closed.'
        );
    END IF;

    -- 8. Lock and validate source stock
    BEGIN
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
                -20011,
                'The source branch does not have a stock record for this item.'
            );
    END;

    IF v_source_quantity < p_quantity THEN
        RAISE_APPLICATION_ERROR(
            -20012,
            'Insufficient stock quantity at the source branch.'
        );
    END IF;

	IF v_source_quantity - p_quantity < v_source_reorder_level THEN
		RAISE_APPLICATION_ERROR(
			-20013,
			'Transfer would reduce source branch stock below its reorder level.'
		);
	END IF;

    -- 9. Deduct stock from source branch
    UPDATE Stocks
    SET QuantityOnHand = QuantityOnHand - p_quantity
    WHERE BranchID = p_source_branch_id
      AND ItemID = p_item_id;

    -- 10. Add stock to destination branch
    UPDATE Stocks
    SET QuantityOnHand = QuantityOnHand + p_quantity
    WHERE BranchID = p_destination_branch_id
      AND ItemID = p_item_id;

    -- Create destination stock record when it does not yet exist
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

    -- No COMMIT here: let the caller decide whether to COMMIT or ROLLBACK.

EXCEPTION
    WHEN OTHERS THEN
        ROLLBACK TO transfer_stock;
        RAISE;
END;
/

EXEC pr_stock_transfer('I0031', 'B006', 'B002', 20, 'S0041');