CREATE OR REPLACE PROCEDURE RPT_BRANCH_INVENTORY (
    p_branch_id IN VARCHAR2 DEFAULT NULL
)
IS
    -- 1. Outer Cursor: Branch List
    CURSOR branch_cur IS
        SELECT DISTINCT BranchID, BranchName
        FROM VW_STOCK_BASE
        WHERE p_branch_id IS NULL OR BranchID = p_branch_id
        ORDER BY BranchID;

    -- 2. Summary KPI Cursor per branch (Includes Shortage AND Overstock KPIs)
    CURSOR summary_cur(p_branch VARCHAR2) IS
        SELECT
            COUNT(ItemID) AS TotalItems,
            NVL(SUM(QuantityOnHand), 0) AS TotalQuantity,
            ROUND(NVL(SUM(QuantityOnHand * EffectiveUnitCost), 0), 2) AS TotalCost,
            ROUND(NVL(SUM(QuantityOnHand * SellingUnitPrice), 0), 2) AS TotalRetail,
            ROUND(NVL(SUM(QuantityOnHand * (SellingUnitPrice - EffectiveUnitCost)), 0), 2) AS PotentialProfit,
            
            -- Low Stock Metrics
            SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN 1 ELSE 0 END) AS LowStockCount,
            NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN ReorderLevel - QuantityOnHand ELSE 0 END), 0) AS TotalDeficit,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN (ReorderLevel - QuantityOnHand) * EffectiveUnitCost ELSE 0 END), 0), 2) AS ReorderCost,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN (ReorderLevel - QuantityOnHand) * SellingUnitPrice ELSE 0 END), 0), 2) AS LostSalesOpportunity,
            
            -- Overstock Metrics
            SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'OVERSTOCK' THEN 1 ELSE 0 END) AS OverstockCount,
            NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'OVERSTOCK' THEN QuantityOnHand - ReorderLevel ELSE 0 END), 0) AS TotalExcessUnits,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'OVERSTOCK' THEN (QuantityOnHand - ReorderLevel) * EffectiveUnitCost ELSE 0 END), 0), 2) AS ExcessCapitalTiedUp
        FROM VW_STOCK_BASE
        WHERE BranchID = p_branch;

    -- 3. Low Stock Category Breakdown Cursor
    CURSOR category_cur(p_branch VARCHAR2) IS
        SELECT
            CategoryName,
            COUNT(ItemID) AS LowStockItems,
            SUM(ReorderLevel - QuantityOnHand) AS UnitsToReorder,
            ROUND(SUM((ReorderLevel - QuantityOnHand) * EffectiveUnitCost), 2) AS ReorderCost,
            ROUND(SUM((ReorderLevel - QuantityOnHand) * SellingUnitPrice), 2) AS LostSalesOpportunity
        FROM VW_STOCK_BASE
        WHERE BranchID = p_branch
          AND FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK'
        GROUP BY CategoryName
        ORDER BY ReorderCost DESC;

    -- 4. Overstock Category Breakdown Cursor (Utilizing VW_OVERSTOCK_CAPITAL_RISK)
    CURSOR overstock_cat_cur(p_branch VARCHAR2) IS
        SELECT
            CategoryName,
            OverstockItemCount,
            TotalExcessUnits,
            ExcessCapitalTiedUp,
            PotentialRetailValue
        FROM VW_OVERSTOCK_CAPITAL_RISK
        WHERE BranchID = p_branch
        ORDER BY ExcessCapitalTiedUp DESC;

    -- 5. Top 5 Priority Low-Stock Items Cursor
    CURSOR priority_cur(p_branch VARCHAR2) IS
        SELECT * FROM (
            SELECT
                ItemID,
                ItemName,
                CategoryName,
                QuantityOnHand,
                ReorderLevel,
                (ReorderLevel - QuantityOnHand) AS StockDeficit,
                ROUND((ReorderLevel - QuantityOnHand) * EffectiveUnitCost, 2) AS ReorderCost,
                ROUND((ReorderLevel - QuantityOnHand) * SellingUnitPrice, 2) AS LostSalesOpportunity
            FROM VW_STOCK_BASE
            WHERE BranchID = p_branch
              AND FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK'
            ORDER BY ReorderCost DESC, StockDeficit DESC
        )
        WHERE ROWNUM <= 5;

    -- Record variables
    summary_rec       summary_cur%ROWTYPE;
    category_rec      category_cur%ROWTYPE;
    overstock_cat_rec overstock_cat_cur%ROWTYPE;
    priority_rec      priority_cur%ROWTYPE;

    -- Calculated variables per branch
    v_low_stock_pct      NUMBER(8,2);
    v_overstock_pct      NUMBER(8,2);
    v_branch_status      VARCHAR2(30);
    v_branch_action      VARCHAR2(100);

    -- Portfolio grand totals
    v_grand_cost         NUMBER(15,2) := 0;
    v_grand_retail       NUMBER(15,2) := 0;
    v_grand_profit       NUMBER(15,2) := 0;
    v_grand_reorder      NUMBER(15,2) := 0;
    v_grand_lost_sales   NUMBER(15,2) := 0;
    v_grand_excess_cost  NUMBER(15,2) := 0;
    v_total_low_stock    NUMBER := 0;
    v_total_overstock    NUMBER := 0;
    v_total_items        NUMBER := 0;
    v_branch_count       NUMBER := 0;

    -- Loop Counters
    v_priority_count     NUMBER := 0;
    v_category_count     NUMBER := 0;

BEGIN
、    -- STEP 1: PARAMETER VALIDATION
、    IF p_branch_id IS NOT NULL THEN
        IF fn_is_branch_active(p_branch_id) = 0 THEN
            RAISE_APPLICATION_ERROR(
                -20801,
                'Invalid Branch ID "' || p_branch_id || '". Branch does not exist or is closed.'
            );
        END IF;
    END IF;

、    -- STEP 2: REPORT HEADER
、    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
    DBMS_OUTPUT.PUT_LINE('REPORT 1: BRANCH INVENTORY AND WORKING CAPITAL DECISION SUPPORT REPORT');
    DBMS_OUTPUT.PUT_LINE('Generated at: ' || TO_CHAR(SYSDATE, 'YYYY-MM-DD HH24:MI:SS'));
    IF p_branch_id IS NOT NULL THEN
        DBMS_OUTPUT.PUT_LINE('Scope       : Single Branch Filter (' || p_branch_id || ')');
    ELSE
        DBMS_OUTPUT.PUT_LINE('Scope       : Full Corporate Portfolio (All Branches)');
    END IF;
    DBMS_OUTPUT.PUT_LINE('Purpose     : Balanced evaluation of low stock shortages and overstock trapped capital.');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
    DBMS_OUTPUT.PUT_LINE(CHR(10));

、    -- STEP 3: BRANCH ITERATION AND EVALUATION
、    FOR branch_rec IN branch_cur LOOP
        v_branch_count := v_branch_count + 1;

        DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
        DBMS_OUTPUT.PUT_LINE('BRANCH: ' || branch_rec.BranchID || ' - ' || branch_rec.BranchName);
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));

        -- Fetch KPI Summary
        OPEN summary_cur(branch_rec.BranchID);
        FETCH summary_cur INTO summary_rec;
        CLOSE summary_cur;

        -- Calculate Stock Percentages
        IF summary_rec.TotalItems > 0 THEN
            v_low_stock_pct := ROUND((summary_rec.LowStockCount / summary_rec.TotalItems) * 100, 2);
            v_overstock_pct := ROUND((summary_rec.OverstockCount / summary_rec.TotalItems) * 100, 2);
        ELSE
            v_low_stock_pct := 0;
            v_overstock_pct := 0;
        END IF;

        -- Evaluate Dual Branch Health AND Action Recommendation
        IF v_low_stock_pct >= 30 AND v_overstock_pct >= 30 THEN
            v_branch_status := 'CRITICAL IMBALANCE';
            v_branch_action := 'REPLENISH SHORTAGES AND CLEAR SURPLUS VIA PROMOTIONS';
        ELSIF v_low_stock_pct >= 30 THEN
            v_branch_status := 'CRITICAL SHORTAGE';
            v_branch_action := 'PRIORITIZE URGENT PURCHASING AND REPLENISHMENT';
        ELSIF v_overstock_pct >= 30 THEN
            v_branch_status := 'HIGH OVERSTOCK';
            v_branch_action := 'FREEZE NEW PURCHASES AND TRANSFER/LIQUIDATE EXCESS';
        ELSIF v_low_stock_pct >= 10 OR v_overstock_pct >= 10 THEN
            v_branch_status := 'ATTENTION REQUIRED';
            v_branch_action := 'REVIEW REORDER LEVELS AND STOCK TRANSFERS';
        ELSE
            v_branch_status := 'BALANCED AND HEALTHY';
            v_branch_action := 'MAINTAIN CURRENT INVENTORY CONTROL';
        END IF;

        -- Section 1: Branch Level KPIs
        DBMS_OUTPUT.PUT_LINE('*** [1] BRANCH INVENTORY KPIs AND HEALTH ASSESSMENT ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        DBMS_OUTPUT.PUT_LINE('INVENTORY HEALTH STATUS     : ' || v_branch_status);
        DBMS_OUTPUT.PUT_LINE('RECOMMENDED ACTION          : ' || v_branch_action);
        DBMS_OUTPUT.PUT_LINE('Total Inventory SKUs        : ' || summary_rec.TotalItems);
        DBMS_OUTPUT.PUT_LINE('Total Quantity on Hand      : ' || summary_rec.TotalQuantity);
        DBMS_OUTPUT.PUT_LINE('Total Inventory Cost Value  : ' || FN_FORMAT_RM(summary_rec.TotalCost));
        DBMS_OUTPUT.PUT_LINE('Total Retail Value          : ' || FN_FORMAT_RM(summary_rec.TotalRetail));
        DBMS_OUTPUT.PUT_LINE('Total Potential Gross Profit: ' || FN_FORMAT_RM(summary_rec.PotentialProfit));
        DBMS_OUTPUT.PUT_LINE('Low Stock SKUs / Rate       : ' || summary_rec.LowStockCount || ' (' || TO_CHAR(v_low_stock_pct, '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Overstock SKUs / Rate       : ' || summary_rec.OverstockCount || ' (' || TO_CHAR(v_overstock_pct, '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Required Replenishment Cost : ' || FN_FORMAT_RM(summary_rec.ReorderCost));
        DBMS_OUTPUT.PUT_LINE('Potential Lost Revenue Risk : ' || FN_FORMAT_RM(summary_rec.LostSalesOpportunity));
        DBMS_OUTPUT.PUT_LINE('Trapped Excess Capital Cost : ' || FN_FORMAT_RM(summary_rec.ExcessCapitalTiedUp));

        -- Section 2A: Low Stock Breakdown by Category
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** [2A] LOW STOCK SHORTAGE BY CATEGORY ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        DBMS_OUTPUT.PUT_LINE(
            RPAD('Category Name', 40) || ' | ' ||
            RPAD('Low Stock SKUs', 20) || ' | ' ||
            RPAD('Deficit Units', 20) || ' | ' ||
            LPAD('Reorder Cost', 32) || ' | ' ||
            LPAD('Lost Sales Risk', 32)
        );
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));

        v_category_count := 0;
        OPEN category_cur(branch_rec.BranchID);
        LOOP
            FETCH category_cur INTO category_rec;
            EXIT WHEN category_cur%NOTFOUND;
            v_category_count := v_category_count + 1;
            DBMS_OUTPUT.PUT_LINE(
                RPAD(SUBSTR(category_rec.CategoryName, 1, 38), 40) || ' | ' ||
                RPAD(category_rec.LowStockItems, 20) || ' | ' ||
                RPAD(category_rec.UnitsToReorder, 20) || ' | ' ||
                LPAD(TO_CHAR(category_rec.ReorderCost, '999,999,990.00'), 32) || ' | ' ||
                LPAD(TO_CHAR(category_rec.LostSalesOpportunity, '999,999,990.00'), 32)
            );
        END LOOP;
		DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        CLOSE category_cur;

        IF v_category_count = 0 THEN
            DBMS_OUTPUT.PUT_LINE('No low stock items found for this branch.');
        END IF;

        -- Section 2B: Overstock Capital Risk by Category (Uses VW_OVERSTOCK_CAPITAL_RISK)
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** [2B] OVERSTOCK CAPITAL RISK BY CATEGORY ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        DBMS_OUTPUT.PUT_LINE(
            RPAD('Category Name', 40) || ' | ' ||
            RPAD('Overstock SKUs', 20) || ' | ' ||
            RPAD('Excess Units', 20) || ' | ' ||
            LPAD('Trapped Capital Cost', 32) || ' | ' ||
            LPAD('Potential Retail Value', 32)
        );
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));

        v_category_count := 0;
        OPEN overstock_cat_cur(branch_rec.BranchID);
        LOOP
            FETCH overstock_cat_cur INTO overstock_cat_rec;
            EXIT WHEN overstock_cat_cur%NOTFOUND;
            v_category_count := v_category_count + 1;
            DBMS_OUTPUT.PUT_LINE(
                RPAD(SUBSTR(overstock_cat_rec.CategoryName, 1, 38), 40) || ' | ' ||
                RPAD(overstock_cat_rec.OverstockItemCount, 20) || ' | ' ||
                RPAD(overstock_cat_rec.TotalExcessUnits, 20) || ' | ' ||
                LPAD(TO_CHAR(overstock_cat_rec.ExcessCapitalTiedUp, '999,999,990.00'), 32) || ' | ' ||
                LPAD(TO_CHAR(overstock_cat_rec.PotentialRetailValue, '999,999,990.00'), 32)
            );
        END LOOP;
		DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        CLOSE overstock_cat_cur;

        IF v_category_count = 0 THEN
            DBMS_OUTPUT.PUT_LINE('No overstocked categories found for this branch.');
        END IF;

        -- Section 3: Top 5 Urgent Low Stock Items
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** [3] TOP 5 URGENT REPLENISHMENT ITEMS ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        DBMS_OUTPUT.PUT_LINE(
            RPAD('No.', 5) || ' | ' ||
            RPAD('Item ID', 7) || ' | ' ||
            RPAD('Item Name', 35) || ' | ' ||
            RPAD('Category', 35) || ' | ' ||
            RPAD('QOH', 8) || ' | ' ||
            RPAD('Reorder', 8) || ' | ' ||
            RPAD('Deficit', 8) || ' | ' ||
            LPAD('Reorder Cost', 12) || ' | ' ||
            LPAD('Lost Sales Risk', 15)
        );
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));

        v_priority_count := 0;
        OPEN priority_cur(branch_rec.BranchID);
        LOOP
            FETCH priority_cur INTO priority_rec;
            EXIT WHEN priority_cur%NOTFOUND;
            v_priority_count := v_priority_count + 1;
            DBMS_OUTPUT.PUT_LINE(
                RPAD(v_priority_count, 5) || ' | ' ||
                RPAD(priority_rec.ItemID, 7) || ' | ' ||
                RPAD(SUBSTR(priority_rec.ItemName, 1, 33), 35) || ' | ' ||
                RPAD(SUBSTR(priority_rec.CategoryName, 1, 33), 35) || ' | ' ||
                RPAD(priority_rec.QuantityOnHand, 8) || ' | ' ||
                RPAD(priority_rec.ReorderLevel, 8) || ' | ' ||
                RPAD(priority_rec.StockDeficit, 8) || ' | ' ||
                LPAD(TO_CHAR(priority_rec.ReorderCost, '999,999,990.00'), 12) || ' | ' ||
                LPAD(TO_CHAR(priority_rec.LostSalesOpportunity, '999,999,990.00'), 15)
            );
        END LOOP;
		DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
        CLOSE priority_cur;

        IF v_priority_count = 0 THEN
            DBMS_OUTPUT.PUT_LINE('No priority items require immediate reordering.');
        END IF;

        -- Accumulate Portfolio Grand Totals
        v_grand_cost        := v_grand_cost + summary_rec.TotalCost;
        v_grand_retail      := v_grand_retail + summary_rec.TotalRetail;
        v_grand_profit      := v_grand_profit + summary_rec.PotentialProfit;
        v_grand_reorder     := v_grand_reorder + summary_rec.ReorderCost;
        v_grand_lost_sales  := v_grand_lost_sales + summary_rec.LostSalesOpportunity;
        v_grand_excess_cost := v_grand_excess_cost + summary_rec.ExcessCapitalTiedUp;
        v_total_low_stock   := v_total_low_stock + summary_rec.LowStockCount;
        v_total_overstock   := v_total_overstock + summary_rec.OverstockCount;
        v_total_items       := v_total_items + summary_rec.TotalItems;

        DBMS_OUTPUT.PUT_LINE(CHR(10));
    END LOOP;

、    -- STEP 4: OVERALL CORPORATE PORTFOLIO DECISION SUMMARY
、    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
    DBMS_OUTPUT.PUT_LINE('OVERALL INVENTORY AND WORKING CAPITAL EXECUTIVE SUMMARY');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));

    IF v_branch_count > 0 THEN
        DBMS_OUTPUT.PUT_LINE('Branches Processed              : ' || v_branch_count);
        DBMS_OUTPUT.PUT_LINE('Total Inventory SKUs Analysed   : ' || v_total_items);
        DBMS_OUTPUT.PUT_LINE('Total Low Stock SKUs / Rate     : ' || v_total_low_stock || ' (' || TO_CHAR(ROUND(v_total_low_stock / NULLIF(v_total_items, 0) * 100, 2), '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Total Overstock SKUs / Rate     : ' || v_total_overstock || ' (' || TO_CHAR(ROUND(v_total_overstock / NULLIF(v_total_items, 0) * 100, 2), '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Total Inventory Cost		: ' || FN_FORMAT_RM(v_grand_cost));
        DBMS_OUTPUT.PUT_LINE('Total Retail Value		: ' || FN_FORMAT_RM(v_grand_retail));
        DBMS_OUTPUT.PUT_LINE('Total Potential Gross Profit    : ' || FN_FORMAT_RM(v_grand_profit));
        DBMS_OUTPUT.PUT_LINE('TOTAL REQUIRED REORDER BUDGET   : ' || FN_FORMAT_RM(v_grand_reorder));
        DBMS_OUTPUT.PUT_LINE('TOTAL POTENTIAL LOST REVENUE    : ' || FN_FORMAT_RM(v_grand_lost_sales));
        DBMS_OUTPUT.PUT_LINE('TOTAL TRAPPED EXCESS CAPITAL    : ' || FN_FORMAT_RM(v_grand_excess_cost));

        -- OVERALL EXECUTIVE DECISION STRATEGY
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** EXECUTIVE WORKING CAPITAL STRATEGY ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));

        IF v_grand_excess_cost > v_grand_reorder THEN
            DBMS_OUTPUT.PUT_LINE('STRATEGIC FOCUS : EXCESS CAPITAL LIQUIDATION AND STOCK REALLOCATION');
            DBMS_OUTPUT.PUT_LINE('ACTION PLAN     : Capital trapped in overstocked items (' || FN_FORMAT_RM(v_grand_excess_cost) || 
                                 ') exceeds total reorder requirements (' || FN_FORMAT_RM(v_grand_reorder) || ').');
            DBMS_OUTPUT.PUT_LINE('DECISION        : Execute inter-branch transfers from overstocked branches to deficit branches before issuing new Purchase Orders.');
        ELSIF v_grand_reorder > v_grand_excess_cost THEN
            DBMS_OUTPUT.PUT_LINE('STRATEGIC FOCUS : URGENT STOCK REPLENISHMENT AND REVENUE PROTECTION');
            DBMS_OUTPUT.PUT_LINE('ACTION PLAN     : Reorder requirements (' || FN_FORMAT_RM(v_grand_reorder) || 
                                 ') outweigh trapped capital (' || FN_FORMAT_RM(v_grand_excess_cost) || ').');
            DBMS_OUTPUT.PUT_LINE('DECISION        : Approve purchasing budget immediately to prevent lost sales of ' || FN_FORMAT_RM(v_grand_lost_sales) || '.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('STRATEGIC FOCUS : BALANCED INVENTORY MONITORING');
            DBMS_OUTPUT.PUT_LINE('ACTION PLAN     : Portfolio stock levels are balanced.');
            DBMS_OUTPUT.PUT_LINE('DECISION        : Maintain standard procurement and inventory monitoring routines.');
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE('No inventory data found for the selected branch filter.');
    END IF;

    DBMS_OUTPUT.PUT_LINE(RPAD('-', 158, '-'));
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));
    DBMS_OUTPUT.PUT_LINE('END OF REPORT');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 158, '='));

EXCEPTION
    WHEN OTHERS THEN
        IF branch_cur%ISOPEN THEN CLOSE branch_cur; END IF;
        IF summary_cur%ISOPEN THEN CLOSE summary_cur; END IF;
        IF category_cur%ISOPEN THEN CLOSE category_cur; END IF;
        IF overstock_cat_cur%ISOPEN THEN CLOSE overstock_cat_cur; END IF;
        IF priority_cur%ISOPEN THEN CLOSE priority_cur; END IF;
        RAISE;
END;
/

exec RPT_BRANCH_INVENTORY('B003');
