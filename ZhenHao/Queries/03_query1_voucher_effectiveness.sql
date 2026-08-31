SET ECHO OFF
SET VERIFY OFF
SET PAGESIZE 100
SET LINESIZE 190
SET SQLBLANKLINES ON

PROMPT ============================================================
PROMPT QUERY 1 - VOUCHER CAMPAIGN EFFECTIVENESS ANALYSIS
PROMPT Management Level: Strategic / Tactical
PROMPT ============================================================

ACCEPT p_start_date CHAR PROMPT 'Enter start date (YYYY-MM-DD): '
ACCEPT p_end_date   CHAR PROMPT 'Enter end date   (YYYY-MM-DD): '

TTITLE CENTER 'VOUCHER CAMPAIGN EFFECTIVENESS ANALYSIS' SKIP 2

COLUMN VoucherID       HEADING 'Voucher ID'         FORMAT A10
COLUMN VoucherName     HEADING 'Voucher Name'       FORMAT A26
COLUMN OrdersUsed      HEADING 'Orders|Used'        FORMAT 999,990
COLUMN UniqueCustomers HEADING 'Unique|Customers'   FORMAT 999,990
COLUMN GrossSales      HEADING 'Gross Sales'        FORMAT A18
COLUMN DiscountGiven   HEADING 'Discount Given'     FORMAT A18
COLUMN NetSales        HEADING 'Net Sales'          FORMAT A18
COLUMN AvgOrderValue   HEADING 'Avg Order'          FORMAT A15
COLUMN DiscountRate    HEADING 'Discount|Rate'      FORMAT A12

SELECT
    VoucherID,
    VoucherName,
    COUNT(*) AS OrdersUsed,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    FN_FORMAT_RM(
        SUM(SubtotalAmount)
    ) AS GrossSales,
    FN_FORMAT_RM(
        SUM(VoucherDiscountAmount)
    ) AS DiscountGiven,
    FN_FORMAT_RM(
        SUM(GrandTotal)
    ) AS NetSales,
    FN_FORMAT_RM(
        AVG(GrandTotal)
    ) AS AvgOrderValue,
    TO_CHAR(
        FN_CALC_PERCENT(
            SUM(VoucherDiscountAmount),
            SUM(SubtotalAmount)
        ),
        'FM990D00'
    ) || '%' AS DiscountRate
FROM VW_VOUCHER_ORDER_DETAILS
WHERE OrderDateTime >= TO_DATE('&p_start_date', 'YYYY-MM-DD')
  AND OrderDateTime <  TO_DATE('&p_end_date', 'YYYY-MM-DD') + 1
  AND PaymentStatus = 'PAID'
  AND OrderStatus <> 'CANCELLED'
GROUP BY
    VoucherID,
    VoucherName
ORDER BY
    SUM(GrandTotal) DESC,
    COUNT(*) DESC;

TTITLE OFF
SET VERIFY ON
