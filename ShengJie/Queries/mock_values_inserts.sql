-- Orders and Ordered_Items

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
    'guest', 
    '+60123456789', 
    'noguest@guest.com',
    'DELIVERY', 
    TO_TIMESTAMP('2026-07-15 09:30:00', 'YYYY-MM-DD HH24:MI:SS'), 
    'IN_PROGRESS',
    97.00, 
    0.00, 
    0.00, 
    97.00,
    'CARD', 
    'PAID', 
    TO_TIMESTAMP('2026-07-15 09:32:15', 'YYYY-MM-DD HH24:MI:SS'),
    NULL, 
    'B001', 
    NULL, 
    'S0006'
);


INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90000', 'I0001', 4, 15.5, 0.00, 62.00
);

INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90000', 'I0002', 2, 17.5, 0.00, 35.00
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
    NULL, 
    NULL, 
    NULL,
    'DELIVERY', 
    TO_TIMESTAMP('2026-07-16 10:45:00', 'YYYY-MM-DD HH24:MI:SS'), 
    'IN_PROGRESS',
    80.00, 
    0.00, 
    0.00, 
    80.00,
    'ONLINE_BANKING', 
    'PAID', 
    TO_TIMESTAMP('2026-07-16 10:48:00', 'YYYY-MM-DD HH24:MI:SS'),
    'C0102', 
    'B002', 
    NULL, 
    'S0014'
);


INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90001', 'I0003', 10, 3.5, 0.00, 35.00
);


INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90001', 'I0004', 12, 2.50, 0.00, 30.00
);


INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90001', 'I0005', 3, 5.00, 0.00, 15.00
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
    'O90002', 
    NULL, 
    NULL, 
    NULL,
    'DELIVERY', 
    TO_TIMESTAMP('2026-08-15 12:15:00', 'YYYY-MM-DD HH24:MI:SS'), 
    'IN_PROGRESS',
    67.00, 
    0.00, 
    58.00, 
    9.00,
    'MYKASIH', 
    'PAID', 
    TO_TIMESTAMP('2026-08-15 12:17:30', 'YYYY-MM-DD HH24:MI:SS'),
    'C0145', 
    'B007', 
    NULL, 
    'S0055'
);


INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90002', 'I0051', 13, 2.50, 32.50, 0.00
);

INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90002', 'I0052', 3, 3.00, 0.00, 9.00
);

INSERT INTO Ordered_Items (
    OrderID, ItemID, Quantity, UnitPrice, MyKasihSubsidyAmount, LineTotal
) VALUES (
    'O90002', 'I0053', 3, 9.00, 27.00, 0.00
);

COMMIT;



-- Purchase_Orders and Purchase_Order_Items

-- ====================================================================
-- Purchase Order 1: PO9000 (Status: RECEIVED)
-- Supplier: SUP002 (Sinar Padi Enterprise)
-- Staff: S0004 (Hassan Ibrahim - Stock Staff)
-- Total Amount: 700.00 + 620.00 + 300.00 = 1620.00
-- ====================================================================

INSERT INTO Purchase_Orders (
    PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID
) VALUES (
    'PO9000',
    TO_DATE('2026-03-01', 'YYYY-MM-DD'),
    TO_DATE('2026-03-05', 'YYYY-MM-DD'),
    TO_DATE('2026-03-05', 'YYYY-MM-DD'),
    1620.00,
    'APPROVED',
    'SUP002',
    'S0004'
);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9000', 'I0001', 50, 0, 14.00, 700.00);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9000', 'I0002', 40, 0, 15.50, 620.00);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9000', 'I0003', 100, 0, 3.00, 300.00);


-- ====================================================================
-- Purchase Order 2: PO9001 (Status: APPROVED)
-- Supplier: SUP001 (Dairy Fresh Sdn Bhd)
-- Staff: S0012 (Ali Ibrahim - Stock Staff)
-- Total Amount: 480.00 + 350.00 + 160.00 = 990.00
-- ====================================================================

INSERT INTO Purchase_Orders (
    PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID
) VALUES (
    'PO9001',
    TO_DATE('2026-04-10', 'YYYY-MM-DD'),
    TO_DATE('2026-04-15', 'YYYY-MM-DD'),
    NULL,
    990.00,
    'APPROVED',
    'SUP001',
    'S0012'
);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9001', 'I0053', 60, 0, 8.00, 480.00);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9001', 'I0054', 50, 0, 7.00, 350.00);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9001', 'I0056', 80, 0, 2.00, 160.00);


-- ====================================================================
-- Purchase Order 3: PO9002 (Status: PENDING)
-- Supplier: SUP005 (Clean & Clear Resources)
-- Staff: S0020 (Azman Ahmad - Stock Staff)
-- Total Amount: 180.00 + 180.00 + 150.00 = 510.00
-- ====================================================================

INSERT INTO Purchase_Orders (
    PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID
) VALUES (
    'PO9002',
    TO_DATE('2026-05-01', 'YYYY-MM-DD'),
    TO_DATE('2026-05-08', 'YYYY-MM-DD'),
    NULL,
    510.00,
    'PENDING',
    'SUP005',
    'S0020'
);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9002', 'I0089', 30, 0, 6.00, 180.00);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9002', 'I0090', 40, 0, 4.50, 180.00);

INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO9002', 'I0092', 25, 0, 6.00, 150.00);

COMMIT;

delete from Purchase_Order_Items where (PurchaseOrderID, ItemID) in (
('PO9000', 'I0001'),
('PO9000', 'I0002'),
('PO9000', 'I0003'),
('PO9001', 'I0053'),
('PO9001', 'I0054'),
('PO9001', 'I0056'),
('PO9002', 'I0089'),
('PO9002', 'I0090'),
('PO9002', 'I0092'));
 
delete from Purchase_Orders where PurchaseOrderID in ('PO9002', 'PO9001', 'PO9000');
