SET ECHO OFF

PROMPT ============================================================
PROMPT 02 - CREATE VIEWS FOR THE TWO MANAGEMENT QUERIES
PROMPT ============================================================

-- =================================================================
-- VIEW 1: Voucher order details
-- Purpose: reusable joined source for Query 1 and Report 1.
-- =================================================================
CREATE OR REPLACE VIEW VW_VOUCHER_ORDER_DETAILS AS
SELECT
    o.OrderID,
    o.OrderDateTime,
    o.OrderStatus,
    o.PaymentStatus,
    o.CustomerID,
    c.CustomerName,
    o.BranchID,
    b.BranchName,
    o.VoucherID,
    v.VoucherName,
    v.VoucherType,
    v.PointsRequired,
    v.DiscountAmount AS VoucherFaceValue,
    v.MinSpendAmount,
    v.StartDate AS VoucherStartDate,
    v.EndDate AS VoucherEndDate,
    v.Status AS VoucherStatus,
    o.SubtotalAmount,
    o.VoucherDiscountAmount,
    o.MyKasihSubsidyTotal,
    o.GrandTotal
FROM Orders o
JOIN Vouchers v
  ON v.VoucherID = o.VoucherID
JOIN Branches b
  ON b.BranchID = o.BranchID
LEFT JOIN Customers c
  ON c.CustomerID = o.CustomerID
WHERE o.VoucherID IS NOT NULL;

-- =================================================================
-- VIEW 2: One row per order containing after-sales KPIs.
-- Return and feedback data are aggregated separately first so that
-- joining them does not multiply rows and distort totals.
-- =================================================================
CREATE OR REPLACE VIEW VW_AFTERSALES_ORDER_KPI AS
WITH return_agg AS (
    SELECT
        rr.OrderID,
        COUNT(*) AS ReturnRequestCount,
        SUM(
            CASE
                WHEN rr.Status <> 'CANCELLED' THEN 1
                ELSE 0
            END
        ) AS ActiveReturnRequestCount,
        SUM(
            CASE
                WHEN rr.Status IN ('APPROVED', 'COMPLETED')
                THEN rr.QuantityReturned
                ELSE 0
            END
        ) AS ReturnedQuantity,
        SUM(
            CASE
                WHEN rr.Status = 'COMPLETED'
                 AND rr.ResolutionType = 'REFUND'
                THEN NVL(rr.RefundAmount, 0)
                ELSE 0
            END
        ) AS RefundAmount
    FROM Return_Requests rr
    GROUP BY rr.OrderID
),
item_feedback_agg AS (
    SELECT
        f.OrderID,
        COUNT(f.RatingScore) AS ItemRatingCount,
        SUM(NVL(f.RatingScore, 0)) AS ItemRatingTotal
    FROM Feedbacks f
    WHERE f.FeedbackType = 'ITEM_QUALITY'
    GROUP BY f.OrderID
),
delivery_feedback_agg AS (
    SELECT
        d.OrderID,
        COUNT(f.RatingScore) AS DeliveryRatingCount,
        SUM(NVL(f.RatingScore, 0)) AS DeliveryRatingTotal
    FROM Deliveries d
    JOIN Feedbacks f
      ON f.DeliveryID = d.DeliveryID
     AND f.FeedbackType = 'DELIVERY_SERVICE'
    GROUP BY d.OrderID
)
SELECT
    o.OrderID,
    o.OrderDateTime,
    o.OrderStatus,
    o.PaymentStatus,
    o.FulfillmentType,
    o.CustomerID,
    o.BranchID,
    b.BranchName,
    o.SubtotalAmount,
    o.VoucherDiscountAmount,
    o.MyKasihSubsidyTotal,
    o.GrandTotal,
    NVL(r.ReturnRequestCount, 0) AS ReturnRequestCount,
    NVL(r.ActiveReturnRequestCount, 0) AS ActiveReturnRequestCount,
    NVL(r.ReturnedQuantity, 0) AS ReturnedQuantity,
    NVL(r.RefundAmount, 0) AS RefundAmount,
    NVL(i.ItemRatingCount, 0) AS ItemRatingCount,
    NVL(i.ItemRatingTotal, 0) AS ItemRatingTotal,
    NVL(df.DeliveryRatingCount, 0) AS DeliveryRatingCount,
    NVL(df.DeliveryRatingTotal, 0) AS DeliveryRatingTotal
FROM Orders o
JOIN Branches b
  ON b.BranchID = o.BranchID
LEFT JOIN return_agg r
  ON r.OrderID = o.OrderID
LEFT JOIN item_feedback_agg i
  ON i.OrderID = o.OrderID
LEFT JOIN delivery_feedback_agg df
  ON df.OrderID = o.OrderID;

PROMPT Views created successfully.
