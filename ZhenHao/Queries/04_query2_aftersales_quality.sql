SET ECHO OFF
SET VERIFY OFF
SET SQLBLANKLINES ON

-- ============================================================
-- QUERY 2 - BRANCH AFTER-SALES QUALITY ANALYSIS
-- ============================================================

SET LINESIZE 200
SET PAGESIZE 100

PROMPT ============================================================
PROMPT QUERY 2 - BRANCH AFTER-SALES QUALITY ANALYSIS
PROMPT Management Level: Tactical
PROMPT ============================================================

TTITLE CENTER 'BRANCH AFTER-SALES QUALITY ANALYSIS' SKIP 2

COLUMN BranchID         HEADING 'Branch ID'          FORMAT A10
COLUMN BranchName       HEADING 'Branch Name'        FORMAT A30
COLUMN CompletedOrders  HEADING 'Completed|Orders'   FORMAT 999999
COLUMN SalesAmount      HEADING 'Sales Amount'       FORMAT A18
COLUMN OrdersWithReturn HEADING 'Orders With|Return' FORMAT 999999
COLUMN ReturnRate       HEADING 'Return|Rate'        FORMAT A12
COLUMN ReturnRequests   HEADING 'Return|Requests'    FORMAT 999999
COLUMN RefundAmount     HEADING 'Refund Amount'      FORMAT A18
COLUMN ItemRating       HEADING 'Item|Rating'        FORMAT A12
COLUMN DeliveryRating   HEADING 'Delivery|Rating'    FORMAT A15

ACCEPT p_start_date CHAR PROMPT 'Enter start date (YYYY-MM-DD): '
ACCEPT p_end_date   CHAR PROMPT 'Enter end date   (YYYY-MM-DD): '

WITH branch_kpi AS (
    SELECT
        v.BranchID,
        v.BranchName,
        COUNT(*) AS CompletedOrders,
        SUM(v.GrandTotal) AS SalesAmount,
        SUM(
            CASE
                WHEN v.ActiveReturnRequestCount > 0 THEN 1
                ELSE 0
            END
        ) AS OrdersWithReturn,
        FN_CALC_PERCENT(
            SUM(
                CASE
                    WHEN v.ActiveReturnRequestCount > 0 THEN 1
                    ELSE 0
                END
            ),
            COUNT(*)
        ) AS ReturnRate,
        SUM(v.ReturnRequestCount) AS ReturnRequests,
        SUM(v.RefundAmount) AS RefundAmount,
        CASE
            WHEN SUM(v.ItemRatingCount) = 0 THEN NULL
            ELSE SUM(v.ItemRatingTotal) / SUM(v.ItemRatingCount)
        END AS ItemRating,
        CASE
            WHEN SUM(v.DeliveryRatingCount) = 0 THEN NULL
            ELSE SUM(v.DeliveryRatingTotal) / SUM(v.DeliveryRatingCount)
        END AS DeliveryRating
    FROM VW_AFTERSALES_ORDER_KPI v
    WHERE v.OrderDateTime >= TO_DATE('&p_start_date', 'YYYY-MM-DD')
      AND v.OrderDateTime <  TO_DATE('&p_end_date', 'YYYY-MM-DD') + 1
      AND v.OrderStatus = 'COMPLETED'
    GROUP BY
        v.BranchID,
        v.BranchName
)
SELECT
    b.BranchID,
    b.BranchName,
    b.CompletedOrders,
    FN_FORMAT_RM(
        b.SalesAmount
    ) AS SalesAmount,
    b.OrdersWithReturn,
    TO_CHAR(
        b.ReturnRate,
        'FM990D00'
    ) || '%' AS ReturnRate,
    b.ReturnRequests,
    FN_FORMAT_RM(
        b.RefundAmount
    ) AS RefundAmount,
    CASE
        WHEN b.ItemRating IS NULL THEN 'N/A'
        ELSE TO_CHAR(b.ItemRating, 'FM0D00')
    END AS ItemRating,
    CASE
        WHEN b.DeliveryRating IS NULL THEN 'N/A'
        ELSE TO_CHAR(b.DeliveryRating, 'FM0D00')
    END AS DeliveryRating
FROM branch_kpi b
ORDER BY
    b.ReturnRate DESC,
    b.RefundAmount DESC;

TTITLE OFF
SET VERIFY ON
