SET SERVEROUTPUT ON SIZE UNLIMITED
SET ECHO OFF

PROMPT ============================================================
PROMPT 07 - ON-DEMAND REPORT PROCEDURES WITH NESTED CURSORS
PROMPT ============================================================


-- =================================================================
-- REPORT 1: Voucher performance by branch.
-- Nested cursor design:
--   Outer cursor = voucher summary
--   Inner cursor = branch details for the current voucher
-- =================================================================
CREATE OR REPLACE PROCEDURE PR_RPT_VOUCHER_PERFORMANCE (
    p_start_date IN DATE,
    p_end_date   IN DATE
) AS

    CURSOR c_vouchers IS
        SELECT
            VoucherID,
            VoucherName,
            COUNT(*) AS OrdersUsed,
            SUM(SubtotalAmount) AS GrossSales,
            SUM(VoucherDiscountAmount) AS DiscountGiven,
            SUM(GrandTotal) AS NetSales
        FROM VW_VOUCHER_ORDER_DETAILS
        WHERE OrderDateTime >= p_start_date
          AND OrderDateTime < p_end_date + 1
          AND PaymentStatus = 'PAID'
          AND OrderStatus <> 'CANCELLED'
        GROUP BY
            VoucherID,
            VoucherName
        ORDER BY
            SUM(GrandTotal) DESC;


    CURSOR c_branches (
        cp_voucher_id Vouchers.VoucherID%TYPE
    ) IS
        SELECT
            BranchID,
            BranchName,
            COUNT(*) AS Uses,
            SUM(GrandTotal) AS NetSales,
            SUM(VoucherDiscountAmount) AS DiscountGiven
        FROM VW_VOUCHER_ORDER_DETAILS
        WHERE VoucherID = cp_voucher_id
          AND OrderDateTime >= p_start_date
          AND OrderDateTime < p_end_date + 1
          AND PaymentStatus = 'PAID'
          AND OrderStatus <> 'CANCELLED'
        GROUP BY
            BranchID,
            BranchName
        ORDER BY
            SUM(GrandTotal) DESC;


    v_found BOOLEAN := FALSE;


    v_total_vouchers   NUMBER := 0;
    v_total_uses       NUMBER := 0;
    v_total_gross      NUMBER := 0;
    v_total_discount   NUMBER := 0;
    v_total_net_sales  NUMBER := 0;


BEGIN

    IF p_start_date IS NULL OR p_end_date IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Report dates cannot be NULL.'
        );
    END IF;


    IF p_end_date < p_start_date THEN
        RAISE_APPLICATION_ERROR(
            -20042,
            'End date cannot be earlier than start date.'
        );
    END IF;

    DBMS_OUTPUT.PUT_LINE(
        RPAD('=', 90, '=')
    );

    DBMS_OUTPUT.PUT_LINE(
        'VOUCHER PERFORMANCE BY BRANCH REPORT'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Period: ' ||
        TO_CHAR(p_start_date, 'DD-MON-YYYY') ||
        ' to ' ||
        TO_CHAR(p_end_date, 'DD-MON-YYYY')
    );

    DBMS_OUTPUT.PUT_LINE(
        RPAD('=', 90, '=')
    );


    FOR v IN c_vouchers LOOP

        v_found := TRUE;


        -- Count how many vouchers are displayed
        v_total_vouchers :=
            v_total_vouchers + 1;


        -- Add this voucher's values to the report totals
        v_total_uses :=
            v_total_uses + v.OrdersUsed;

        v_total_gross :=
            v_total_gross + NVL(v.GrossSales, 0);

        v_total_discount :=
            v_total_discount + NVL(v.DiscountGiven, 0);

        v_total_net_sales :=
            v_total_net_sales + NVL(v.NetSales, 0);


        DBMS_OUTPUT.PUT_LINE(
            CHR(10) ||
            'Voucher: ' ||
            v.VoucherID ||
            ' - ' ||
            v.VoucherName
        );


        DBMS_OUTPUT.PUT_LINE(
            'Overall Uses: ' ||
            v.OrdersUsed ||

            ' | Gross Sales: ' ||
            FN_FORMAT_RM(v.GrossSales) ||

            ' | Discount: ' ||
            FN_FORMAT_RM(v.DiscountGiven) ||

            ' | Net Sales: ' ||
            FN_FORMAT_RM(v.NetSales)
        );


        DBMS_OUTPUT.PUT_LINE(
            RPAD('-', 90, '-')
        );


        DBMS_OUTPUT.PUT_LINE(
            RPAD('Branch', 32) ||
            LPAD('Uses', 10) ||
            LPAD('Net Sales', 22) ||
            LPAD('Discount', 22)
        );


        DBMS_OUTPUT.PUT_LINE(
            RPAD('-', 90, '-')
        );


        FOR b IN c_branches(v.VoucherID) LOOP

            DBMS_OUTPUT.PUT_LINE(

                RPAD(
                    SUBSTR(b.BranchName, 1, 30),
                    32
                ) ||

                LPAD(
                    TO_CHAR(b.Uses),
                    10
                ) ||

                LPAD(
                    FN_FORMAT_RM(b.NetSales),
                    22
                ) ||

                LPAD(
                    FN_FORMAT_RM(b.DiscountGiven),
                    22
                )

            );

        END LOOP;

    END LOOP;

    IF v_found THEN

        DBMS_OUTPUT.PUT_LINE(
            CHR(10) ||
            RPAD('=', 90, '=')
        );

        DBMS_OUTPUT.PUT_LINE(
            'OVERALL REPORT SUMMARY'
        );

        DBMS_OUTPUT.PUT_LINE(
            RPAD('-', 90, '-')
        );


        DBMS_OUTPUT.PUT_LINE(
            'Total Vouchers Displayed : ' ||
            v_total_vouchers
        );


        DBMS_OUTPUT.PUT_LINE(
            'Total Voucher Uses       : ' ||
            v_total_uses
        );


        DBMS_OUTPUT.PUT_LINE(
            'Total Gross Sales        : ' ||
            FN_FORMAT_RM(v_total_gross)
        );


        DBMS_OUTPUT.PUT_LINE(
            'Total Discount Given     : ' ||
            FN_FORMAT_RM(v_total_discount)
        );


        DBMS_OUTPUT.PUT_LINE(
            'Total Net Sales          : ' ||
            FN_FORMAT_RM(v_total_net_sales)
        );


        DBMS_OUTPUT.PUT_LINE(
            RPAD('=', 90, '=')
        );

    ELSE

        DBMS_OUTPUT.PUT_LINE(
            'No voucher usage found for this period.'
        );

    END IF;

END;
/

SHOW ERRORS PROCEDURE PR_RPT_VOUCHER_PERFORMANCE;


-- =================================================================
-- REPORT 2: Return request analysis.
-- Nested cursor design:
--   Outer cursor = summary by return reason
--   Inner cursor = individual return-request details for that reason
-- Optional p_branch_id makes this an on-demand branch report.
-- =================================================================
CREATE OR REPLACE PROCEDURE PR_RPT_RETURN_ANALYSIS (
    p_start_date IN DATE,
    p_end_date   IN DATE,
    p_branch_id  IN Branches.BranchID%TYPE DEFAULT NULL
) AS

    CURSOR c_reasons IS
        SELECT
            rr.ReturnReason,
            COUNT(*) AS RequestCount,
            SUM(rr.QuantityReturned) AS ReturnedQty,

            SUM(
                CASE
                    WHEN rr.ResolutionType = 'REFUND'
                     AND rr.Status = 'COMPLETED'
                    THEN NVL(rr.RefundAmount, 0)
                    ELSE 0
                END
            ) AS RefundTotal

        FROM Return_Requests rr

        JOIN Orders o
          ON o.OrderID = rr.OrderID

        WHERE rr.RequestDate >= p_start_date
          AND rr.RequestDate < p_end_date + 1
          AND (
                p_branch_id IS NULL
                OR o.BranchID = p_branch_id
              )

        GROUP BY rr.ReturnReason

        ORDER BY
            COUNT(*) DESC,
            rr.ReturnReason;


    CURSOR c_details (
        cp_reason Return_Requests.ReturnReason%TYPE
    ) IS

        SELECT
            rr.ReturnID,
            rr.RequestDate,
            b.BranchName,
            i.ItemName,
            rr.QuantityReturned,
            rr.Status,
            rr.ResolutionType,
            NVL(rr.RefundAmount, 0) AS RefundAmount

        FROM Return_Requests rr

        JOIN Orders o
          ON o.OrderID = rr.OrderID

        JOIN Branches b
          ON b.BranchID = o.BranchID

        JOIN Items i
          ON i.ItemID = rr.ItemID

        WHERE rr.ReturnReason = cp_reason
          AND rr.RequestDate >= p_start_date
          AND rr.RequestDate < p_end_date + 1
          AND (
                p_branch_id IS NULL
                OR o.BranchID = p_branch_id
              )

        ORDER BY
            rr.RequestDate,
            rr.ReturnID;


    v_branch_name Branches.BranchName%TYPE;
    v_found       BOOLEAN := FALSE;

BEGIN

    -- Validate report dates
    IF p_start_date IS NULL OR p_end_date IS NULL THEN
        RAISE_APPLICATION_ERROR(
            -20051,
            'Report dates cannot be NULL.'
        );
    END IF;


    IF p_end_date < p_start_date THEN
        RAISE_APPLICATION_ERROR(
            -20052,
            'End date cannot be earlier than start date.'
        );
    END IF;


    -- Validate optional branch
    IF p_branch_id IS NOT NULL THEN

        BEGIN

            SELECT BranchName
            INTO v_branch_name
            FROM Branches
            WHERE BranchID = p_branch_id;

        EXCEPTION

            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(
                    -20053,
                    'Branch ' ||
                    p_branch_id ||
                    ' does not exist.'
                );

        END;

    ELSE

        v_branch_name := 'ALL BRANCHES';

    END IF;


    -- Report heading
    DBMS_OUTPUT.PUT_LINE(
        RPAD('=', 130, '=')
    );

    DBMS_OUTPUT.PUT_LINE(
        'RETURN REQUEST ANALYSIS REPORT'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Branch: ' ||
        v_branch_name
    );

    DBMS_OUTPUT.PUT_LINE(
        'Period: ' ||
        TO_CHAR(p_start_date, 'DD-MON-YYYY') ||
        ' to ' ||
        TO_CHAR(p_end_date, 'DD-MON-YYYY')
    );

    DBMS_OUTPUT.PUT_LINE(
        RPAD('=', 130, '=')
    );


    -- Outer cursor: summary by return reason
    FOR r IN c_reasons LOOP

        v_found := TRUE;


        DBMS_OUTPUT.PUT_LINE(
            CHR(10) ||
            'RETURN REASON: ' ||
            r.ReturnReason
        );


        -- FN_FORMAT_RM is used here for refund total
        DBMS_OUTPUT.PUT_LINE(
            'Summary -> Requests: ' ||
            r.RequestCount ||

            ' | Quantity: ' ||
            r.ReturnedQty ||

            ' | Refund: ' ||
            FN_FORMAT_RM(r.RefundTotal)
        );


        DBMS_OUTPUT.PUT_LINE(
            RPAD('-', 130, '-')
        );


        DBMS_OUTPUT.PUT_LINE(
            RPAD('Return ID', 12) ||
            RPAD('Date', 13) ||
            RPAD('Branch', 24) ||
            RPAD('Item', 30) ||
            LPAD('Qty', 6) || '  ' ||
            RPAD('Status', 12) ||
            RPAD('Resolution', 13) ||
            LPAD('Refund', 15)
        );


        DBMS_OUTPUT.PUT_LINE(
            RPAD('-', 130, '-')
        );


        -- Inner cursor: detailed requests for current reason
        FOR d IN c_details(r.ReturnReason) LOOP

            DBMS_OUTPUT.PUT_LINE(

                RPAD(
                    d.ReturnID,
                    12
                ) ||

                RPAD(
                    TO_CHAR(
                        d.RequestDate,
                        'DD-MON-YYYY'
                    ),
                    13
                ) ||

                RPAD(
                    SUBSTR(
                        d.BranchName,
                        1,
                        22
                    ),
                    24
                ) ||

                RPAD(
                    SUBSTR(
                        d.ItemName,
                        1,
                        28
                    ),
                    30
                ) ||

                LPAD(
                    TO_CHAR(
                        d.QuantityReturned
                    ),
                    6
                ) ||

                '  ' ||

                RPAD(
                    d.Status,
                    12
                ) ||

                RPAD(
                    NVL(
                        d.ResolutionType,
                        '-'
                    ),
                    13
                ) ||

                LPAD(
                    FN_FORMAT_RM(
                        d.RefundAmount
                    ),
                    15
                )

            );

        END LOOP;

    END LOOP;


    IF NOT v_found THEN
        DBMS_OUTPUT.PUT_LINE(
            'No return requests found for this selection.'
        );
    END IF;


    DBMS_OUTPUT.PUT_LINE(
        CHR(10) ||
        RPAD('=', 130, '=')
    );

END;
/


SHOW ERRORS PROCEDURE PR_RPT_VOUCHER_PERFORMANCE
SHOW ERRORS PROCEDURE PR_RPT_RETURN_ANALYSIS