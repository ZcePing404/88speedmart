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

COLUMN BranchID         FORMAT A10
COLUMN BranchName       FORMAT A30
COLUMN CompletedOrders  FORMAT 999999
COLUMN SalesAmount      FORMAT A18
COLUMN OrdersWithReturn FORMAT 999999
COLUMN ReturnRate       FORMAT A12
COLUMN ReturnRequests   FORMAT 999999
COLUMN RefundAmount     FORMAT A18
COLUMN ItemRating       FORMAT A12
COLUMN DeliveryRating   FORMAT A15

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

        CASE
            WHEN COUNT(*) = 0 THEN 0
            ELSE
                SUM(
                    CASE
                        WHEN v.ActiveReturnRequestCount > 0 THEN 1
                        ELSE 0
                    END
                ) / COUNT(*) * 100
        END AS ReturnRate,

        SUM(v.ReturnRequestCount) AS ReturnRequests,

        SUM(v.RefundAmount) AS RefundAmount,

        CASE
            WHEN SUM(v.ItemRatingCount) = 0 THEN NULL
            ELSE
                SUM(v.ItemRatingTotal)
                / SUM(v.ItemRatingCount)
        END AS ItemRating,

        CASE
            WHEN SUM(v.DeliveryRatingCount) = 0 THEN NULL
            ELSE
                SUM(v.DeliveryRatingTotal)
                / SUM(v.DeliveryRatingCount)
        END AS DeliveryRating

    FROM VW_AFTERSALES_ORDER_KPI v

    WHERE v.OrderDateTime >=
          TO_DATE('&p_start_date', 'YYYY-MM-DD')

      AND v.OrderDateTime <
          TO_DATE('&p_end_date', 'YYYY-MM-DD') + 1

      AND v.OrderStatus = 'COMPLETED'

    GROUP BY
        v.BranchID,
        v.BranchName
)

SELECT
    BranchID,
    BranchName,
    CompletedOrders,

    TO_CHAR(
        SalesAmount,
        'FM999G999G999G990D00'
    ) AS SalesAmount,

    OrdersWithReturn,

    TO_CHAR(
        ReturnRate,
        'FM990D00'
    ) || '%' AS ReturnRate,

    ReturnRequests,

    TO_CHAR(
        RefundAmount,
        'FM999G999G990D00'
    ) AS RefundAmount,

    CASE
        WHEN ItemRating IS NULL THEN 'N/A'
        ELSE TO_CHAR(ItemRating, 'FM0D00')
    END AS ItemRating,

    CASE
        WHEN DeliveryRating IS NULL THEN 'N/A'
        ELSE TO_CHAR(DeliveryRating, 'FM0D00')
    END AS DeliveryRating

FROM branch_kpi

ORDER BY
    ReturnRate DESC,
    RefundAmount DESC;

TTITLE OFF
SET VERIFY ON
