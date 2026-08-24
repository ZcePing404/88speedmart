SET ECHO OFF
SET VERIFY OFF
SET PAGESIZE 100
SET LINESIZE 190

PROMPT ============================================================
PROMPT QUERY 1 - VOUCHER CAMPAIGN EFFECTIVENESS ANALYSIS
PROMPT Management Level: Strategic / Tactical
PROMPT ============================================================

ACCEPT p_start_date CHAR PROMPT 'Enter start date (YYYY-MM-DD): '
ACCEPT p_end_date   CHAR PROMPT 'Enter end date   (YYYY-MM-DD): '

TTITLE CENTER 'VOUCHER CAMPAIGN EFFECTIVENESS ANALYSIS' SKIP 2

COLUMN VoucherID       HEADING 'Voucher ID'      FORMAT A10
COLUMN VoucherName     HEADING 'Voucher Name'    FORMAT A26
COLUMN OrdersUsed      HEADING 'Orders|Used'     FORMAT 999,990
COLUMN UniqueCustomers HEADING 'Unique|Customers' FORMAT 999,990
COLUMN GrossSales      HEADING 'Gross Sales|(RM)' FORMAT A18
COLUMN DiscountGiven   HEADING 'Discount Given|(RM)' FORMAT A18
COLUMN NetSales        HEADING 'Net Sales|(RM)' FORMAT A18
COLUMN AvgOrderValue   HEADING 'Avg Order|(RM)' FORMAT A15
COLUMN DiscountRate    HEADING 'Discount|Rate' FORMAT A12

SELECT
    VoucherID,
    VoucherName,
    COUNT(*) AS OrdersUsed,
    COUNT(DISTINCT CustomerID) AS UniqueCustomers,
    FN_FORMAT_RM(GrossSales) 
        AS GrossSales,
    FN_FORMAT_RM(DiscountGiven)
        AS DiscountGiven,
    FN_FORMAT_RM(NetSales)
        AS NetSales,
    FN_FORMAT_RM(AvgOrderValue)
        AS AvgOrderValue,
    FN_CALC_PERCENT(
        SUM(VoucherDiscountAmount),
        SUM(SubtotalAmount)
    ) AS DiscountRate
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
