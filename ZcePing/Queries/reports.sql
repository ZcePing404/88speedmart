SET SERVEROUTPUT ON SIZE UNLIMITED

-- ============================================================
-- REPORT 1
-- MEMBER POINT TRANSACTION STATEMENT
--
-- Type:
--   Detail + On-Demand report
--
-- Parameters:
--   Member ID, date range, rows per page
--
-- Cursor:
--   Outer member cursor
--      -> nested transaction cursor
--
-- Pagination:
--   Automatically starts a new logical page after the selected
--   number of transaction rows and repeats the page header.
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_MEMBER_POINT_STATEMENT (
    p_member_id      IN Member_Profiles.MemberID%TYPE,
    p_start_date     IN DATE,
    p_end_date       IN DATE,
    p_rows_per_page  IN PLS_INTEGER DEFAULT 18
)
IS
    CURSOR c_member IS
        SELECT
            v.MemberID,
            v.CustomerName,
            v.TierName,
            v.MemberStatus
        FROM VW_ZP_MEMBER_PROFILE v
        WHERE v.MemberID = p_member_id;

    CURSOR c_transactions (
        cp_member_id Member_Profiles.MemberID%TYPE
    ) IS
        SELECT
            pt.TransactionDate,
            pt.TransactionType,
            pt.Points,
            pt.OrderID,
            pt.VoucherID,
            pt.Remarks
        FROM Point_Transactions pt
        WHERE pt.MemberID = cp_member_id
          AND pt.TransactionDate >= TRUNC(p_start_date)
          AND pt.TransactionDate <  TRUNC(p_end_date) + 1
        ORDER BY
            pt.TransactionDate,
            pt.PointTransactionID;

    v_found       BOOLEAN := FALSE;
    v_earned      NUMBER := 0;
    v_redeemed    NUMBER := 0;
    v_refund      NUMBER := 0;
    v_adjust      NUMBER := 0;
    v_expired     NUMBER := 0;
    v_txn_count   NUMBER := 0;
    v_page        PLS_INTEGER := 0;
    v_page_rows   PLS_INTEGER := 0;

    PROCEDURE print_page_header (
        p_member_name IN VARCHAR2,
        p_tier_name   IN VARCHAR2,
        p_status      IN VARCHAR2
    )
    IS
    BEGIN
        v_page := v_page + 1;
        v_page_rows := 0;

        DBMS_OUTPUT.PUT_LINE('');
        DBMS_OUTPUT.PUT_LINE(
            '============================================================================'
        );
        DBMS_OUTPUT.PUT_LINE(
            '                     MEMBER POINT TRANSACTION STATEMENT'
        );
        DBMS_OUTPUT.PUT_LINE(
            '                               Page ' || v_page
        );
        DBMS_OUTPUT.PUT_LINE(
            '============================================================================'
        );
        DBMS_OUTPUT.PUT_LINE(
            'Member: ' || p_member_id || ' - ' || p_member_name ||
            ' | Tier: ' || p_tier_name ||
            ' | Status: ' || p_status
        );
        DBMS_OUTPUT.PUT_LINE(
            'Period: ' || TO_CHAR(p_start_date, 'DD/MM/YYYY') ||
            ' to ' || TO_CHAR(p_end_date, 'DD/MM/YYYY')
        );
        DBMS_OUTPUT.PUT_LINE(
            '----------------------------------------------------------------------------'
        );
        DBMS_OUTPUT.PUT_LINE(
            RPAD('DATE', 12) ||
            RPAD('TYPE', 11) ||
            LPAD('POINTS', 9) || '  ' ||
            RPAD('ORDER', 12) ||
            RPAD('VOUCHER', 11) ||
            'REMARKS'
        );
        DBMS_OUTPUT.PUT_LINE(
            '----------------------------------------------------------------------------'
        );
    END;
BEGIN
    IF p_start_date IS NULL
       OR p_end_date IS NULL
       OR p_start_date > p_end_date
    THEN
        RAISE_APPLICATION_ERROR(
            -20030,
            'A valid start date and end date are required.'
        );
    END IF;

    IF p_rows_per_page < 5 OR p_rows_per_page > 50 THEN
        RAISE_APPLICATION_ERROR(
            -20031,
            'Rows per page must be between 5 and 50.'
        );
    END IF;

    FOR m IN c_member LOOP
        v_found := TRUE;

        print_page_header(
            m.CustomerName,
            m.TierName,
            m.MemberStatus
        );

        FOR t IN c_transactions(m.MemberID) LOOP
            IF v_page_rows >= p_rows_per_page THEN
                print_page_header(
                    m.CustomerName,
                    m.TierName,
                    m.MemberStatus
                );
            END IF;

            v_txn_count := v_txn_count + 1;
            v_page_rows := v_page_rows + 1;

            IF t.TransactionType = 'EARN' THEN
                v_earned := v_earned + GREATEST(t.Points, 0);
            ELSIF t.TransactionType = 'REDEEM' THEN
                v_redeemed := v_redeemed + ABS(t.Points);
            ELSIF t.TransactionType = 'REFUND' THEN
                v_refund := v_refund + ABS(t.Points);
            ELSIF t.TransactionType = 'ADJUST' THEN
                v_adjust := v_adjust + t.Points;
            ELSIF t.TransactionType = 'EXPIRED' THEN
                v_expired := v_expired + ABS(t.Points);
            END IF;

            DBMS_OUTPUT.PUT_LINE(
                RPAD(TO_CHAR(t.TransactionDate, 'DD/MM/YYYY'), 12) ||
                RPAD(t.TransactionType, 11) ||
                LPAD(TO_CHAR(t.Points, 'S9999990'), 9) || '  ' ||
                RPAD(NVL(t.OrderID, '-'), 12) ||
                RPAD(NVL(t.VoucherID, '-'), 11) ||
                SUBSTR(NVL(t.Remarks, '-'), 1, 27)
            );
        END LOOP;

        IF v_txn_count = 0 THEN
            DBMS_OUTPUT.PUT_LINE(
                'No point transactions in the selected period.'
            );
        END IF;

        DBMS_OUTPUT.PUT_LINE(
            '----------------------------------------------------------------------------'
        );
        DBMS_OUTPUT.PUT_LINE('REPORT SUMMARY');
        DBMS_OUTPUT.PUT_LINE(
            'Transactions    : ' || v_txn_count
        );
        DBMS_OUTPUT.PUT_LINE(
            'Total Earned    : ' || TO_CHAR(v_earned, 'FM999,999,990')
        );
        DBMS_OUTPUT.PUT_LINE(
            'Total Redeemed  : ' || TO_CHAR(v_redeemed, 'FM999,999,990')
        );
        DBMS_OUTPUT.PUT_LINE(
            'Total Reversed  : ' || TO_CHAR(v_refund, 'FM999,999,990')
        );
        DBMS_OUTPUT.PUT_LINE(
            'Net Adjustment  : ' || TO_CHAR(v_adjust, 'FMS999,999,990')
        );
        DBMS_OUTPUT.PUT_LINE(
            'Total Expired   : ' || TO_CHAR(v_expired, 'FM999,999,990')
        );
        DBMS_OUTPUT.PUT_LINE(
            'Current Balance : ' ||
            TO_CHAR(FN_GET_POINT_BALANCE(m.MemberID), 'FM999,999,990')
        );
        DBMS_OUTPUT.PUT_LINE(
            '============================================================================'
        );
    END LOOP;

    IF NOT v_found THEN
        RAISE_APPLICATION_ERROR(
            -20032,
            'Member ' || p_member_id || ' does not exist.'
        );
    END IF;
END;
/

SHOW ERRORS PROCEDURE PR_MEMBER_POINT_STATEMENT;

-- ============================================================
-- REPORT 2
-- MONTHLY MYKASIH BENEFICIARY UTILISATION REPORT
--
-- Type:
--   Summary + Detail + On-Demand report
--
-- Parameters:
--   Year, month, rows per page
--
-- Cursor:
--   Outer branch cursor
--      -> nested beneficiary cursor
--
-- This is deliberately different from Task 4 Query 2:
--   Query 2 evaluates branch engagement using repeat rate/sales share.
--   This report audits beneficiary monthly-limit utilisation.
--
-- Pagination:
--   Each branch starts on a logical page. If a branch has more
--   beneficiary rows than p_rows_per_page, the header is repeated.
-- ============================================================

CREATE OR REPLACE PROCEDURE PR_MONTHLY_MYKASIH_REPORT (
    p_year           IN NUMBER,
    p_month          IN NUMBER,
    p_rows_per_page  IN PLS_INTEGER DEFAULT 18
)
IS
    v_start_date DATE;
    v_end_date   DATE;

    CURSOR c_branches (
        cp_start DATE,
        cp_end   DATE
    ) IS
        SELECT
            b.BranchID,
            b.BranchName
        FROM Branches b
        WHERE EXISTS (
            SELECT 1
            FROM VW_ZP_MYKASIH_USAGE_DETAIL v
            WHERE v.BranchID = b.BranchID
              AND v.OrderStatus = 'COMPLETED'
              AND v.PaymentStatus = 'PAID'
              AND v.OrderDate >= cp_start
              AND v.OrderDate < cp_end
              AND v.OrderDate BETWEEN v.ValidFrom AND v.ValidUntil
        )
        ORDER BY b.BranchName;

    CURSOR c_beneficiaries (
        cp_branch_id Branches.BranchID%TYPE,
        cp_start     DATE,
        cp_end       DATE
    ) IS
        SELECT
            v.MyKasihID,
            v.CustomerID,
            v.CustomerName,
            MAX(v.MonthlyLimitAmount) AS MonthlyLimit,
            COUNT(DISTINCT v.OrderID) AS OrderCount,
            SUM(v.MyKasihSubsidyAmount) AS PeriodUsed
        FROM VW_ZP_MYKASIH_USAGE_DETAIL v
        WHERE v.BranchID = cp_branch_id
          AND v.OrderStatus = 'COMPLETED'
          AND v.PaymentStatus = 'PAID'
          AND v.OrderDate >= cp_start
          AND v.OrderDate < cp_end
          AND v.OrderDate BETWEEN v.ValidFrom AND v.ValidUntil
        GROUP BY
            v.MyKasihID,
            v.CustomerID,
            v.CustomerName
        ORDER BY
            PeriodUsed DESC,
            v.MyKasihID;

    v_page                 PLS_INTEGER := 0;
    v_page_rows            PLS_INTEGER := 0;
    v_branch_beneficiaries NUMBER;
    v_branch_orders        NUMBER;
    v_branch_subsidy       NUMBER;
    v_total_beneficiaries  NUMBER := 0;
    v_total_orders         NUMBER := 0;
    v_total_subsidy        NUMBER := 0;
    v_branch_count         NUMBER := 0;

    PROCEDURE print_page_header (
        p_branch_name IN VARCHAR2
    )
    IS
    BEGIN
        v_page := v_page + 1;
        v_page_rows := 0;

        DBMS_OUTPUT.PUT_LINE('');
        DBMS_OUTPUT.PUT_LINE(
            '============================================================================'
        );
        DBMS_OUTPUT.PUT_LINE(
            '               MONTHLY MYKASIH BENEFICIARY UTILISATION REPORT'
        );
        DBMS_OUTPUT.PUT_LINE(
            '                               Page ' || v_page
        );
        DBMS_OUTPUT.PUT_LINE(
            '============================================================================'
        );
        DBMS_OUTPUT.PUT_LINE(
            'Month : ' || TO_CHAR(v_start_date, 'MONTH YYYY') ||
            ' | Branch: ' || p_branch_name
        );
        DBMS_OUTPUT.PUT_LINE(
            '----------------------------------------------------------------------------'
        );
        DBMS_OUTPUT.PUT_LINE(
            RPAD('MYKASIH ID', 12) ||
            RPAD('CUSTOMER', 22) ||
            LPAD('ORDERS', 7) ||
            LPAD('LIMIT', 11) ||
            LPAD('USED', 11) ||
            LPAD('REMAIN', 11) ||
            LPAD('UTIL %', 8)
        );
        DBMS_OUTPUT.PUT_LINE(
            '----------------------------------------------------------------------------'
        );
    END;
BEGIN
    IF p_month < 1 OR p_month > 12 OR p_year < 2000 THEN
        RAISE_APPLICATION_ERROR(
            -20040,
            'Invalid report year/month.'
        );
    END IF;

    IF p_rows_per_page < 5 OR p_rows_per_page > 50 THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Rows per page must be between 5 and 50.'
        );
    END IF;

    v_start_date :=
        ADD_MONTHS(
            DATE '2000-01-01',
            ((p_year - 2000) * 12) + (p_month - 1)
        );

    v_end_date := ADD_MONTHS(v_start_date, 1);

    FOR b IN c_branches(v_start_date, v_end_date) LOOP
        v_branch_count := v_branch_count + 1;
        v_branch_beneficiaries := 0;
        v_branch_orders := 0;
        v_branch_subsidy := 0;

        print_page_header(b.BranchName);

        FOR x IN c_beneficiaries(
            b.BranchID,
            v_start_date,
            v_end_date
        ) LOOP
            IF v_page_rows >= p_rows_per_page THEN
                print_page_header(b.BranchName || ' (continued)');
            END IF;

            v_page_rows := v_page_rows + 1;
            v_branch_beneficiaries := v_branch_beneficiaries + 1;
            v_branch_orders := v_branch_orders + x.OrderCount;
            v_branch_subsidy := v_branch_subsidy + x.PeriodUsed;

            DBMS_OUTPUT.PUT_LINE(
                RPAD(x.MyKasihID, 12) ||
                RPAD(SUBSTR(x.CustomerName, 1, 21), 22) ||
                LPAD(x.OrderCount, 7) ||
                LPAD(
                    TO_CHAR(x.MonthlyLimit, 'FM999990.00'),
                    11
                ) ||
                LPAD(
                    TO_CHAR(x.PeriodUsed, 'FM999990.00'),
                    11
                ) ||
                LPAD(
                    TO_CHAR(
                        GREATEST(x.MonthlyLimit - x.PeriodUsed, 0),
                        'FM999990.00'
                    ),
                    11
                ) ||
                LPAD(
                    TO_CHAR(
                        ROUND(
                            x.PeriodUsed * 100
                            / NULLIF(x.MonthlyLimit, 0),
                            2
                        ),
                        'FM990.00'
                    ),
                    8
                )
            );
        END LOOP;

        DBMS_OUTPUT.PUT_LINE(
            '----------------------------------------------------------------------------'
        );
        DBMS_OUTPUT.PUT_LINE(
            'Branch subtotal - Beneficiaries: ' || v_branch_beneficiaries ||
            ' | Orders: ' || v_branch_orders ||
            ' | Subsidy: RM ' ||
            TO_CHAR(v_branch_subsidy, 'FM999,999,990.00')
        );

        v_total_beneficiaries :=
            v_total_beneficiaries + v_branch_beneficiaries;
        v_total_orders :=
            v_total_orders + v_branch_orders;
        v_total_subsidy :=
            v_total_subsidy + v_branch_subsidy;
    END LOOP;

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        '============================================================================'
    );
    DBMS_OUTPUT.PUT_LINE('GRAND SUMMARY');
    DBMS_OUTPUT.PUT_LINE(
        'Branches with MyKasih use : ' || v_branch_count
    );
    DBMS_OUTPUT.PUT_LINE(
        'Branch-beneficiary rows   : ' || v_total_beneficiaries
    );
    DBMS_OUTPUT.PUT_LINE(
        'MyKasih orders            : ' || v_total_orders
    );
    DBMS_OUTPUT.PUT_LINE(
        'Total subsidy             : RM ' ||
        TO_CHAR(v_total_subsidy, 'FM999,999,999,990.00')
    );
    DBMS_OUTPUT.PUT_LINE(
        '============================================================================'
    );

    IF v_branch_count = 0 THEN
        DBMS_OUTPUT.PUT_LINE(
            'No MyKasih usage found for the selected month.'
        );
    END IF;
END;
/

SHOW ERRORS PROCEDURE PR_MONTHLY_MYKASIH_REPORT;
