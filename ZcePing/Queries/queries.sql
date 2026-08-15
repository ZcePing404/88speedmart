SET DEFINE ON
SET VERIFY OFF
SET FEEDBACK ON
SET HEADING ON
SET PAGESIZE 50
SET LINESIZE 150
SET SERVEROUTPUT ON SIZE UNLIMITED
SET TAB OFF
SET TRIMSPOOL ON
SET WRAP OFF
SET RECSEP OFF
SET SQLBLANKLINES ON

-- ============================================================
-- TASK 8 EXTRA EFFORT: VIEW 1 FOR QUERY 1
-- ============================================================

CREATE OR REPLACE VIEW VW_ZP_MEMBER_PROFILE AS
SELECT
    mp.MemberID,
    mp.CustomerID,
    c.CustomerName,
    c.RegisteredDate,
    mp.JoinDate,
    mp.ExpiryDate,
    mp.PointsBalance,
    mp.Status AS MemberStatus,
    mt.TierID,
    mt.TierName,
    mt.AnnualFee,
    mt.PointRate
FROM Member_Profiles mp
JOIN Customers c
  ON c.CustomerID = mp.CustomerID
JOIN Member_Tiers mt
  ON mt.TierID = mp.TierID;

-- ============================================================
-- TASK 8 EXTRA EFFORT: VIEW 2 FOR QUERY 2
-- One row per subsidised ordered item.
-- ============================================================

CREATE OR REPLACE VIEW VW_ZP_MYKASIH_USAGE_DETAIL AS
SELECT
    o.OrderID,
    CAST(o.OrderDateTime AS DATE) AS OrderDate,
    o.OrderStatus,
    o.PaymentStatus,
    o.GrandTotal,
    o.CustomerID,
    c.CustomerName,
    mb.MyKasihID,
    mb.MonthlyLimitAmount,
    mb.ValidFrom,
    mb.ValidUntil,
    o.BranchID,
    o.FulfillmentType,
    oi.ItemID,
    i.ItemName,
    i.CategoryID,
    oi.Quantity,
    oi.UnitPrice,
    oi.MyKasihSubsidyAmount,
    oi.LineTotal
FROM Orders o
JOIN Customers c
  ON c.CustomerID = o.CustomerID
JOIN MyKasih_Beneficiaries mb
  ON mb.CustomerID = o.CustomerID
JOIN Ordered_Items oi
  ON oi.OrderID = o.OrderID
JOIN Items i
  ON i.ItemID = oi.ItemID
WHERE oi.MyKasihSubsidyAmount > 0
  AND i.IsMyKasihEligible = 'Y';

-- ============================================================
-- TASK 8 EXTRA EFFORT: INDEX 1
-- Supports member point-history and redemption analysis.
-- ============================================================

BEGIN
    EXECUTE IMMEDIATE 'DROP INDEX IDX_ZP_POINT_MEMBER_DATE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1418 THEN
            RAISE;
        END IF;
END;
/

CREATE INDEX IDX_ZP_POINT_MEMBER_DATE
    ON Point_Transactions (MemberID, TransactionDate);

-- ============================================================
-- TASK 8 EXTRA EFFORT: INDEX 2
-- Supports customer/date order analysis.
-- ============================================================

BEGIN
    EXECUTE IMMEDIATE 'DROP INDEX IDX_ZP_ORDER_CUST_DATE';
EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE != -1418 THEN
            RAISE;
        END IF;
END;
/

CREATE INDEX IDX_ZP_ORDER_CUST_DATE
    ON Orders (CustomerID, OrderDateTime);

-- ============================================================
-- TASK 4 - QUERY 1
-- STRATEGIC: MEMBERSHIP TIER CUSTOMER VALUE & BRANCH PERFORMANCE
--
-- Decision supported:
-- Which branches create stronger customer value and loyalty engagement
-- for VIP and Normal members?
-- ============================================================

PROMPT
PROMPT TASK 4 - QUERY 1
PROMPT MEMBERSHIP TIER CUSTOMER VALUE AND BRANCH PERFORMANCE
PROMPT
PROMPT Management level: STRATEGIC
PROMPT Purpose:
PROMPT Compare member value across branches using sales, purchase frequency,
PROMPT voucher usage and point-redemption participation.
PROMPT

ACCEPT p_start_date CHAR DEFAULT '2025-01-01' -
    PROMPT 'Start date [YYYY-MM-DD] (default 2025-01-01): '

ACCEPT p_end_date CHAR DEFAULT '2026-06-30' -
    PROMPT 'End date   [YYYY-MM-DD] (default 2026-06-30): '

TTITLE CENTER 'MEMBERSHIP TIER CUSTOMER VALUE AND BRANCH PERFORMANCE' SKIP 1 -
       CENTER 'Strategic Management Analysis' SKIP 1 -
       CENTER 'Period: &p_start_date to &p_end_date' SKIP 2

COLUMN TierName            HEADING 'MEMBERSHIP TIER' FORMAT A15
COLUMN PerfRank            HEADING 'RANK'            FORMAT 999
COLUMN BranchName          HEADING 'BRANCH'          FORMAT A26
COLUMN ActiveBuyers        HEADING 'ACTIVE|BUYERS'   FORMAT 999,990
COLUMN CompletedOrders     HEADING 'PAID|ORDERS'     FORMAT 999,990
COLUMN OrdersPerBuyer      HEADING 'ORDERS/|BUYER'   FORMAT 990.00
COLUMN TotalSales          HEADING 'SALES|(RM)'      FORMAT 999,999,990.00
COLUMN AvgOrderValue       HEADING 'AVG ORDER|(RM)'  FORMAT 999,990.00
COLUMN VoucherUsagePct     HEADING 'VOUCHER|USE %'   FORMAT 990.00
COLUMN RedemptionRatePct   HEADING 'REDEEM|RATE %'   FORMAT 990.00
COLUMN ManagementSignal    HEADING 'MANAGEMENT|SIGNAL' FORMAT A15

BREAK ON TierName SKIP 1

WITH
sales_metrics AS (
    SELECT
        v.TierID,
        v.TierName,
        o.BranchID,
        COUNT(DISTINCT v.MemberID) AS ActiveBuyers,
        COUNT(*) AS CompletedOrders,
        SUM(o.GrandTotal) AS TotalSales,
        AVG(o.GrandTotal) AS AvgOrderValue,
        SUM(
            CASE
                WHEN o.VoucherID IS NOT NULL THEN 1
                ELSE 0
            END
        ) AS VoucherOrders
    FROM VW_ZP_MEMBER_PROFILE v
    JOIN Orders o
      ON o.CustomerID = v.CustomerID
    WHERE o.OrderStatus = 'COMPLETED'
      AND o.PaymentStatus = 'PAID'
      AND o.OrderDateTime >= TO_DATE('&p_start_date', 'YYYY-MM-DD')
      AND o.OrderDateTime <  TO_DATE('&p_end_date', 'YYYY-MM-DD') + 1
      AND v.MemberStatus = 'ACTIVE'
    GROUP BY
        v.TierID,
        v.TierName,
        o.BranchID
),
point_metrics AS (
    SELECT
        v.TierID,
        o.BranchID,
        COUNT(
            DISTINCT CASE
                WHEN pt.TransactionType = 'REDEEM'
                 AND pt.Points < 0
                THEN pt.MemberID
            END
        ) AS RedeemingMembers
    FROM Point_Transactions pt
    JOIN VW_ZP_MEMBER_PROFILE v
      ON v.MemberID = pt.MemberID
    JOIN Orders o
      ON o.OrderID = pt.OrderID
    WHERE pt.TransactionDate >= TO_DATE('&p_start_date', 'YYYY-MM-DD')
      AND pt.TransactionDate <  TO_DATE('&p_end_date', 'YYYY-MM-DD') + 1
      AND v.MemberStatus = 'ACTIVE'
    GROUP BY
        v.TierID,
        o.BranchID
),
combined AS (
    SELECT
        s.TierID,
        s.TierName,
        s.BranchID,
        s.ActiveBuyers,
        s.CompletedOrders,
        ROUND(
            s.CompletedOrders / NULLIF(s.ActiveBuyers, 0),
            2
        ) AS OrdersPerBuyer,
        s.TotalSales,
        ROUND(s.AvgOrderValue, 2) AS AvgOrderValue,
        ROUND(
            s.VoucherOrders * 100
            / NULLIF(s.CompletedOrders, 0),
            2
        ) AS VoucherUsagePct,
        ROUND(
            NVL(p.RedeemingMembers, 0) * 100
            / NULLIF(s.ActiveBuyers, 0),
            2
        ) AS RedemptionRatePct
    FROM sales_metrics s
    LEFT JOIN point_metrics p
      ON p.TierID = s.TierID
     AND p.BranchID = s.BranchID
),
benchmarked AS (
    SELECT
        c.*,
        AVG(c.TotalSales) OVER (
            PARTITION BY c.TierName
        ) AS AvgSalesBenchmark,
        AVG(c.OrdersPerBuyer) OVER (
            PARTITION BY c.TierName
        ) AS AvgFrequencyBenchmark,
        AVG(c.RedemptionRatePct) OVER (
            PARTITION BY c.TierName
        ) AS AvgRedemptionBenchmark
    FROM combined c
)
SELECT
    b.TierName,
    DENSE_RANK() OVER (
        PARTITION BY b.TierName
        ORDER BY b.TotalSales DESC
    ) AS PerfRank,
    br.BranchName,
    b.ActiveBuyers,
    b.CompletedOrders,
    b.OrdersPerBuyer,
    b.TotalSales,
    b.AvgOrderValue,
    b.VoucherUsagePct,
    b.RedemptionRatePct,
    CASE
        WHEN b.TotalSales >= b.AvgSalesBenchmark
         AND b.OrdersPerBuyer >= b.AvgFrequencyBenchmark
         AND b.RedemptionRatePct >= b.AvgRedemptionBenchmark
            THEN 'STRONG VALUE'
        WHEN b.OrdersPerBuyer < b.AvgFrequencyBenchmark
         AND b.RedemptionRatePct < b.AvgRedemptionBenchmark
            THEN 'LOW ENGAGEMENT'
        ELSE 'MONITOR'
    END AS ManagementSignal
FROM benchmarked b
JOIN Branches br
  ON br.BranchID = b.BranchID
ORDER BY
    CASE b.TierName
        WHEN 'VIP Member' THEN 1
        WHEN 'Normal Member' THEN 2
        ELSE 3
    END,
    PerfRank,
    br.BranchName;

CLEAR BREAKS
TTITLE OFF
CLEAR COLUMNS

-- ============================================================
-- TASK 4 - QUERY 2
-- TACTICAL: MYKASIH BRANCH UTILIZATION & BENEFICIARY ENGAGEMENT
--
-- Decision supported:
-- Which branches have stronger/weaker repeat MyKasih participation,
-- and how important are MyKasih orders to branch sales?
-- ============================================================

PROMPT
PROMPT TASK 4 - QUERY 2
PROMPT MYKASIH BRANCH UTILIZATION AND BENEFICIARY ENGAGEMENT
PROMPT
PROMPT Management level: TACTICAL
PROMPT Purpose:
PROMPT Compare branch MyKasih participation using beneficiary reach,
PROMPT repeat usage, subsidy value and contribution to branch sales.
PROMPT

ACCEPT p_mk_start_date CHAR DEFAULT '2025-01-01' -
    PROMPT 'Start date [YYYY-MM-DD] (default 2025-01-01): '

ACCEPT p_mk_end_date CHAR DEFAULT '2026-06-30' -
    PROMPT 'End date   [YYYY-MM-DD] (default 2026-06-30): '

TTITLE CENTER 'MYKASIH BRANCH UTILIZATION AND BENEFICIARY ENGAGEMENT' SKIP 1 -
       CENTER 'Tactical Management Analysis' SKIP 1 -
       CENTER 'Period: &p_mk_start_date to &p_mk_end_date' SKIP 2

COLUMN BranchRank            HEADING 'RANK'                 FORMAT 999
COLUMN BranchName            HEADING 'BRANCH'               FORMAT A26
COLUMN BeneficiariesServed   HEADING 'BENEF.|SERVED'        FORMAT 999,990
COLUMN MyKasihOrders         HEADING 'MYKASIH|ORDERS'       FORMAT 999,990
COLUMN OrdersPerBeneficiary  HEADING 'ORDERS/|BENEF.'       FORMAT 990.00
COLUMN RepeatRatePct         HEADING 'REPEAT|RATE %'        FORMAT 990.00
COLUMN TotalSubsidy          HEADING 'SUBSIDY|(RM)'         FORMAT 999,999,990.00
COLUMN AvgSubsidyPerOrder    HEADING 'AVG SUB.|ORDER'       FORMAT 999,990.00
COLUMN SalesSharePct         HEADING 'BRANCH SALES|SHARE %' FORMAT 990.00
COLUMN ManagementSignal      HEADING 'MANAGEMENT|SIGNAL'    FORMAT A15

WITH
eligible_mykasih_orders AS (
    SELECT
        v.OrderID,
        v.BranchID,
        v.CustomerID,
        MAX(v.GrandTotal) AS GrandTotal,
        SUM(v.MyKasihSubsidyAmount) AS OrderSubsidy
    FROM VW_ZP_MYKASIH_USAGE_DETAIL v
    WHERE v.OrderStatus = 'COMPLETED'
      AND v.PaymentStatus = 'PAID'
      AND v.OrderDate >= TO_DATE('&p_mk_start_date', 'YYYY-MM-DD')
      AND v.OrderDate <  TO_DATE('&p_mk_end_date', 'YYYY-MM-DD') + 1
      AND v.OrderDate BETWEEN v.ValidFrom AND v.ValidUntil
    GROUP BY
        v.OrderID,
        v.BranchID,
        v.CustomerID
),
customer_branch_usage AS (
    SELECT
        BranchID,
        CustomerID,
        COUNT(*) AS CustomerMyKasihOrders,
        SUM(OrderSubsidy) AS CustomerSubsidy,
        SUM(GrandTotal) AS CustomerMyKasihSales
    FROM eligible_mykasih_orders
    GROUP BY
        BranchID,
        CustomerID
),
branch_mykasih AS (
    SELECT
        BranchID,
        COUNT(*) AS BeneficiariesServed,
        SUM(CustomerMyKasihOrders) AS MyKasihOrders,
        SUM(
            CASE
                WHEN CustomerMyKasihOrders >= 2 THEN 1
                ELSE 0
            END
        ) AS RepeatBeneficiaries,
        SUM(CustomerSubsidy) AS TotalSubsidy,
        SUM(CustomerMyKasihSales) AS MyKasihSales
    FROM customer_branch_usage
    GROUP BY BranchID
),
branch_sales AS (
    SELECT
        BranchID,
        SUM(GrandTotal) AS TotalBranchSales
    FROM Orders
    WHERE OrderStatus = 'COMPLETED'
      AND PaymentStatus = 'PAID'
      AND OrderDateTime >= TO_DATE('&p_mk_start_date', 'YYYY-MM-DD')
      AND OrderDateTime <  TO_DATE('&p_mk_end_date', 'YYYY-MM-DD') + 1
    GROUP BY BranchID
),
combined AS (
    SELECT
        bm.BranchID,
        bm.BeneficiariesServed,
        bm.MyKasihOrders,
        ROUND(
            bm.MyKasihOrders
            / NULLIF(bm.BeneficiariesServed, 0),
            2
        ) AS OrdersPerBeneficiary,
        ROUND(
            bm.RepeatBeneficiaries * 100
            / NULLIF(bm.BeneficiariesServed, 0),
            2
        ) AS RepeatRatePct,
        bm.TotalSubsidy,
        ROUND(
            bm.TotalSubsidy
            / NULLIF(bm.MyKasihOrders, 0),
            2
        ) AS AvgSubsidyPerOrder,
        ROUND(
            bm.MyKasihSales * 100
            / NULLIF(bs.TotalBranchSales, 0),
            2
        ) AS SalesSharePct
    FROM branch_mykasih bm
    JOIN branch_sales bs
      ON bs.BranchID = bm.BranchID
),
benchmarked AS (
    SELECT
        c.*,
        AVG(c.RepeatRatePct) OVER () AS AvgRepeatRate,
        AVG(c.SalesSharePct) OVER () AS AvgSalesShare
    FROM combined c
)
SELECT
    DENSE_RANK() OVER (
        ORDER BY b.TotalSubsidy DESC
    ) AS BranchRank,
    br.BranchName,
    b.BeneficiariesServed,
    b.MyKasihOrders,
    b.OrdersPerBeneficiary,
    b.RepeatRatePct,
    b.TotalSubsidy,
    b.AvgSubsidyPerOrder,
    b.SalesSharePct,
    CASE
        WHEN b.RepeatRatePct >= b.AvgRepeatRate
         AND b.SalesSharePct >= b.AvgSalesShare
            THEN 'HIGH ENGAGEMENT'
        WHEN b.RepeatRatePct < b.AvgRepeatRate
         AND b.SalesSharePct < b.AvgSalesShare
            THEN 'LOW ENGAGEMENT'
        ELSE 'MONITOR'
    END AS ManagementSignal
FROM benchmarked b
JOIN Branches br
  ON br.BranchID = b.BranchID
ORDER BY
    BranchRank,
    br.BranchName;

TTITLE OFF
CLEAR COLUMNS

UNDEFINE p_start_date
UNDEFINE p_end_date
UNDEFINE p_mk_start_date
UNDEFINE p_mk_end_date
