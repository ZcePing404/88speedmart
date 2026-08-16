SET SERVEROUTPUT ON SIZE UNLIMITED
SET LINESIZE 200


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
    p_rows_per_page  IN PLS_INTEGER DEFAULT 15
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

    v_member_found BOOLEAN := FALSE;
    v_txn_found    BOOLEAN := FALSE;

    v_earned       NUMBER := 0;
    v_redeemed     NUMBER := 0;
    v_refund       NUMBER := 0;
    v_adjust       NUMBER := 0;
    v_expired      NUMBER := 0;
    v_txn_count    NUMBER := 0;

    v_page         PLS_INTEGER := 0;
    v_page_rows    PLS_INTEGER := 0;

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
            '======================================================================================================================================================'
        );
        DBMS_OUTPUT.PUT_LINE(
            '                           MEMBER POINT TRANSACTION STATEMENT'
        );
        DBMS_OUTPUT.PUT_LINE(
            '                                         Page ' || v_page
        );
        DBMS_OUTPUT.PUT_LINE(
            '======================================================================================================================================================'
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
            '------------------------------------------------------------------------------------------------------------------------------------------------------'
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
            '------------------------------------------------------------------------------------------------------------------------------------------------------'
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
        v_member_found := TRUE;

        FOR t IN c_transactions(m.MemberID) LOOP
            IF NOT v_txn_found THEN
                v_txn_found := TRUE;

                print_page_header(
                    m.CustomerName,
                    m.TierName,
                    m.MemberStatus
                );

            ELSIF v_page_rows >= p_rows_per_page THEN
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
                RPAD(SUBSTR(NVL(t.Remarks, '-'), 1, 130), 130)
            );
        END LOOP;

        IF NOT v_txn_found THEN
            DBMS_OUTPUT.PUT_LINE(
                'No point transactions found for member ' ||
                p_member_id || ' between ' ||
                TO_CHAR(p_start_date, 'DD/MM/YYYY') || ' and ' ||
                TO_CHAR(p_end_date, 'DD/MM/YYYY') || '.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                '------------------------------------------------------------------------------------------------------------------------------------------------------'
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
                '======================================================================================================================================================'
            );
        END IF;
    END LOOP;

    IF NOT v_member_found THEN
        RAISE_APPLICATION_ERROR(
            -20032,
            'Member ' || p_member_id || ' does not exist.'
        );
    END IF;
END;
/

SHOW ERRORS PROCEDURE PR_MEMBER_POINT_STATEMENT;
CREATE OR REPLACE PROCEDURE PR_MYKASIH_ENTITLEMENT_REPORT (
    p_branch_id      IN Branches.BranchID%TYPE,
    p_year           IN NUMBER,
    p_month          IN NUMBER,
    p_rows_per_page  IN PLS_INTEGER DEFAULT 15
)
IS
    v_start_date DATE;
    v_end_date   DATE;

    v_branch_found BOOLEAN := FALSE;
    v_usage_found  BOOLEAN := FALSE;

    v_page       PLS_INTEGER := 0;
    v_page_rows  PLS_INTEGER := 0;

    v_beneficiary_count NUMBER := 0;
    v_order_count       NUMBER := 0;
    v_total_limit       NUMBER := 0;
    v_total_used        NUMBER := 0;

    v_fully_used_count  NUMBER := 0;
    v_near_limit_count  NUMBER := 0;
    v_moderate_count    NUMBER := 0;
    v_low_usage_count   NUMBER := 0;

    CURSOR c_branch IS
        SELECT
            BranchID,
            BranchName
        FROM Branches
        WHERE BranchID = p_branch_id;

    CURSOR c_beneficiaries (
        cp_branch_id Branches.BranchID%TYPE
    ) IS
        SELECT
            v.MyKasihID,
            v.CustomerID,
            v.CustomerName,
            MAX(v.MonthlyLimitAmount) AS MonthlyLimit,
            COUNT(DISTINCT v.OrderID) AS OrderCount,
            SUM(v.MyKasihSubsidyAmount) AS UsedAmount
        FROM VW_ZP_MYKASIH_USAGE_DETAIL v
        WHERE v.BranchID = cp_branch_id
          AND v.OrderStatus = 'COMPLETED'
          AND v.PaymentStatus = 'PAID'
          AND v.OrderDate >= v_start_date
          AND v.OrderDate <  v_end_date
          AND v.OrderDate BETWEEN v.ValidFrom AND v.ValidUntil
        GROUP BY
            v.MyKasihID,
            v.CustomerID,
            v.CustomerName
        ORDER BY
            UsedAmount DESC,
            v.MyKasihID;

    PROCEDURE print_page_header (
        p_branch_name IN VARCHAR2
    )
    IS
    BEGIN
        v_page := v_page + 1;
        v_page_rows := 0;

        DBMS_OUTPUT.PUT_LINE('');
        DBMS_OUTPUT.PUT_LINE(
            '================================================================================================'
        );
        DBMS_OUTPUT.PUT_LINE(
            '                     MYKASIH MONTHLY ENTITLEMENT UTILIZATION REPORT'
        );
        DBMS_OUTPUT.PUT_LINE(
            '                                      Page ' || v_page
        );
        DBMS_OUTPUT.PUT_LINE(
            '================================================================================================'
        );
        DBMS_OUTPUT.PUT_LINE(
            'Branch : ' || p_branch_id || ' - ' || p_branch_name
        );
        DBMS_OUTPUT.PUT_LINE(
            'Period : ' || TO_CHAR(v_start_date, 'Month YYYY')
        );
        DBMS_OUTPUT.PUT_LINE(
            '------------------------------------------------------------------------------------------------'
        );
        DBMS_OUTPUT.PUT_LINE(
            RPAD('MYKASIH ID', 12) ||
            RPAD('CUSTOMER', 24) ||
            LPAD('ORDERS', 8) ||
            LPAD('LIMIT(RM)', 12) ||
            LPAD('USED(RM)', 12) ||
            LPAD('REMAIN(RM)', 13) || '  ' ||
            RPAD('STATUS', 14)
        );
        DBMS_OUTPUT.PUT_LINE(
            '------------------------------------------------------------------------------------------------'
        );
    END;

BEGIN
    IF p_year < 2000 THEN
        RAISE_APPLICATION_ERROR(
            -20040,
            'Invalid year.'
        );
    END IF;

    IF p_month < 1 OR p_month > 12 THEN
        RAISE_APPLICATION_ERROR(
            -20041,
            'Month must be between 1 and 12.'
        );
    END IF;

    IF p_rows_per_page < 5 OR p_rows_per_page > 50 THEN
        RAISE_APPLICATION_ERROR(
            -20042,
            'Rows per page must be between 5 and 50.'
        );
    END IF;

    v_start_date :=
        ADD_MONTHS(
            DATE '2000-01-01',
            ((p_year - 2000) * 12) + (p_month - 1)
        );

    v_end_date := ADD_MONTHS(v_start_date, 1);

    FOR b IN c_branch LOOP
        v_branch_found := TRUE;

        FOR x IN c_beneficiaries(b.BranchID) LOOP
            v_usage_found := TRUE;

            IF v_page = 0 THEN
                print_page_header(b.BranchName);
            ELSIF v_page_rows >= p_rows_per_page THEN
                print_page_header(b.BranchName || ' (continued)');
            END IF;

            v_page_rows := v_page_rows + 1;
            v_beneficiary_count := v_beneficiary_count + 1;
            v_order_count := v_order_count + x.OrderCount;
            v_total_limit := v_total_limit + x.MonthlyLimit;
            v_total_used := v_total_used + x.UsedAmount;

            DECLARE
                v_remaining NUMBER;
                v_status    VARCHAR2(20);
                v_ratio     NUMBER;
            BEGIN
                v_remaining :=
                    GREATEST(x.MonthlyLimit - x.UsedAmount, 0);

                v_ratio :=
                    CASE
                        WHEN NVL(x.MonthlyLimit, 0) = 0 THEN 0
                        ELSE x.UsedAmount / x.MonthlyLimit
                    END;

                IF v_ratio >= 1 THEN
                    v_status := 'FULLY USED';
                    v_fully_used_count := v_fully_used_count + 1;

                ELSIF v_ratio >= 0.80 THEN
                    v_status := 'NEAR LIMIT';
                    v_near_limit_count := v_near_limit_count + 1;

                ELSIF v_ratio >= 0.40 THEN
                    v_status := 'MODERATE';
                    v_moderate_count := v_moderate_count + 1;

                ELSE
                    v_status := 'LOW USAGE';
                    v_low_usage_count := v_low_usage_count + 1;
                END IF;

                DBMS_OUTPUT.PUT_LINE(
                    RPAD(x.MyKasihID, 12) ||
                    RPAD(SUBSTR(x.CustomerName, 1, 23), 24) ||
                    LPAD(x.OrderCount, 8) ||
                    LPAD(
                        TO_CHAR(x.MonthlyLimit, 'FM999,990.00'),
                        12
                    ) ||
                    LPAD(
                        TO_CHAR(x.UsedAmount, 'FM999,990.00'),
                        12
                    ) ||
                    LPAD(
                        TO_CHAR(v_remaining, 'FM999,990.00'),
                        13
                    ) || '  ' ||
                    RPAD(v_status, 14)
                );
            END;
        END LOOP;

        IF NOT v_usage_found THEN
            DBMS_OUTPUT.PUT_LINE(
                'No MyKasih usage found for branch ' ||
                p_branch_id || ' in ' ||
                TO_CHAR(v_start_date, 'Month YYYY') || '.'
            );
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                '------------------------------------------------------------------------------------------------'
            );
            DBMS_OUTPUT.PUT_LINE('BRANCH SUMMARY');
            DBMS_OUTPUT.PUT_LINE(
                'Beneficiaries served  : ' || v_beneficiary_count
            );
            DBMS_OUTPUT.PUT_LINE(
                'MyKasih orders        : ' || v_order_count
            );
            DBMS_OUTPUT.PUT_LINE(
                'Total entitlement     : RM ' ||
                TO_CHAR(v_total_limit, 'FM999,999,990.00')
            );
            DBMS_OUTPUT.PUT_LINE(
                'Total subsidy used    : RM ' ||
                TO_CHAR(v_total_used, 'FM999,999,990.00')
            );
            DBMS_OUTPUT.PUT_LINE(
                'Remaining entitlement : RM ' ||
                TO_CHAR(
                    GREATEST(v_total_limit - v_total_used, 0),
                    'FM999,999,990.00'
                )
            );
            DBMS_OUTPUT.PUT_LINE('');
            DBMS_OUTPUT.PUT_LINE(
                'Fully used            : ' || v_fully_used_count
            );
            DBMS_OUTPUT.PUT_LINE(
                'Near limit            : ' || v_near_limit_count
            );
            DBMS_OUTPUT.PUT_LINE(
                'Moderate usage        : ' || v_moderate_count
            );
            DBMS_OUTPUT.PUT_LINE(
                'Low usage             : ' || v_low_usage_count
            );
            DBMS_OUTPUT.PUT_LINE(
                '================================================================================================'
            );
        END IF;
    END LOOP;

    IF NOT v_branch_found THEN
        RAISE_APPLICATION_ERROR(
            -20043,
            'Branch ' || p_branch_id || ' does not exist.'
        );
    END IF;
END;
/

SHOW ERRORS PROCEDURE PR_MYKASIH_ENTITLEMENT_REPORT;
