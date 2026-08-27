SET SERVEROUTPUT ON SIZE UNLIMITED;
SET SQLBLANKLINES ON;
SET DEFINE OFF;
SET VERIFY OFF;
SET LINESIZE 260
SET PAGESIZE 100


CREATE OR REPLACE PROCEDURE SP_RPT_SUPPLIER_ANNUAL_SUMMARY (
    p_supplier_status IN VARCHAR2 DEFAULT 'ALL',
    p_start_year      IN NUMBER   DEFAULT 2020,
    p_start_month     IN NUMBER   DEFAULT 1,
    p_end_year        IN NUMBER   DEFAULT 2026,
    p_end_month       IN NUMBER   DEFAULT 6
) AS

    v_start_ym NUMBER := p_start_year  * 100 + p_start_month;
    v_end_ym   NUMBER := p_end_year    * 100 + p_end_month;

    v_valid    BOOLEAN := TRUE;
	
    v_grand_po      NUMBER := 0;
    v_grand_amt     NUMBER := 0;
    v_grand_items   NUMBER := 0;
    v_grand_qty     NUMBER := 0;

    v_year_po       NUMBER;
    v_year_amt      NUMBER;
    v_year_received NUMBER; 
    v_year_ontime   NUMBER;
    v_year_items    NUMBER;
    v_year_qty      NUMBER;

    v_line          VARCHAR2(300);
    v_month_name    VARCHAR2(20);
	
    CURSOR c_suppliers IS
        SELECT DISTINCT SupplierID, SupplierName, SupplierStatus
        FROM   VW_SUPPLIER_MONTHLY_PERFORMANCE
        WHERE  (p_supplier_status = 'ALL'
                OR SupplierStatus = UPPER(p_supplier_status))
        ORDER BY SupplierName;

    CURSOR c_years(p_sid VARCHAR2) IS
        SELECT DISTINCT OrderYear
        FROM   VW_SUPPLIER_MONTHLY_PERFORMANCE
        WHERE  SupplierID = p_sid
          AND  (OrderYear * 100 + OrderMonth) BETWEEN v_start_ym AND v_end_ym
        ORDER BY OrderYear;

    CURSOR c_months(p_sid VARCHAR2, p_yr NUMBER) IS
        SELECT OrderMonth,
               POCount,
               TotalAmount,
               ReceivedPOCount,
               OnTimePOCount,
               AvgLeadTimeVariance,
               DistinctItemsSupplied,
               TotalQtyReceived
        FROM   VW_SUPPLIER_MONTHLY_PERFORMANCE
        WHERE  SupplierID = p_sid
          AND  OrderYear   = p_yr
          AND  (OrderYear * 100 + OrderMonth) BETWEEN v_start_ym AND v_end_ym
        ORDER BY OrderMonth;

    FUNCTION fn_month(p_m NUMBER) RETURN VARCHAR2 IS
    BEGIN
        RETURN TO_CHAR(TO_DATE(LPAD(p_m, 2, '0'), 'MM'), 'FMMonth');
    END;

BEGIN

    IF p_start_month < 1 OR p_start_month > 12
       OR p_end_month < 1 OR p_end_month > 12 THEN
        RAISE_APPLICATION_ERROR(-20001,
            'Month values must be between 1 and 12.');
    END IF;

    IF v_start_ym > v_end_ym THEN
        RAISE_APPLICATION_ERROR(-20002,
            'Start period cannot be after end period.');
    END IF;

    IF UPPER(p_supplier_status) NOT IN ('ALL', 'ACTIVE', 'INACTIVE') THEN
        RAISE_APPLICATION_ERROR(-20003,
            'Supplier status must be ALL, ACTIVE, or INACTIVE.');
    END IF;

    DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));
    DBMS_OUTPUT.PUT_LINE(LPAD('SUPPLIER ANNUAL PERFORMANCE SUMMARY', 95));
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));
    DBMS_OUTPUT.PUT_LINE('  Report Period   : '
        || fn_month(p_start_month) || ' ' || p_start_year
        || '  to  '
        || fn_month(p_end_month) || ' ' || p_end_year);
    DBMS_OUTPUT.PUT_LINE('  Supplier Filter : ' || UPPER(p_supplier_status));
    DBMS_OUTPUT.PUT_LINE('  Focus           : Items Supplied & Procurement Expenditure');
    DBMS_OUTPUT.PUT_LINE('  Note            : CANCELLED POs are excluded from all metrics');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));
    DBMS_OUTPUT.PUT_LINE(' ');

    FOR r_sup IN c_suppliers LOOP

        v_grand_po    := 0;
        v_grand_amt   := 0;
        v_grand_items := 0;
        v_grand_qty   := 0;

        DBMS_OUTPUT.PUT_LINE(RPAD('-', 95, '-'));
        DBMS_OUTPUT.PUT_LINE('  SUPPLIER : ' || r_sup.SupplierName
            || '  [' || r_sup.SupplierStatus || ']  (' || r_sup.SupplierID || ')');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 95, '-'));

        DECLARE
            v_has_data NUMBER := 0;
        BEGIN
            SELECT COUNT(*)
            INTO   v_has_data
            FROM   VW_SUPPLIER_MONTHLY_PERFORMANCE
            WHERE  SupplierID = r_sup.SupplierID
              AND  (OrderYear * 100 + OrderMonth) BETWEEN v_start_ym AND v_end_ym;

            IF v_has_data = 0 THEN
                DBMS_OUTPUT.PUT_LINE('  >> No purchase orders in this period.');
                DBMS_OUTPUT.PUT_LINE(' ');
                GOTO next_supplier;
            END IF;
        END;


        FOR r_yr IN c_years(r_sup.SupplierID) LOOP

            v_year_po       := 0;
            v_year_amt      := 0;
            v_year_received := 0;
            v_year_ontime   := 0;
            v_year_items    := 0;
            v_year_qty      := 0;

            DBMS_OUTPUT.PUT_LINE(' ');
            DBMS_OUTPUT.PUT_LINE('  Year ' || r_yr.OrderYear);
            DBMS_OUTPUT.PUT_LINE('  ' || RPAD('-', 91, '-'));


            v_line := '  '
                || RPAD('Month', 14)
                || LPAD('POs', 6)
                || LPAD('Expenditure', 16)
                || LPAD('On-Time%', 10)
                || LPAD('Variance', 10)
                || LPAD('Items', 7)
                || LPAD('Qty Rcvd', 10);
            DBMS_OUTPUT.PUT_LINE(v_line);
            DBMS_OUTPUT.PUT_LINE('  ' || RPAD('-', 91, '-'));


            FOR r_m IN c_months(r_sup.SupplierID, r_yr.OrderYear) LOOP

                v_month_name := fn_month(r_m.OrderMonth);

                v_line := '  '
                    || RPAD(v_month_name, 14)
                    || LPAD(r_m.POCount, 6)
                    || LPAD(TO_CHAR(r_m.TotalAmount, '999,990.00'), 16);


                IF r_m.ReceivedPOCount > 0 THEN
                    v_line := v_line
                        || LPAD(TO_CHAR(
                             ROUND(r_m.OnTimePOCount / r_m.ReceivedPOCount * 100, 1),
                             '990.0') || '%', 10);
                ELSE
                    v_line := v_line || LPAD('N/A', 10);
                END IF;


                IF r_m.AvgLeadTimeVariance IS NOT NULL THEN
                    v_line := v_line
                        || LPAD(TO_CHAR(r_m.AvgLeadTimeVariance, '990.00'), 10);
                ELSE
                    v_line := v_line || LPAD('N/A', 10);
                END IF;

                v_line := v_line
                    || LPAD(r_m.DistinctItemsSupplied, 7)
                    || LPAD(TO_CHAR(r_m.TotalQtyReceived, '99,999'), 10);

                DBMS_OUTPUT.PUT_LINE(v_line);


                v_year_po       := v_year_po       + r_m.POCount;
                v_year_amt      := v_year_amt      + r_m.TotalAmount;
                v_year_received := v_year_received + r_m.ReceivedPOCount;
                v_year_ontime   := v_year_ontime   + r_m.OnTimePOCount;
                v_year_items    := v_year_items    + r_m.DistinctItemsSupplied;
                v_year_qty      := v_year_qty      + r_m.TotalQtyReceived;

            END LOOP;

            DBMS_OUTPUT.PUT_LINE('  ' || RPAD('-', 91, '-'));

            v_line := '  ' || RPAD('Year Total', 14)
                || LPAD(v_year_po, 6)
                || LPAD(TO_CHAR(v_year_amt, '999,990.00'), 16);

            IF v_year_received > 0 THEN
                v_line := v_line
                    || LPAD(TO_CHAR(
                         ROUND(v_year_ontime / v_year_received * 100, 1),
                         '990.0') || '%', 10);
            ELSE
                v_line := v_line || LPAD('N/A', 10);
            END IF;

            v_line := v_line
                || LPAD(' ', 10) 
                || LPAD(v_year_items, 7)
                || LPAD(TO_CHAR(v_year_qty, '99,999'), 10);

            DBMS_OUTPUT.PUT_LINE(v_line);


            v_grand_po    := v_grand_po    + v_year_po;
            v_grand_amt   := v_grand_amt   + v_year_amt;
            v_grand_items := v_grand_items + v_year_items;
            v_grand_qty   := v_grand_qty   + v_year_qty;

        END LOOP; 


        DBMS_OUTPUT.PUT_LINE(' ');
        DBMS_OUTPUT.PUT_LINE('  >> Supplier Grand Total:  '
            || v_grand_po || ' POs  |  RM '
            || TO_CHAR(v_grand_amt, '999,999,990.00')
            || '  |  ' || v_grand_items || ' item-months'
            || '  |  ' || TO_CHAR(v_grand_qty, '999,999') || ' units received');
        DBMS_OUTPUT.PUT_LINE(' ');

        <<next_supplier>>
        NULL;

    END LOOP; 

    DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));
    DBMS_OUTPUT.PUT_LINE('  END OF REPORT');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 95, '='));

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR: ' || SQLERRM);
        RAISE;
END SP_RPT_SUPPLIER_ANNUAL_SUMMARY;
/

SHOW ERRORS PROCEDURE SP_RPT_SUPPLIER_ANNUAL_SUMMARY;


EXEC SP_RPT_SUPPLIER_ANNUAL_SUMMARY;


BEGIN
	SP_RPT_SUPPLIER_ANNUAL_SUMMARY(
		p_supplier_status => 'ACTIVE',
		p_start_year      => 2021,
		p_start_month     => 3,
		p_end_year        => 2023,
		p_end_month       => 2
	);
END;
/


BEGIN
	SP_RPT_SUPPLIER_ANNUAL_SUMMARY(
		p_supplier_status => 'INACTIVE',
		p_start_year      => 2020,
		p_start_month     => 1,
		p_end_year        => 2026,
		p_end_month       => 6
	);
END;
/

BEGIN
	SP_RPT_SUPPLIER_ANNUAL_SUMMARY(
		p_supplier_status => 'ALL',
		p_start_year      => 2023,
		p_start_month     => 1,
		p_end_year        => 2023,
		p_end_month       => 12
	);
END;
/	


BEGIN
	SP_RPT_SUPPLIER_ANNUAL_SUMMARY(
		p_start_year  => 2025,
		p_start_month => 1,
		p_end_year    => 2025,
		p_end_month   => 3
	);
END;
/


CREATE OR REPLACE PROCEDURE SP_RPT_DELIVERY_MONTHLY_VOLUME (
    p_company_id IN VARCHAR2  DEFAULT NULL,
    p_year       IN NUMBER    DEFAULT NULL,
    p_month      IN NUMBER    DEFAULT NULL
) AS
	

    v_comp_total_count   NUMBER;
    v_comp_total_rev     NUMBER;
    v_comp_del_count     NUMBER;
    v_comp_del_hours_sum NUMBER;
    v_comp_del_hours     NUMBER;
    v_has_records        BOOLEAN;

    v_grand_count        NUMBER := 0;
    v_grand_rev          NUMBER := 0;

    v_line               VARCHAR2(300);


    CURSOR c_companies IS
        SELECT dc.DeliveryCompanyID,
               dc.CompanyName,
               dc.Status AS CompanyStatus
        FROM   Delivery_Companies dc
        WHERE  (p_company_id IS NULL OR dc.DeliveryCompanyID = p_company_id)
        ORDER BY dc.CompanyName;

    CURSOR c_status(p_cid VARCHAR2) IS
        SELECT
            v.Status,
            COUNT(v.DeliveryID)                       AS DeliveryCount,
            SUM(CASE WHEN v.Status = 'DELIVERED'
                     THEN v.DeliveryFee ELSE 0 END)   AS TotalRevenue,
            ROUND(AVG(CASE
                WHEN v.Status = 'DELIVERED'
                     AND v.DeliveryDurationDays IS NOT NULL
                THEN v.DeliveryDurationDays * 24
            END), 1)                                  AS AvgDeliveryHours
        FROM VW_DELIVERY_PERFORMANCE v
        WHERE v.DeliveryCompanyID = p_cid
          AND (p_year  IS NULL OR v.OrderYear  = p_year)
          AND (p_month IS NULL OR v.OrderMonth = p_month)
        GROUP BY v.Status
        ORDER BY
            CASE v.Status
                WHEN 'DELIVERED'  THEN 1
                WHEN 'PICKED_UP'  THEN 2
                WHEN 'PENDING'    THEN 3
                WHEN 'FAILED'     THEN 4
            END;
			
BEGIN
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 80, '='));
    DBMS_OUTPUT.PUT_LINE(LPAD('DELIVERY COMPANY MONTHLY VOLUME & REVENUE', 80));
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 80, '='));

    IF p_company_id IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('  Company Filter : All Companies (ACTIVE + INACTIVE)');
    ELSE
        DBMS_OUTPUT.PUT_LINE('  Company Filter : ' || p_company_id);
    END IF;

    IF p_year IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('  Year Filter    : All Years (2020 - 2026)');
    ELSE
        DBMS_OUTPUT.PUT_LINE('  Year Filter    : ' || p_year);
    END IF;

    IF p_month IS NULL THEN
        DBMS_OUTPUT.PUT_LINE('  Month Filter   : All Months');
    ELSE
        DBMS_OUTPUT.PUT_LINE('  Month Filter   : '
            || TO_CHAR(TO_DATE(LPAD(p_month, 2, '0'), 'MM'), 'FMMonth'));
    END IF;

    DBMS_OUTPUT.PUT_LINE('  Focus          : Volume, Revenue (Delivered), Duration');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 80, '='));
    DBMS_OUTPUT.PUT_LINE(' ');

    FOR r_comp IN c_companies LOOP

        v_comp_total_count   := 0;
        v_comp_total_rev     := 0;
        v_comp_del_count     := 0;
        v_comp_del_hours_sum := 0;
        v_has_records        := FALSE;

        DBMS_OUTPUT.PUT_LINE(RPAD('-', 80, '-'));
        DBMS_OUTPUT.PUT_LINE('  COMPANY : ' || r_comp.CompanyName
            || '  [' || r_comp.CompanyStatus || ']  ('
            || r_comp.DeliveryCompanyID || ')');
        DBMS_OUTPUT.PUT_LINE(RPAD('-', 80, '-'));


        v_line := '  '
            || RPAD('Status', 14)
            || LPAD('Deliveries', 12)
            || LPAD('Revenue (RM)', 15)
            || LPAD('Avg Hrs', 10);
        DBMS_OUTPUT.PUT_LINE(v_line);
        DBMS_OUTPUT.PUT_LINE('  ' || RPAD('-', 76, '-'));

        FOR r_st IN c_status(r_comp.DeliveryCompanyID) LOOP

            v_has_records := TRUE;

            v_line := '  ' || RPAD(r_st.Status, 14)
                || LPAD(TO_CHAR(r_st.DeliveryCount, '99,999'), 12);


            IF r_st.Status = 'DELIVERED' THEN
                v_line := v_line
                    || LPAD(TO_CHAR(r_st.TotalRevenue, '999,990.00'), 15);
            ELSE
                v_line := v_line || LPAD('-', 15);
            END IF;


            IF r_st.Status = 'DELIVERED' AND r_st.AvgDeliveryHours IS NOT NULL THEN
                v_line := v_line
                    || LPAD(TO_CHAR(r_st.AvgDeliveryHours, '9,990.0'), 10);
            ELSE
                v_line := v_line || LPAD('-', 10);
            END IF;

            DBMS_OUTPUT.PUT_LINE(v_line);


            v_comp_total_count := v_comp_total_count + r_st.DeliveryCount;

            IF r_st.Status = 'DELIVERED' THEN
                v_comp_total_rev := v_comp_total_rev + r_st.TotalRevenue;
                v_comp_del_count := v_comp_del_count + r_st.DeliveryCount;
                IF r_st.AvgDeliveryHours IS NOT NULL THEN
                    v_comp_del_hours_sum := v_comp_del_hours_sum
                        + (r_st.AvgDeliveryHours * r_st.DeliveryCount);
                END IF;
            END IF;

        END LOOP;


        IF NOT v_has_records THEN
            DBMS_OUTPUT.PUT_LINE('  >> No delivery records in the selected period.');
            DBMS_OUTPUT.PUT_LINE(' ');

            GOTO next_company;
        END IF;

        DBMS_OUTPUT.PUT_LINE('  ' || RPAD('-', 76, '-'));

        v_line := '  ' || RPAD('TOTAL', 14)
            || LPAD(TO_CHAR(v_comp_total_count, '99,999'), 12)
            || LPAD(TO_CHAR(v_comp_total_rev, '999,990.00'), 15);

        IF v_comp_del_count > 0 AND v_comp_del_hours_sum > 0 THEN
            v_comp_del_hours := ROUND(v_comp_del_hours_sum / v_comp_del_count, 1);
            v_line := v_line
                || LPAD(TO_CHAR(v_comp_del_hours, '9,990.0'), 10);
        ELSE
            v_line := v_line || LPAD('-', 10);
        END IF;

        DBMS_OUTPUT.PUT_LINE(v_line);
        DBMS_OUTPUT.PUT_LINE(' ');


        v_grand_count := v_grand_count + v_comp_total_count;
        v_grand_rev   := v_grand_rev   + v_comp_total_rev;
		
		<<next_company>>
        NULL;

    END LOOP; 

    DBMS_OUTPUT.PUT_LINE(RPAD('=', 80, '='));
    DBMS_OUTPUT.PUT_LINE('  GRAND TOTAL : '
        || TO_CHAR(v_grand_count, '99,999') || ' deliveries  |  RM '
        || TO_CHAR(v_grand_rev, '999,999,990.00') || ' revenue');
    DBMS_OUTPUT.PUT_LINE(' ');
    DBMS_OUTPUT.PUT_LINE('  Note: Revenue reflects DELIVERED orders only.');
    DBMS_OUTPUT.PUT_LINE('  Avg Hrs = average hours from Scheduled to Delivered.');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 80, '='));
    DBMS_OUTPUT.PUT_LINE('  END OF REPORT');
    DBMS_OUTPUT.PUT_LINE(RPAD('=', 80, '='));

EXCEPTION
    WHEN OTHERS THEN
        DBMS_OUTPUT.PUT_LINE('ERROR in SP_RPT_DELIVERY_MONTHLY_VOLUME: ' || SQLERRM);
        RAISE;
END SP_RPT_DELIVERY_MONTHLY_VOLUME;
/

SHOW ERRORS PROCEDURE SP_RPT_DELIVERY_MONTHLY_VOLUME;


EXEC SP_RPT_DELIVERY_MONTHLY_VOLUME;


EXEC SP_RPT_DELIVERY_MONTHLY_VOLUME(p_company_id => 'DC010');


BEGIN
	SP_RPT_DELIVERY_MONTHLY_VOLUME(
		p_company_id => 'DC003',
		p_year       => 2024
	);
END;
/


BEGIN
	SP_RPT_DELIVERY_MONTHLY_VOLUME(
		p_year  => 2023,
		p_month => 12
	);
END;
/


BEGIN
	SP_RPT_DELIVERY_MONTHLY_VOLUME(
		p_company_id => 'DC005',
		p_year       => 2025,
		p_month      => 6
	);
END;
/
