SET SERVEROUTPUT ON SIZE UNLIMITED;
SET DEFINE OFF; 

DECLARE
    v_line VARCHAR2(150);
BEGIN
    DBMS_OUTPUT.PUT_LINE('========================================================================================');
    DBMS_OUTPUT.PUT_LINE('  REPORT 1: 5.5-YEAR SUPPLIER RELIABILITY, COST TREND & CONCENTRATION RISK');
    DBMS_OUTPUT.PUT_LINE('========================================================================================');
    
    -- 1.1 Yearly Reliability & Cost Trend (Highlighting 2020 COVID impact)
    DBMS_OUTPUT.PUT_LINE('>> 1.1 Yearly On-Time Delivery Rate & Avg Unit Cost Trend');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE(RPAD('Year', 10) || RPAD('Total POs', 12) || RPAD('Received', 12) || 
                         RPAD('On-Time %', 15) || RPAD('Avg Unit Cost', 15) || RPAD('Total Spend (RM)', 20));
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    
    FOR rec IN (
        SELECT 
            OrderYear,
            COUNT(PurchaseOrderID) AS TotalPOs,
            SUM(CASE WHEN IsOnTime IS NOT NULL THEN 1 ELSE 0 END) AS ReceivedPOs,
            ROUND(SUM(IsOnTime) / NULLIF(SUM(CASE WHEN IsOnTime IS NOT NULL THEN 1 ELSE 0 END), 0) * 100, 2) AS OnTimePct,
            ROUND(AVG(UnitCost), 2) AS AvgUnitCost,
            SUM(LineTotal) AS TotalSpend
        FROM VW_SUPPLIER_PERFORMANCE
        GROUP BY OrderYear
        ORDER BY OrderYear
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(RPAD(rec.OrderYear, 10) || 
                             RPAD(rec.TotalPOs, 12) || 
                             RPAD(NVL(rec.ReceivedPOs, 0), 12) || 
                             RPAD(NVL(TO_CHAR(rec.OnTimePct), 'N/A') || '%', 15) || 
                             RPAD('RM ' || NVL(TO_CHAR(rec.AvgUnitCost), '0.00'), 15) || 
                             RPAD('RM ' || TO_CHAR(rec.TotalSpend, '999,999,990.00'), 20));
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('');
    
    -- 1.2 Supplier Concentration Risk (Top 5 Suppliers by Spend)
    DBMS_OUTPUT.PUT_LINE('>> 1.2 Supplier Concentration Risk (Top 5 by Total Spend)');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE(RPAD('Rank', 6) || RPAD('Supplier Name', 35) || RPAD('Total Spend (RM)', 20) || RPAD('Market Share %', 15));
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    
    FOR rec IN (
        SELECT * FROM (
            SELECT 
                SupplierName,
                SUM(LineTotal) AS TotalSpend,
                ROUND(RATIO_TO_REPORT(SUM(LineTotal)) OVER () * 100, 2) AS MarketSharePct
            FROM VW_SUPPLIER_PERFORMANCE
            GROUP BY SupplierName
            ORDER BY TotalSpend DESC
        ) WHERE ROWNUM <= 5
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 6) || RPAD(rec.SupplierName, 35) || 
                             RPAD('RM ' || TO_CHAR(rec.TotalSpend, '999,999,990.00'), 20) || 
                             RPAD(rec.MarketSharePct || '%', 15));
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('========================================================================================');
END;
/