/*==================================================================================================
PROCEDURE DOCUMENTATION: RPT_STOCK_ANALYSIS
====================================================================================================
1. OVERVIEW & PURPOSE
   This PL/SQL procedure provides a two-dimensional decision analysis system focusing on Product 
   Categories and Branch Contributions. Unlike single-direction stock reports, it evaluates dual-sided 
   inventory risk: understocking (low-stock deficits) and overstocking (capital tied up in excess stock). 
   It supports optional single-branch filtering while maintaining global category performance context.

2. BUSINESS INSIGHTS & OBSERVATIONS
   * Category Health & Imbalance: Categorizes product categories by stock health (CRITICAL, OVERSTOCK, 
     ATTENTION, HEALTHY) based on both percentage depletion/excess thresholds and capital risk exposure.
   * Dual Financial Risk Assessment: Separates Reorder Cost (liquidity needed to restock) from Excess 
     Stock Cost (capital tied up in overstocked units beyond 2x Reorder Level).
   * Branch Allocation Breakdown: Analyzes which branch contributes most heavily to category imbalances, 
     guiding cross-branch stock transfers vs. external purchasing.
   * Granular Item Prioritization: When a specific branch is filtered, lists the top 10 items requiring 
     immediate intervention, prioritized by stock deficit first, then overstock status.
   * Cross-Category Branch Risk Matrix: Uses PL/SQL associative arrays to aggregate branch-level risk 
     profiles across all analyzed categories in the final summary.

3. DATABASE OBJECTS & PL/SQL CONSTRUCTS INVOLVED
   * Tables: 
     - Product_Categories (Category master)
     - Items (Product master verification)
     - Branches (Branch ID validation)
   * Views: 
     - VW_STOCK_BASE (Base view combining inventory, product, and branch data)
   * Stored Functions: 
 
     - FN_FORMAT_RM() (Formats currency values into Malaysian Ringgit output)
   * PL/SQL Features:
     - Input parameter with validation and custom application error handling (-20801)
     - Nested Cursors with parameterized inputs
     - In-Memory Associative Arrays (t_branch_count INDEX BY VARCHAR2) for dynamic accumulation

4. LOGICAL METRICS & FORMULAS
   * Unit Cost Logic      : Unit Cost = NVL(AveragePurchaseUnitCost, PurchaseUnitPrice)
   * Low Stock Metric     : QuantityOnHand <= ReorderLevel
   * Overstock Metric     : QuantityOnHand > (ReorderLevel * 2)
   * Excess Quantity      : QuantityOnHand - (ReorderLevel * 2)
   * Reorder Cost         : Stock Deficit * Unit Cost
   * Sales Loss        : Stock Deficit * SellingUnitPrice
   * Excess Stock Cost    : Excess Quantity * Unit Cost

   * Status Threshold Logic:
     - CRITICAL  : Low Stock % >= 30% OR Sales Loss > 20% of Category Inventory Cost
     - OVERSTOCK : Overstock % >= 30% OR Excess Cost > 20% of Category Inventory Cost
     - ATTENTION : Low Stock % >= 10% OR Overstock % >= 10%
     - HEALTHY   : Low and Overstock rates < 10%
====================================================================================================*/
CREATE OR REPLACE PROCEDURE RPT_STOCK_ANALYSIS(
    p_branch_id IN VARCHAR2 DEFAULT NULL
) IS
     -- OUTER CURSOR: PRODUCT CATEGORIES
    CURSOR cat_cur IS
        SELECT CategoryID, CategoryName
        FROM Product_Categories
        WHERE EXISTS (SELECT 1 FROM Items I WHERE I.CategoryID = Product_Categories.CategoryID)
        ORDER BY CategoryID;

    -- CURSOR 1: CATEGORY KPI
    CURSOR category_kpi_cur(p_cat VARCHAR2) IS
        SELECT
            COUNT(Base.ItemID) AS ItemCount,
            NVL(SUM(Base.QuantityOnHand), 0) AS TotalQty,
            ROUND(NVL(SUM(Base.QuantityOnHand * FN_GET_EFFECTIVE_ITEM_COST(Base.AveragePurchaseUnitCost, Base.PurchaseUnitPrice)), 0), 2) AS InventoryCost,
            ROUND(NVL(SUM(Base.QuantityOnHand * Base.SellingUnitPrice), 0), 2) AS RetailValue,
            ROUND(NVL(SUM(Base.QuantityOnHand * (Base.SellingUnitPrice - FN_GET_EFFECTIVE_ITEM_COST(Base.AveragePurchaseUnitCost, Base.PurchaseUnitPrice))), 0), 2) AS PotentialProfit,
            COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN 1 END) AS LowStockCount,
            COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'OVERSTOCK' THEN 1 END) AS OverStockCount,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN (NVL(Base.ReorderLevel, 0) - Base.QuantityOnHand) * Base.PurchaseUnitPrice ELSE 0 END), 0), 2) AS ReorderCost,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN (NVL(Base.ReorderLevel, 0) - Base.QuantityOnHand) * Base.SellingUnitPrice ELSE 0 END), 0), 2) AS SalesAtRisk,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'OVERSTOCK' THEN (Base.QuantityOnHand - (NVL(Base.ReorderLevel, 0) * 2)) * FN_GET_EFFECTIVE_ITEM_COST(Base.AveragePurchaseUnitCost, Base.PurchaseUnitPrice) ELSE 0 END), 0), 2) AS ExcessStockCost
        FROM VW_STOCK_BASE Base
        WHERE Base.CategoryID = p_cat AND (p_branch_id IS NULL OR Base.BranchID = p_branch_id);

    -- CURSOR 2: BRANCH CONTRIBUTION
    CURSOR branch_summary_cur(p_cat VARCHAR2) IS
        SELECT
            Base.BranchID,
            Base.BranchName,
            COUNT(Base.ItemID) AS ItemCount,
            ROUND(NVL(SUM(Base.QuantityOnHand * FN_GET_EFFECTIVE_ITEM_COST(Base.AveragePurchaseUnitCost, Base.PurchaseUnitPrice)), 0), 2) AS InventoryCost,
            COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN 1 END) AS LowStockCount,
            COUNT(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'OVERSTOCK' THEN 1 END) AS OverStockCount,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN (NVL(Base.ReorderLevel, 0) - Base.QuantityOnHand) * Base.PurchaseUnitPrice ELSE 0 END), 0), 2) AS ReorderCost,
            ROUND(NVL(SUM(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'OVERSTOCK' THEN (Base.QuantityOnHand - (NVL(Base.ReorderLevel, 0) * 2)) * FN_GET_EFFECTIVE_ITEM_COST(Base.AveragePurchaseUnitCost, Base.PurchaseUnitPrice) ELSE 0 END), 0), 2) AS ExcessStockCost
        FROM VW_STOCK_BASE Base
        WHERE Base.CategoryID = p_cat
          AND (p_branch_id IS NULL OR Base.BranchID = p_branch_id)
        GROUP BY Base.BranchID, Base.BranchName
        ORDER BY (
            SUM(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'LOW_STOCK' THEN (NVL(Base.ReorderLevel, 0) - Base.QuantityOnHand) * Base.PurchaseUnitPrice ELSE 0 END) + 
            SUM(CASE WHEN FN_GET_STOCK_STATUS(Base.QuantityOnHand, Base.ReorderLevel) = 'OVERSTOCK' THEN (Base.QuantityOnHand - (NVL(Base.ReorderLevel, 0) * 2)) * FN_GET_EFFECTIVE_ITEM_COST(Base.AveragePurchaseUnitCost, Base.PurchaseUnitPrice) ELSE 0 END)
        ) DESC;

    -- CURSOR 3: PRIORITY ITEMS
    CURSOR item_detail_cur (
        p_cat    VARCHAR2,
        p_branch VARCHAR2
    ) IS
        SELECT *
        FROM (
            SELECT
                ItemID,
                ItemName,
                QuantityOnHand,
                ReorderLevel,
                SellingUnitPrice,
                PurchaseUnitPrice,
                ROUND(SellingUnitPrice - FN_GET_EFFECTIVE_ITEM_COST(AveragePurchaseUnitCost, PurchaseUnitPrice), 2) AS MarginPerUnit,
                FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) AS StockStatus,
                ROUND(
                    CASE
                        WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN
                            (NVL(ReorderLevel, 0) - QuantityOnHand) * FN_GET_EFFECTIVE_ITEM_COST(AveragePurchaseUnitCost, PurchaseUnitPrice)
                        ELSE 0
                    END,
                    2
                ) AS ReorderCost,
                ROUND(
                    CASE
                        WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN (NVL(ReorderLevel, 0) - QuantityOnHand) * SellingUnitPrice
                        ELSE 0
                    END,
                    2
                ) AS SalesAtRisk,
                ROUND(
                    CASE
                        WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'OVERSTOCK' THEN
                            (QuantityOnHand - (NVL(ReorderLevel, 0) * 2)) * FN_GET_EFFECTIVE_ITEM_COST(AveragePurchaseUnitCost, PurchaseUnitPrice)
                        ELSE 0
                    END,
                    2
                ) AS ExcessStockCost
            FROM VW_STOCK_BASE
            WHERE CategoryID = p_cat AND BranchID = p_branch
            ORDER BY
                CASE
                    WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'LOW_STOCK' THEN 1
                    WHEN FN_GET_STOCK_STATUS(QuantityOnHand, ReorderLevel) = 'OVERSTOCK' THEN 2
                    ELSE 3
                END,
                QuantityOnHand
        )
        WHERE ROWNUM <= 10;
        
    cat_rec       cat_cur%ROWTYPE;
    kpi_rec       category_kpi_cur%ROWTYPE;
    branch_rec    branch_summary_cur%ROWTYPE;
    item_rec      item_detail_cur%ROWTYPE;

    v_low_pct             NUMBER(8,2);
    v_over_pct            NUMBER(8,2);
    v_health_pct          NUMBER(8,2);
    v_category_status     VARCHAR2(20);
    v_recommendation      VARCHAR2(100);

    v_total_cost          NUMBER(15,2) := 0;
    v_total_retail        NUMBER(15,2) := 0;
    v_total_profit        NUMBER(15,2) := 0;
    v_total_reorder       NUMBER(15,2) := 0;
    v_total_sales_risk    NUMBER(15,2) := 0;
    v_total_excess_cost   NUMBER(15,2) := 0;
    v_total_low           NUMBER := 0;
    v_total_over          NUMBER := 0;
    v_total_items         NUMBER := 0;
    v_cat_count           NUMBER := 0;
    v_branch_count        NUMBER := 0;
    v_item_num            NUMBER := 0;
    v_has_data            BOOLEAN := FALSE;

    /* Branch-level counters for final ranking */
    TYPE t_branch_count IS TABLE OF NUMBER INDEX BY VARCHAR2(30);
    v_branch_low_count    t_branch_count;
    v_branch_over_count   t_branch_count;
    v_branch_reorder      t_branch_count;
    v_branch_excess       t_branch_count;

    v_branch_id           VARCHAR2(30);
    v_low_count           NUMBER;
    v_over_count          NUMBER;
    v_reorder_cost        NUMBER;
    v_excess_cost         NUMBER;

BEGIN
    ------------------------------------------------------------------------------------------------
    -- STEP 1: PARAMETER VALIDATION 
    ------------------------------------------------------------------------------------------------
    IF p_branch_id IS NOT NULL THEN
        IF fn_is_branch_active(p_branch_id) = 0 THEN
            RAISE_APPLICATION_ERROR(-20801, 'Selected branch ID "' || p_branch_id || '" does not exist or is inactive.');
        END IF;
    END IF;
    
    ------------------------------------------------------------------------------------------------
    -- STEP 2: REPORT HEADER
    ------------------------------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE(CHR(10));
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 151, '='));
    DBMS_OUTPUT.PUT_LINE('REPORT 2: CATEGORY INVENTORY HEALTH and DECISION ANALYSIS');
    DBMS_OUTPUT.PUT_LINE('Generated: ' || TO_CHAR(SYSDATE, 'YYYY-MM-DD HH24:MI:SS'));
    DBMS_OUTPUT.PUT_LINE('Branch Filter: ' || NVL(p_branch_id, 'ALL BRANCHES'));
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));
    DBMS_OUTPUT.PUT_LINE('Purpose: Identify understocking, overstocking, financial impact and inventory priorities.');
    DBMS_OUTPUT.PUT_LINE(CHR(10));

    ------------------------------------------------------------------------------------------------
    -- STEP 3: CATEGORY EVALUATION LOOP
    ------------------------------------------------------------------------------------------------
    OPEN cat_cur;
    LOOP
        FETCH cat_cur INTO cat_rec;
        EXIT WHEN cat_cur%NOTFOUND;

        OPEN category_kpi_cur(cat_rec.CategoryID);
        FETCH category_kpi_cur INTO kpi_rec;
        CLOSE category_kpi_cur;

        IF kpi_rec.ItemCount = 0 THEN
            CONTINUE;
        END IF;

        v_cat_count := v_cat_count + 1;
        v_has_data := TRUE;

        -- CALCULATE CATEGORY HEALTH INDICATORS
        v_low_pct := ROUND((NVL(kpi_rec.LowStockCount, 0) / kpi_rec.ItemCount) * 100, 2);
        v_over_pct := ROUND((NVL(kpi_rec.OverStockCount, 0) / kpi_rec.ItemCount) * 100, 2);
        v_health_pct := ROUND(100 - v_low_pct - v_over_pct, 2);

        -- CATEGORY BUSINESS STATUS
        IF v_low_pct >= 30 OR kpi_rec.SalesAtRisk > kpi_rec.InventoryCost * 0.20 THEN
            v_category_status := 'CRITICAL';
            v_recommendation := 'URGENT REPLENISHMENT';
        ELSIF v_over_pct >= 30 OR kpi_rec.ExcessStockCost > kpi_rec.InventoryCost * 0.20 THEN
            v_category_status := 'OVERSTOCK';
            v_recommendation := 'REDUCE / FREEZE PURCHASES';
        ELSIF v_low_pct >= 10 OR v_over_pct >= 10 THEN
            v_category_status := 'ATTENTION';
            v_recommendation := 'REVIEW INVENTORY LEVELS';
        ELSE
            v_category_status := 'HEALTHY';
            v_recommendation := 'MAINTAIN CURRENT LEVELS';
        END IF;

        -- CATEGORY EXECUTIVE SUMMARY
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 151, '='));
        DBMS_OUTPUT.PUT_LINE('CATEGORY: ' || cat_rec.CategoryID || ' - ' || cat_rec.CategoryName);
        DBMS_OUTPUT.PUT_LINE(RPAD('=', 151, '='));

        DBMS_OUTPUT.PUT_LINE('*** [1] CATEGORY KPI / BUSINESS HEALTH ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));
        DBMS_OUTPUT.PUT_LINE('Stock Records Analysed      : ' || kpi_rec.ItemCount);
        DBMS_OUTPUT.PUT_LINE('Quantity on Hand            : ' || kpi_rec.TotalQty);
        DBMS_OUTPUT.PUT_LINE('Estimated Inventory Cost    : ' || FN_FORMAT_RM(kpi_rec.InventoryCost));
        DBMS_OUTPUT.PUT_LINE('Potential Retail Value      : ' || FN_FORMAT_RM(kpi_rec.RetailValue));
        DBMS_OUTPUT.PUT_LINE('Potential Profit            : ' || FN_FORMAT_RM(kpi_rec.PotentialProfit));
        DBMS_OUTPUT.PUT_LINE('Low Stock Items             : ' || kpi_rec.LowStockCount || '  (' || TO_CHAR(v_low_pct, '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Overstock Items             : ' || kpi_rec.OverStockCount || '  (' || TO_CHAR(v_over_pct, '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Normal Stock Items          : ' || (kpi_rec.ItemCount - kpi_rec.LowStockCount - kpi_rec.OverStockCount) || '  (' || TO_CHAR(v_health_pct, '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Reorder Cost Required       : ' || FN_FORMAT_RM(kpi_rec.ReorderCost));
        DBMS_OUTPUT.PUT_LINE('Potential Loss Revenue      : ' || FN_FORMAT_RM(kpi_rec.SalesAtRisk));
        DBMS_OUTPUT.PUT_LINE('Excess Stock Cost           : ' || FN_FORMAT_RM(kpi_rec.ExcessStockCost));
        DBMS_OUTPUT.PUT_LINE('CATEGORY STATUS             : ' || v_category_status);
        DBMS_OUTPUT.PUT_LINE('RECOMMENDED ACTION          : ' || v_recommendation);

        -- BUSINESS INTERPRETATION
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** [2] BUSINESS INTERPRETATION ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));

        IF v_category_status = 'CRITICAL' THEN
            DBMS_OUTPUT.PUT_LINE('Risk: Inventory shortage may result in lost sales.');
            DBMS_OUTPUT.PUT_LINE('Decision: Prioritize replenishment for high-value shortage items.');
        ELSIF v_category_status = 'OVERSTOCK' THEN
            DBMS_OUTPUT.PUT_LINE('Risk: Excess inventory is tying up purchasing capital.');
            DBMS_OUTPUT.PUT_LINE('Decision: Reduce future purchasing and consider promotional clearance.');
        ELSIF v_category_status = 'ATTENTION' THEN
            DBMS_OUTPUT.PUT_LINE('Risk: Inventory imbalance requires monitoring.');
            DBMS_OUTPUT.PUT_LINE('Decision: Review reorder levels and purchasing frequency.');
        ELSE
            DBMS_OUTPUT.PUT_LINE('Condition: Inventory level is relatively balanced.');
            DBMS_OUTPUT.PUT_LINE('Decision: Continue normal inventory monitoring.');
        END IF;

        -- BRANCH CONTRIBUTION ANALYSIS
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** [3] BRANCH CONTRIBUTION TO CATEGORY ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));
        DBMS_OUTPUT.PUT_LINE(
            RPAD('Branch', 12) || ' | ' ||
            RPAD('Branch Name', 35) || ' | ' ||
            RPAD('Items', 8) || ' | ' ||
            RPAD('Low', 8) || ' | '||
            RPAD('Over', 8) || ' | '||
            LPAD('Reorder Cost', 18) || ' | '||
            LPAD('Excess Cost', 18) || ' | ' ||
            RPAD('Priority', 12)
        );
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));

        OPEN branch_summary_cur(cat_rec.CategoryID);
        LOOP
            FETCH branch_summary_cur INTO branch_rec;
            EXIT WHEN branch_summary_cur%NOTFOUND;

            v_branch_count := v_branch_count + 1;

            IF branch_rec.LowStockCount > branch_rec.OverStockCount THEN
                v_recommendation := 'REPLENISH';
            ELSIF branch_rec.OverStockCount > branch_rec.LowStockCount THEN
                v_recommendation := 'REDUCE STOCK';
            ELSE
                v_recommendation := 'MONITOR';
            END IF;

            DBMS_OUTPUT.PUT_LINE(
                RPAD(branch_rec.BranchID, 12) || ' | ' ||
                RPAD(SUBSTR(branch_rec.BranchName, 1, 33), 35) || ' | ' ||
                RPAD(branch_rec.ItemCount, 8) || ' | ' ||
                RPAD(branch_rec.LowStockCount, 8) || ' | ' ||
                RPAD(branch_rec.OverStockCount, 8) || ' | ' ||
                LPAD(TO_CHAR(branch_rec.ReorderCost, '999,999,990.00'), 18) || ' | ' ||
                LPAD(TO_CHAR(branch_rec.ExcessStockCost, '999,999,990.00'), 18) || ' | ' ||
                v_recommendation
            );

            IF v_branch_low_count.EXISTS(branch_rec.BranchID) THEN
                v_branch_low_count(branch_rec.BranchID) := v_branch_low_count(branch_rec.BranchID) + branch_rec.LowStockCount;
                v_branch_over_count(branch_rec.BranchID) := v_branch_over_count(branch_rec.BranchID) + branch_rec.OverStockCount;
                v_branch_reorder(branch_rec.BranchID) := v_branch_reorder(branch_rec.BranchID) + branch_rec.ReorderCost;
                v_branch_excess(branch_rec.BranchID) := v_branch_excess(branch_rec.BranchID) + branch_rec.ExcessStockCost;
            ELSE
                v_branch_low_count(branch_rec.BranchID) := branch_rec.LowStockCount;
                v_branch_over_count(branch_rec.BranchID) := branch_rec.OverStockCount;
                v_branch_reorder(branch_rec.BranchID) := branch_rec.ReorderCost;
                v_branch_excess(branch_rec.BranchID) := branch_rec.ExcessStockCost;
            END IF;
        END LOOP;
        CLOSE branch_summary_cur;

        -- ITEM DETAIL (Only shown when a specific branch is selected)
        IF p_branch_id IS NOT NULL THEN
            DBMS_OUTPUT.PUT_LINE(CHR(10));
            DBMS_OUTPUT.PUT_LINE('*** [4] PRIORITY ITEMS FOR SELECTED BRANCH ***');
            DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));
            DBMS_OUTPUT.PUT_LINE(
                RPAD('No.', 5) || ' | ' ||
                RPAD('Item', 35) || ' | ' ||
                RPAD('QOH', 8) || ' | ' ||
                RPAD('Reorder', 10) || ' | ' ||
                LPAD('Margin', 10) || ' | ' ||
                LPAD('Reorder Cost', 14) || ' | ' ||
                LPAD('Potential Lost Revenue', 22) || ' | ' ||
                LPAD('Excess Cost', 14) || ' | ' ||
                RPAD('Status', 12)
            );
            DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));

            v_item_num := 0;
            OPEN item_detail_cur(cat_rec.CategoryID, p_branch_id);
            LOOP
                FETCH item_detail_cur INTO item_rec;
                EXIT WHEN item_detail_cur%NOTFOUND;

                v_item_num := v_item_num + 1;

                DBMS_OUTPUT.PUT_LINE(
                    RPAD(v_item_num, 5) || ' | ' ||
                    RPAD(SUBSTR(item_rec.ItemName, 1, 33), 35) || ' | ' ||
                    RPAD(item_rec.QuantityOnHand, 8) || ' | ' ||
                    RPAD(item_rec.ReorderLevel, 10) || ' | ' ||
                    LPAD(TO_CHAR(item_rec.MarginPerUnit, '990.00'), 10) || ' | ' ||
                    LPAD(TO_CHAR(item_rec.ReorderCost, '999,999,990.00'), 14) || ' | ' ||
                    LPAD(TO_CHAR(item_rec.SalesAtRisk, '999,999,990.00'), 22) || ' | ' ||
                    LPAD(TO_CHAR(item_rec.ExcessStockCost, '999,999,990.00'), 14) || ' | ' ||
                    item_rec.StockStatus
                );   
            END LOOP;
            CLOSE item_detail_cur;

            IF v_item_num = 0 THEN
                DBMS_OUTPUT.PUT_LINE('No inventory items found for this category and branch.');
            ELSIF v_item_num > 10 THEN
                DBMS_OUTPUT.PUT_LINE('Showing top 10 priority items only. Total items analysed: ' || v_item_num);
            END IF;
            
        END IF;
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));

        -- GRAND TOTAL ACCUMULATION
        v_total_cost := v_total_cost + NVL(kpi_rec.InventoryCost, 0);
        v_total_retail := v_total_retail + NVL(kpi_rec.RetailValue, 0);
        v_total_profit := v_total_profit + NVL(kpi_rec.PotentialProfit, 0);
        v_total_reorder := v_total_reorder + NVL(kpi_rec.ReorderCost, 0);
        v_total_sales_risk := v_total_sales_risk + NVL(kpi_rec.SalesAtRisk, 0);
        v_total_excess_cost := v_total_excess_cost + NVL(kpi_rec.ExcessStockCost, 0);
        v_total_low := v_total_low + NVL(kpi_rec.LowStockCount, 0);
        v_total_over := v_total_over + NVL(kpi_rec.OverStockCount, 0);
        v_total_items := v_total_items + NVL(kpi_rec.ItemCount, 0);

        DBMS_OUTPUT.PUT_LINE(CHR(10));
    END LOOP;
    
    CLOSE cat_cur;

    ------------------------------------------------------------------------------------------------
    -- STEP 4: OVERALL INVENTORY POSITION
    ------------------------------------------------------------------------------------------------
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 151, '='));
    DBMS_OUTPUT.PUT_LINE('OVERALL INVENTORY DECISION SUMMARY');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 151, '='));

    IF v_has_data THEN
        DBMS_OUTPUT.PUT_LINE('Categories Analysed           : ' || v_cat_count);
        DBMS_OUTPUT.PUT_LINE('Total Inventory Items         : ' || v_total_items);
        DBMS_OUTPUT.PUT_LINE('Overall Low Stock Items / Rate: ' || v_total_low || '  (' || TO_CHAR(ROUND(v_total_low / v_total_items * 100, 2), '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Overall OverStock Items / Rate: ' || v_total_over || '  (' || TO_CHAR(ROUND(v_total_over / v_total_items * 100, 2), '990.00') || '%)');
        DBMS_OUTPUT.PUT_LINE('Total Estimated Inventory Cost: ' || FN_FORMAT_RM(v_total_cost));
        DBMS_OUTPUT.PUT_LINE('Total Potential Retail Value  : ' || FN_FORMAT_RM(v_total_retail));
        DBMS_OUTPUT.PUT_LINE('Total Potential Profit        : ' || FN_FORMAT_RM(v_total_profit));
        DBMS_OUTPUT.PUT_LINE('TOTAL REORDER COST            : ' || FN_FORMAT_RM(v_total_reorder));
        DBMS_OUTPUT.PUT_LINE('TOTAL POTENTIAL SALES LOSS    : ' || FN_FORMAT_RM(v_total_sales_risk));
        DBMS_OUTPUT.PUT_LINE('TOTAL EXCESS STOCK COST       : ' || FN_FORMAT_RM(v_total_excess_cost));

        -- FINAL BUSINESS DECISION
        DBMS_OUTPUT.PUT_LINE(CHR(10));
        DBMS_OUTPUT.PUT_LINE('*** FINAL MANAGEMENT DECISION ***');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));

        IF v_total_items > 0 AND v_total_low / v_total_items * 100 >= 30 THEN
            DBMS_OUTPUT.PUT_LINE('PRIORITY LEVEL : CRITICAL');
            DBMS_OUTPUT.PUT_LINE('ACTION         : Increase replenishment activity immediately.');
            DBMS_OUTPUT.PUT_LINE('FOCUS          : Products with highest reorder cost and sales risk.');

        ELSIF v_total_items > 0 AND v_total_over / v_total_items * 100 >= 30 THEN
            DBMS_OUTPUT.PUT_LINE('PRIORITY LEVEL : HIGH - OVERSTOCK');
            DBMS_OUTPUT.PUT_LINE('ACTION         : Reduce purchasing and review excess inventory.');
            DBMS_OUTPUT.PUT_LINE('FOCUS          : Categories with highest excess stock cost.');

        ELSIF v_total_items > 0 AND (v_total_low / v_total_items * 100 >= 10 OR v_total_over / v_total_items * 100 >= 10) THEN
            DBMS_OUTPUT.PUT_LINE('PRIORITY LEVEL : MEDIUM');
            DBMS_OUTPUT.PUT_LINE('ACTION         : Review purchasing and inventory control policies.');
            DBMS_OUTPUT.PUT_LINE('FOCUS          : Categories with significant stock imbalance.');

        ELSE
            DBMS_OUTPUT.PUT_LINE('PRIORITY LEVEL : LOW');
            DBMS_OUTPUT.PUT_LINE('ACTION         : Maintain current inventory policies and monitor trends.');
        END IF;

        -- BRANCH-LEVEL DECISION SUMMARY
        IF v_branch_low_count.COUNT > 0 THEN
            DBMS_OUTPUT.PUT_LINE(CHR(10));
            DBMS_OUTPUT.PUT_LINE('*** BRANCH INVENTORY RISK SUMMARY ***');
            DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));
            DBMS_OUTPUT.PUT_LINE(
                RPAD('Branch', 12) || ' | ' ||
                RPAD('Low Stock', 14) || ' | ' ||
                RPAD('Over Stock', 14) || ' | ' ||
                LPAD('Reorder Cost', 28) || ' | ' ||
                LPAD('Excess Cost', 28) || ' | ' ||
                RPAD('Decision', 20)
            );
            DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));

            v_branch_id := v_branch_low_count.FIRST;

            WHILE v_branch_id IS NOT NULL LOOP
                v_low_count := v_branch_low_count(v_branch_id);
                v_over_count := v_branch_over_count(v_branch_id);
                v_reorder_cost := v_branch_reorder(v_branch_id);
                v_excess_cost := v_branch_excess(v_branch_id);

                IF v_reorder_cost > v_excess_cost AND v_low_count > v_over_count THEN
                    v_recommendation := 'REPLENISH';
                ELSIF v_excess_cost > v_reorder_cost AND v_over_count > v_low_count THEN
                    v_recommendation := 'REDUCE STOCK';
                ELSIF v_low_count > 0 OR v_over_count > 0 THEN
                    v_recommendation := 'REVIEW';
                ELSE
                    v_recommendation := 'HEALTHY';
                END IF;

                DBMS_OUTPUT.PUT_LINE(
                    RPAD(v_branch_id, 12) || ' | ' ||
                    RPAD(v_low_count, 14) || ' | ' ||
                    RPAD(v_over_count, 14) || ' | ' ||
                    LPAD(TO_CHAR(v_reorder_cost, '999,999,990.00'), 28) || ' | ' ||
                    LPAD(TO_CHAR(v_excess_cost, '999,999,990.00'), 28) || ' | ' ||
                    v_recommendation
                );

                v_branch_id := v_branch_low_count.NEXT(v_branch_id);
            END LOOP;
        END IF;

    ELSE
        DBMS_OUTPUT.PUT_LINE('No inventory data found for the selected branch/category scope.');
    END IF;
    DBMS_OUTPUT.PUT_LINE(RPAD('-', 151, '-'));
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 151, '='));
    DBMS_OUTPUT.PUT_LINE('END OF STOCK REPORT');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 151, '='));

EXCEPTION
    WHEN OTHERS THEN
        IF cat_cur%ISOPEN THEN CLOSE cat_cur; END IF;
        IF category_kpi_cur%ISOPEN THEN CLOSE category_kpi_cur; END IF;
        IF branch_summary_cur%ISOPEN THEN CLOSE branch_summary_cur; END IF;
        IF item_detail_cur%ISOPEN THEN CLOSE item_detail_cur; END IF;
        RAISE;
END;
/
exec RPT_STOCK_ANALYSIS

exec RPT_STOCK_ANALYSIS('B001');