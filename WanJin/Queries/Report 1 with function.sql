/*==================================================================================================
PROCEDURE DOCUMENTATION: RPT_BRANCH_INVENTORY
====================================================================================================
1. OVERVIEW AND PURPOSE
   This PL/SQL procedure serves as a Decision Support System (DSS) for multi-branch inventory management. 
   It automates stock evaluation, calculates financial risk exposures, ranks purchasing priorities, 
   and generates management recommendations across branch, category, and product levels.

2. BUSINESS INSIGHTS AND OBSERVATIONS
   * Branch Health Status: Evaluates branch operational health based on stock depletion rates, assigning 
     statuses (CRITICAL, ATTENTION, HEALTHY) to trigger appropriate management responses.
   * Revenue Risk Exposure: Quantifies potential lost sales opportunity caused by stock deficits.
   * Capital Requirement: Identifies total liquidity required to reorder depleted inventory to safe levels.
   * Category Bottlenecks: Pinpoints specific product categories suffering systemic stockouts within each branch.
   * Priority Procurement: Isolates top 5 critical stock items per branch ranked by financial impact.

3. DATABASE OBJECTS INVOLVED
   * Views: 
     - VW_STOCK_BASE (Encapsulates data from Branch, Inventory, Product, and Category tables).
   * Functions: 
     - FN_FORMAT_RM() (Custom scalar function formatting numeric values into Ringgit currency strings).

4. LOGICAL METRICS AND FORMULAS
   * Dynamic Cost Selection : Unit Cost = NVL(AveragePurchaseUnitCost, PurchaseUnitPrice)
   * Potential Profit       : SUM(QuantityOnHand * (SellingUnitPrice - Unit Cost))
   * Stock Deficit          : ReorderLevel - QuantityOnHand  [where QuantityOnHand < ReorderLevel]
   * Reorder Cost           : Deficit * Unit Cost
   * Potential Lost Revenue: Deficit * SellingUnitPrice
   * Low-Stock Rate (%)     : (LowStockCount / TotalItems) * 100

   * Decision Logic Thresholds:
     - Low-Stock Rate >= 30% : Status = 'CRITICAL'  | Management Action = Immediate Replenishment
     - Low-Stock Rate >= 10% : Status = 'ATTENTION' | Management Action = Prioritized Review
     - Low-Stock Rate < 10%  : Status = 'HEALTHY'   | Management Action = Normal Monitoring 
*/
CREATE OR REPLACE PROCEDURE RPT_BRANCH_INVENTORY (
    p_branch_id IN VARCHAR2 DEFAULT NULL
)
IS
    -- Main Branch Cursor: Fetches a single branch if p_branch_id is passed, or all branches if NULL
    CURSOR branch_cur IS
        SELECT DISTINCT BranchID, BranchName
        FROM VW_STOCK_BASE
        WHERE p_branch_id IS NULL OR BranchID = p_branch_id
        ORDER BY BranchID;

    -- Summary KPI Cursor per branch
    CURSOR summary_cur(p_branch VARCHAR2) IS
        SELECT
            COUNT(ItemID) AS TotalItems,
            NVL(SUM(QuantityOnHand), 0) AS TotalQuantity,
           
            ROUND(NVL(SUM(QuantityOnHand * FN_GET_EFFECTIVE_ITEM_COST(AveragePurchaseUnitCost, PurchaseUnitPrice)), 0), 2) AS TotalCost,
            ROUND(NVL(SUM(QuantityOnHand * SellingUnitPrice), 0), 2) AS TotalRetail,
            ROUND(NVL(SUM(QuantityOnHand * (SellingUnitPrice - FN_GET_EFFECTIVE_ITEM_COST(AveragePurchaseUnitCost, PurchaseUnitPrice))), 0), 2) AS PotentialProfit,
            
            SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN 1 ELSE 0 END) AS LowStockCount,
            NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN ReorderLevel - QuantityOnHand ELSE 0 END), 0) AS TotalDeficit,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN (ReorderLevel - QuantityOnHand) * PurchaseUnitPrice ELSE 0 END), 0), 2) AS ReorderCost,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN (ReorderLevel - QuantityOnHand) * SellingUnitPrice ELSE 0 END), 0), 2) AS LostSalesOpportunity
        FROM VW_STOCK_BASE
        WHERE BranchID = p_branch;

    -- Category Breakdown Cursor for Low-Stock Items
    CURSOR category_cur(p_branch VARCHAR2) IS
        SELECT
            CategoryName,
            COUNT(ItemID) AS LowStockItems,
            SUM(ReorderLevel - QuantityOnHand) AS UnitsToReorder,
            ROUND(SUM((ReorderLevel - QuantityOnHand) * PurchaseUnitPrice), 2) AS ReorderCost,
            ROUND(SUM((ReorderLevel - QuantityOnHand) * SellingUnitPrice), 2) AS LostSalesOpportunity
        FROM VW_STOCK_BASE
        WHERE BranchID = p_branch
          AND FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK'
        GROUP BY CategoryName
        ORDER BY ReorderCost DESC;

    -- Top 5 Priority Items Cursor
    CURSOR priority_cur(p_branch VARCHAR2) IS
        SELECT * FROM (
            SELECT
                ItemID,
                ItemName,
                CategoryName,
                QuantityOnHand,
                ReorderLevel,
                (ReorderLevel - QuantityOnHand) AS StockDeficit,
                ROUND((ReorderLevel - QuantityOnHand) * FN_GET_EFFECTIVE_ITEM_COST(AveragePurchaseUnitCost, PurchaseUnitPrice), 2) AS ReorderCost,
                ROUND((ReorderLevel - QuantityOnHand) * SellingUnitPrice, 2) AS LostSalesOpportunity
            FROM VW_STOCK_BASE
            WHERE BranchID = p_branch
              AND FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK'
            ORDER BY ReorderCost DESC, StockDeficit DESC
        )
        WHERE ROWNUM <= 5;

    -- Record variables
    summary_rec  summary_cur%ROWTYPE;
    category_rec category_cur%ROWTYPE;
    priority_rec priority_cur%ROWTYPE;

    -- Calculated variables per branch
    v_low_stock_percentage NUMBER(8,2);
    v_branch_status        VARCHAR2(20);

    -- Portfolio grand totals
    v_grand_cost        NUMBER(15,2) := 0;
    v_grand_retail      NUMBER(15,2) := 0;
    v_grand_profit      NUMBER(15,2) := 0;
    v_grand_reorder     NUMBER(15,2) := 0;
    v_grand_lost_sales  NUMBER(15,2) := 0;
    v_total_low_stock   NUMBER := 0;
    v_total_items       NUMBER := 0;
    v_branch_count      NUMBER := 0;

    -- Counters
    v_priority_count NUMBER := 0;
    v_category_count NUMBER := 0;

BEGIN
    ------------------------------------------------------------------------------------------------
    -- STEP 1: PARAMETER VALIDATION (Applied fn_is_branch_active)
    ------------------------------------------------------------------------------------------------
    IF p_branch_id IS NOT NULL THEN
        IF fn_is_branch_active(p_branch_id) = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20801,
                'Invalid Branch ID "' || p_branch_id || '". Branch does not exist or is closed.'
            );
        END IF;
    END IF;

    ------------------------------------------------------------------------------------------------
    -- STEP 2: REPORT HEADER
    ------------------------------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
    DBMS_OUTPUT.PUT_LINE('REPORT 1: BRANCH INVENTORY DECISION SUPPORT REPORT');
    DBMS_OUTPUT.PUT_LINE('Generated at: ' || TO_CHAR(SYSDATE, 'YYYY-MM-DD HH24:MI:SS'));
    IF p_branch_id IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Scope       : Single Branch Filter (' || p_branch_id || ')');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Scope       : Full Corporate Portfolio (All Branches)');
    END IF;
    DBMS_OUTPUT.PUT_LINE('Purpose     : Identify branches, categories, and products requiring inventory action.');
    DBMS_OUTPUT.PUT_LINE(CHR(10));

    ------------------------------------------------------------------------------------------------
    -- STEP 3: BRANCH ITERATION AND SUMMARY EVALUATION
    ------------------------------------------------------------------------------------------------
    FOR branch_rec IN branch_cur LOOP
        v_branch_count := v_branch_count + 1;

        -- Branch Header
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
        DBMS_OUTPUT.PUT_LINE('BRANCH: ' || branch_rec.BranchID || ' - ' || branch_rec.BranchName);
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));

        -- Fetch KPI Summary
        OPEN summary_cur(branch_rec.BranchID);
        FETCH summary_cur INTO summary_rec;
        CLOSE summary_cur;

        -- Calculate Low Stock Percentage
        IF summary_rec.TotalItems > 0 THEN
            v_low_stock_percentage := ROUND((summary_rec.LowStockCount / summary_rec.TotalItems) * 100, 2);
        ELSE
            v_low_stock_percentage := 0;
        END IF;

        -- Determine Branch Inventory Health
        IF v_low_stock_percentage >= 30 THEN
            v_branch_status := 'CRITICAL';
        ELSIF v_low_stock_percentage >= 10 THEN
            v_branch_status := 'ATTENTION';
        ELSE
            v_branch_status := 'HEALTHY';
        END IF;

        -- Print Branch KPIs
        DBMS_OUTPUT.PUT_LINE('*** [1] BRANCH INVENTORY KPIs ***');
        DBMS_OUTPUT.PUT_LINE('INVENTORY STATUS            : ' || v_branch_status);
        DBMS_OUTPUT.PUT_LINE('Total Inventory Items       : ' || summary_rec.TotalItems);
        DBMS_OUTPUT.PUT_LINE('Total Quantity on Hand      : ' || summary_rec.TotalQuantity);
        DBMS_OUTPUT.PUT_LINE('Low Stock Items             : ' || summary_rec.LowStockCount);
        DBMS_OUTPUT.PUT_LINE('Low Stock Percentage        : ' || TO_CHAR(v_low_stock_percentage, '990.00') || '%');
        DBMS_OUTPUT.PUT_LINE('Inventory Cost              : ' || FN_FORMAT_RM(summary_rec.TotalCost));
        DBMS_OUTPUT.PUT_LINE('Inventory Retail Value      : ' || FN_FORMAT_RM(summary_rec.TotalRetail));
        DBMS_OUTPUT.PUT_LINE('Potential Profit            : ' || FN_FORMAT_RM(summary_rec.PotentialProfit));
        DBMS_OUTPUT.PUT_LINE('Units Required for Reorder  : ' || summary_rec.TotalDeficit);
        DBMS_OUTPUT.PUT_LINE('Reorder Cost Required       : ' || FN_FORMAT_RM(summary_rec.ReorderCost));
        DBMS_OUTPUT.PUT_LINE('Potential Lost Revenue      : ' || FN_FORMAT_RM(summary_rec.LostSalesOpportunity));
        
        -- Print Management Recommendation
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** [2] MANAGEMENT RECOMMENDATION ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        IF v_branch_status = 'CRITICAL' THEN
            DBMS_OUTPUT.PUT_LINE('ACTION: Immediate stock replenishment required.');
            DBMS_OUTPUT.PUT_LINE('REASON: Over 30% of inventory items are below reorder thresholds.');
        ELSIF v_branch_status = 'ATTENTION' THEN
            DBMS_OUTPUT.PUT_LINE('ACTION: Review and prioritize replenishment orders.');
            DBMS_OUTPUT.PUT_LINE('REASON: The branch has a noticeable low-stock ratio.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('ACTION: Continue routine stock monitoring.');
            DBMS_OUTPUT.PUT_LINE('REASON: Low-stock level is healthy (below 10%).');
        END IF;

        --------------------------------------------------------------------------------------------
        -- STEP 4: CATEGORY DEFICIT BREAKDOWN
        --------------------------------------------------------------------------------------------
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** [3] LOW-STOCK CATEGORY ANALYSIS ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        DBMS_OUTPUT.PUT_LINE(
            RPAD('Category', 30) || ' | ' ||
            RPAD('Low Items Count', 15) || ' | ' ||
            RPAD('Units Reorder', 20) || ' | ' ||
            LPAD('Reorder Cost', 35) || ' | ' ||
            LPAD('Potential Lost Revenue', 45)
        );
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));

        v_category_count := 0;
        FOR category_rec IN category_cur(branch_rec.BranchID) LOOP
            v_category_count := v_category_count + 1;
            DBMS_OUTPUT.PUT_LINE(
                RPAD(SUBSTR(category_rec.CategoryName, 1, 28), 30) || ' | ' ||
                RPAD(category_rec.LowStockItems, 15) || ' | ' ||
                RPAD(category_rec.UnitsToReorder, 20) || ' | ' ||
                LPAD(TO_CHAR(category_rec.ReorderCost, '999,999,990.00'), 35) || ' | ' ||
                LPAD(TO_CHAR(category_rec.LostSalesOpportunity, '999,999,990.00'), 45)
            );
        END LOOP;

        IF v_category_count = 0 THEN
            DBMS_OUTPUT.PUT_LINE('No categories currently require stock replenishment.');
        END IF;
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));

        --------------------------------------------------------------------------------------------
        -- STEP 5: TOP 5 PRIORITY REORDER PRODUCTS
        --------------------------------------------------------------------------------------------
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** [4] TOP 5 PRIORITY PRODUCTS FOR REORDER ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        DBMS_OUTPUT.PUT_LINE(
            RPAD('No.', 5) || ' | ' ||
            RPAD('Item', 35) || ' | ' ||
            RPAD('Category', 35) || ' | ' ||
            RPAD('QOH', 8) || ' | ' ||
            RPAD('Reorder Lv', 10) || ' | ' ||
            RPAD('Deficit', 8) || ' | ' ||
            LPAD('Reorder Cost', 14) || ' | ' ||
            LPAD('Potential Lost Revenue', 22)
        );
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));

        v_priority_count := 0;
        FOR priority_rec IN priority_cur(branch_rec.BranchID) LOOP
            v_priority_count := v_priority_count + 1;
            DBMS_OUTPUT.PUT_LINE(
                RPAD(v_priority_count, 5) || ' | ' ||
                RPAD(SUBSTR(priority_rec.ItemName, 1, 26), 35) || ' | ' ||
                RPAD(SUBSTR(priority_rec.CategoryName, 1, 33), 35) || ' | ' ||
                RPAD(priority_rec.QuantityOnHand, 8) || ' | ' ||
                RPAD(priority_rec.ReorderLevel, 10) || ' | ' ||
                RPAD(priority_rec.StockDeficit, 8) || ' | ' ||
                LPAD(TO_CHAR(priority_rec.ReorderCost, '999,999,990.00'), 14) || ' | ' ||
                LPAD(TO_CHAR(priority_rec.LostSalesOpportunity, '999,999,990.00'), 22)
            );
        END LOOP;	

        IF v_priority_count = 0 THEN
            DBMS_OUTPUT.PUT_LINE('No low-stock products require immediate attention.');
        END IF;
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));

        -- Accumulate overall totals
        v_grand_cost        := v_grand_cost + NVL(summary_rec.TotalCost, 0);
        v_grand_retail      := v_grand_retail + NVL(summary_rec.TotalRetail, 0);
        v_grand_profit      := v_grand_profit + NVL(summary_rec.PotentialProfit, 0);
        v_grand_reorder     := v_grand_reorder + NVL(summary_rec.ReorderCost, 0);
        v_grand_lost_sales  := v_grand_lost_sales + NVL(summary_rec.LostSalesOpportunity, 0);
        v_total_low_stock   := v_total_low_stock + NVL(summary_rec.LowStockCount, 0);
        v_total_items       := v_total_items + NVL(summary_rec.TotalItems, 0);

        DBMS_OUTPUT.PUT_LINE(CHR(10));
    END LOOP;

    ------------------------------------------------------------------------------------------------
    -- STEP 6: CORPORATE MANAGEMENT SUMMARY
    ------------------------------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
    DBMS_OUTPUT.PUT_LINE('OVERALL MANAGEMENT SUMMARY');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
    DBMS_OUTPUT.PUT_LINE('Branches Analysed           : ' || v_branch_count);
    DBMS_OUTPUT.PUT_LINE('Total Inventory Items       : ' || v_total_items);
    DBMS_OUTPUT.PUT_LINE('Total Low-Stock Items       : ' || v_total_low_stock);
    IF v_total_items > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Overall Low-Stock Rate      : ' || TO_CHAR(ROUND((v_total_low_stock / v_total_items) * 100, 2), '990.00') || '%');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Overall Low-Stock Rate      : 0.00%');
    END IF;
    DBMS_OUTPUT.PUT_LINE('Total Inventory Cost        : ' || FN_FORMAT_RM(v_grand_cost));
    DBMS_OUTPUT.PUT_LINE('Total Inventory Retail      : ' || FN_FORMAT_RM(v_grand_retail));
    DBMS_OUTPUT.PUT_LINE('Total Potential Profit      : ' || FN_FORMAT_RM(v_grand_profit));
    DBMS_OUTPUT.PUT_LINE('TOTAL REORDER COST REQUIRED : ' || FN_FORMAT_RM(v_grand_reorder));
    DBMS_OUTPUT.PUT_LINE('TOTAL POTENTIAL LOST REVENUE: ' || FN_FORMAT_RM(v_grand_lost_sales));

    -- Executive Action Callout
    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE('*** OVERALL BUSINESS ACTION ***');
    IF v_total_items > 0 THEN
        IF (v_total_low_stock / v_total_items) * 100 >= 30 THEN
            DBMS_OUTPUT.PUT_LINE('PRIORITY: HIGH');
            DBMS_OUTPUT.PUT_LINE('Management should immediately review replenishment requirements across analyzed branches.');
        ELSIF (v_total_low_stock / v_total_items) * 100 >= 10 THEN
            DBMS_OUTPUT.PUT_LINE('PRIORITY: MEDIUM');
            DBMS_OUTPUT.PUT_LINE('Management should monitor inventory and prioritize products with high reorder costs.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('PRIORITY: LOW');
            DBMS_OUTPUT.PUT_LINE('Overall inventory condition is currently healthy.');
        END IF;
    END IF;

    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
    DBMS_OUTPUT.PUT_LINE('END OF BRANCH INVENTORY REPORT');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));

EXCEPTION
    WHEN OTHERS THEN
        IF branch_cur%ISOPEN THEN CLOSE branch_cur; END IF;
        IF summary_cur%ISOPEN THEN CLOSE summary_cur; END IF;
        RAISE;
END RPT_BRANCH_INVENTORY;
/

exec RPT_BRANCH_INVENTORY
exec RPT_BRANCH_INVENTORY('B003');