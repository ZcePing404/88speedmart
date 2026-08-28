SET SERVEROUTPUT ON SIZE UNLIMITED
SET VERIFY OFF
SET LINESIZE 200

-- -- Report 1: choose one member that has point activity in the period.
PROMPT
PROMPT MEMBER POINT TRANSACTION STATEMENT
PROMPT

ACCEPT p_member_id CHAR -
    PROMPT 'Member ID: '

ACCEPT p_start_date CHAR DEFAULT '2025-01-01' -
    PROMPT 'Start date [YYYY-MM-DD] (default 2025-01-01): '

ACCEPT p_end_date CHAR DEFAULT '2026-06-30' -
    PROMPT 'End date   [YYYY-MM-DD] (default 2026-06-30): '

ACCEPT p_rows_per_page NUMBER DEFAULT 15 -
    PROMPT 'Rows per page (default 15): '
PROMPT
BEGIN
    PR_MEMBER_POINT_STATEMENT(
        p_member_id     => '&p_member_id',
        p_start_date    => TO_DATE('&p_start_date', 'YYYY-MM-DD'),
        p_end_date      => TO_DATE('&p_end_date', 'YYYY-MM-DD'),
        p_rows_per_page => &p_rows_per_page
    );
END;
/

UNDEFINE p_member_id
UNDEFINE p_start_date
UNDEFINE p_end_date
UNDEFINE p_rows_per_page

-- Report 2: monthly MyKasih report.
PROMPT
PROMPT AVAILABLE BRANCHES
PROMPT

COLUMN BranchID   HEADING 'BRANCH ID' FORMAT A10
COLUMN BranchName HEADING 'BRANCH NAME' FORMAT A30

SELECT BranchID, BranchName
FROM Branches
ORDER BY BranchName;

CLEAR COLUMNS

PROMPT
PROMPT MYKASIH MONTHLY ENTITLEMENT UTILIZATION REPORT
PROMPT

ACCEPT p_branch_id CHAR -
    PROMPT 'Branch ID: '

ACCEPT p_year NUMBER DEFAULT 2026 -
    PROMPT 'Year (default 2026): '

ACCEPT p_month NUMBER DEFAULT 6 -
    PROMPT 'Month 1-12 (default 6): '

ACCEPT p_rows_per_page NUMBER DEFAULT 15 -
    PROMPT 'Rows per page (default 15): '
PROMPT

BEGIN
    PR_MYKASIH_ENTITLEMENT_REPORT(
        p_branch_id     => '&p_branch_id',
        p_year          => &p_year,
        p_month         => &p_month,
        p_rows_per_page => &p_rows_per_page
    );
END;
/

UNDEFINE p_branch_id
UNDEFINE p_year
UNDEFINE p_month
UNDEFINE p_rows_per_page
