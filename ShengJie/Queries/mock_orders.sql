-- ============================================================================
-- ORDER 1: Registered Member Delivery Order (With Voucher Discount)
-- Note: Under CK_Orders_Customer_Contact, registered orders leave contact info NULL.
-- ============================================================================

INSERT INTO Orders (
    OrderID, ContactName, ContactPhone, ContactEmail,
    FulfillmentType, OrderDateTime, OrderStatus,
    SubtotalAmount, VoucherDiscountAmount, MyKasihSubsidyTotal, GrandTotal,
    PaymentMethod, PaymentStatus, PaymentDateTime,
    CustomerID, BranchID, VoucherID, StaffID
) VALUES (
    'O90000', 
    NULL, 
    NULL, 
    NULL,
    'DELIVERY', 
    TO_TIMESTAMP('2026-03-15 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 
    'OUT_FOR_DELIVERY',
    93.90, 
    0.00, 
    0.00, 
    93.90,
    'CARD', 
    'PAID', 
    TO_TIMESTAMP('2026-03-15 09:32:15', 'YYYY-MM-DD HH24:MI:SS'),
    NULL, 
    'B001', 
    NULL, 
    'S0006'
);

-- Items for ORD0000101:
-- 1. Fragrant Rice 5kg: 2 bags @ RM 32.50 = RM 65.00
INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90000', 'ITM00001', 2, 15.5, 0.00, 65.00
);

-- 2. Cooking Oil 5kg: 1 bottle @ RM 28.90 = RM 28.90
INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90000', 'ITM00002', 1, 28.90, 0.00, 28.90
);


-- ============================================================================
-- ORDER 2: Guest Delivery Order
-- Note: CK_Orders_Customer_Contact & CK_Orders_Guest_Contact require valid guest 
--       details and disallow vouchers/subsidies (CK_Orders_Guest_Benefit).
-- ============================================================================

INSERT INTO Orders (
    OrderID, ContactName, ContactPhone, ContactEmail,
    FulfillmentType, OrderDateTime, OrderStatus,
    SubtotalAmount, VoucherDiscountAmount, MyKasihSubsidyTotal, GrandTotal,
    PaymentMethod, PaymentStatus, PaymentDateTime,
    CustomerID, BranchID, VoucherID, StaffID
) VALUES (
    'O90001', 
    'Chew Zhi Hao', 
    '+60133342643', 
    NULL,
    'DELIVERY', 
    TO_TIMESTAMP('2026-03-16 10:45:00', 'YYYY-MM-DD HH24:MI:SS'), 
    'IN_PROGRESS',
    80.30, 
    10.00, 
    0.00, 
    70.30,
    'ONLINE_BANKING', 
    'PAID', 
    TO_TIMESTAMP('2026-03-16 10:48:00', 'YYYY-MM-DD HH24:MI:SS'),
    'C0102', 
    'B002', 
    'V038', 
    'S0014'
);

-- Items for ORD0000102:
-- 1. Fresh Whole Chicken: 2 pcs @ RM 18.50 = RM 37.00
INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'ORD0000102', 'ITM00003', 2, 18.50, 0.00, 37.00
);

-- 2. Full Cream Milk 1L: 4 boxes @ RM 7.20 = RM 28.80
INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'ORD0000102', 'ITM00004', 4, 7.20, 0.00, 28.80
);

-- 3. Grade A Eggs 30s: 1 pack @ RM 14.50 = RM 14.50
INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'ORD0000102', 'ITM00005', 1, 14.50, 0.00, 14.50
);


-- ============================================================================
-- ORDER 3: Registered Member Delivery Order (With MyKasih Welfare Subsidy)
-- Note: Subsidized items offset line total (LineTotal = (Qty * UnitPrice) - Subsidy).
-- ============================================================================

INSERT INTO Orders (
    OrderID, ContactName, ContactPhone, ContactEmail,
    FulfillmentType, OrderDateTime, OrderStatus,
    SubtotalAmount, VoucherDiscountAmount, MyKasihSubsidyTotal, GrandTotal,
    PaymentMethod, PaymentStatus, PaymentDateTime,
    CustomerID, BranchID, VoucherID, StaffID
) VALUES (
    'ORD0000103', 
    NULL, 
    NULL, 
    NULL,
    'DELIVERY', 
    TIMESTAMP '2026-08-15 12:15:00', 
    'IN_PROGRESS',
    67.00, 
    0.00, 
    43.00, 
    24.00,
    'MYKASIH', 
    'PAID', 
    TIMESTAMP '2026-08-15 12:17:30',
    'CUST00002', 
    'BRN00002', 
    NULL, 
    'STF00003'
);

-- Items for ORD0000103:
-- 1. Fragrant Rice 5kg: 1 bag @ RM 32.50 (100% MyKasih subsidized -> LineTotal = RM 0.00)
INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'ORD0000103', 'ITM00001', 1, 32.50, 32.50, 0.00
);

-- 2. Wheat Flour 1kg: 3 packs @ RM 3.50 = RM 10.50 (100% MyKasih subsidized -> LineTotal = RM 0.00)
INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'ORD0000103', 'ITM00006', 3, 3.50, 10.50, 0.00
);

-- 3. Non-Subsidized Household Snack: 2 boxes @ RM 12.00 = RM 24.00 (Customer pays remaining RM 24.00)
INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'ORD0000103', 'ITM00007', 2, 12.00, 0.00, 24.00
);

COMMIT;