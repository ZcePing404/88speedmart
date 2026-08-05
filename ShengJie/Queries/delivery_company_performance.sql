SET SERVEROUTPUT ON SIZE UNLIMITED;
SET DEFINE OFF; 

DECLARE
    v_peak_month NUMBER;
BEGIN
    DBMS_OUTPUT.PUT_LINE('========================================================================================');
    DBMS_OUTPUT.PUT_LINE('  REPORT 2: MONTHLY DELIVERY COMPANY PERFORMANCE & CAPACITY UTILIZATION');
    DBMS_OUTPUT.PUT_LINE('========================================================================================');
    
    -- 2.1 Identify the Peak Volume Month across the 5.5 years to analyze capacity strain
    SELECT OrderMonth INTO v_peak_month FROM (
        SELECT OrderMonth, COUNT(DeliveryID) as Vol 
        FROM VW_DELIVERY_PERFORMANCE 
        GROUP BY OrderMonth 
        ORDER BY Vol DESC
    ) WHERE ROWNUM = 1;
    
    DBMS_OUTPUT.PUT_LINE('>> 2.1 Overall Company Performance Summary (5.5 Years)');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE(RPAD('Company Name', 30) || RPAD('Total Vol', 12) || RPAD('Success %', 12) || 
                         RPAD('Avg Delay (Days)', 18) || RPAD('Total Revenue (RM)', 20));
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    
    FOR rec IN (
        SELECT 
            CompanyName,
            COUNT(DeliveryID) AS TotalVol,
            ROUND(SUM(IsSuccess) / COUNT(*) * 100, 2) AS SuccessRate,
            ROUND(AVG(DeliveryDurationDays), 2) AS AvgDelayDays,
            SUM(DeliveryFee) AS TotalRevenue
        FROM VW_DELIVERY_PERFORMANCE
        GROUP BY CompanyName
        ORDER BY TotalVol DESC
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(RPAD(rec.CompanyName, 30) || 
                             RPAD(rec.TotalVol, 12) || 
                             RPAD(rec.SuccessRate || '%', 12) || 
                             RPAD(NVL(TO_CHAR(rec.AvgDelayDays), 'N/A'), 18) || 
                             RPAD('RM ' || TO_CHAR(rec.TotalRevenue, '999,999,990.00'), 20));
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('');
    
    -- 2.2 Peak Month Capacity Strain Analysis
    DBMS_OUTPUT.PUT_LINE('>> 2.2 Capacity Strain Analysis During Peak Month (Month: ' || v_peak_month || ')');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE('Identifying companies that struggled (Success Rate < 85% OR Avg Delay > 1.5 Days)');
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    DBMS_OUTPUT.PUT_LINE(RPAD('Company Name', 30) || RPAD('Volume', 10) || RPAD('Success %', 12) || RPAD('Avg Delay', 12) || RPAD('Status', 20));
    DBMS_OUTPUT.PUT_LINE('----------------------------------------------------------------------------------------');
    
    FOR rec IN (
        SELECT 
            CompanyName,
            COUNT(DeliveryID) AS Vol,
            ROUND(SUM(IsSuccess) / COUNT(*) * 100, 2) AS SuccessRate,
            ROUND(AVG(DeliveryDurationDays), 2) AS AvgDelayDays
        FROM VW_DELIVERY_PERFORMANCE
        WHERE OrderMonth = v_peak_month
        GROUP BY CompanyName
        HAVING SUM(IsSuccess) / COUNT(*) < 0.85 OR AVG(DeliveryDurationDays) > 1.5
        ORDER BY SuccessRate ASC
    ) LOOP
        DBMS_OUTPUT.PUT_LINE(RPAD(rec.CompanyName, 30) || 
                             RPAD(rec.Vol, 10) || 
                             RPAD(rec.SuccessRate || '%', 12) || 
                             RPAD(NVL(TO_CHAR(rec.AvgDelayDays), 'N/A'), 12) || 
                             RPAD('*** STRUGGLING ***', 20));
    END LOOP;
    
    DBMS_OUTPUT.PUT_LINE('========================================================================================');
END;
/