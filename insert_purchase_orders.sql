-- ==========================================================
-- Synthetic Purchase_Orders & Purchase_Order_Items
-- Snapshot: 2026-06-30   Seed: 3183
-- PO IDs are chronological: PO0001 = earliest order
-- ==========================================================

-- ── Purchase_Orders ──
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0001', TO_DATE('2024-01-05', 'YYYY-MM-DD'), TO_DATE('2024-01-08', 'YYYY-MM-DD'), TO_DATE('2024-01-07', 'YYYY-MM-DD'), 8704.65, 'RECEIVED', 'SUP002', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0002', TO_DATE('2024-01-08', 'YYYY-MM-DD'), TO_DATE('2024-01-11', 'YYYY-MM-DD'), TO_DATE('2024-01-10', 'YYYY-MM-DD'), 1517.53, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0003', TO_DATE('2024-01-12', 'YYYY-MM-DD'), TO_DATE('2024-01-15', 'YYYY-MM-DD'), TO_DATE('2024-01-13', 'YYYY-MM-DD'), 1547.13, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0004', TO_DATE('2024-01-14', 'YYYY-MM-DD'), TO_DATE('2024-01-19', 'YYYY-MM-DD'), TO_DATE('2024-01-20', 'YYYY-MM-DD'), 4668.49, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0005', TO_DATE('2024-01-14', 'YYYY-MM-DD'), TO_DATE('2024-01-17', 'YYYY-MM-DD'), TO_DATE('2024-01-18', 'YYYY-MM-DD'), 3873.03, 'RECEIVED', 'SUP002', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0006', TO_DATE('2024-01-17', 'YYYY-MM-DD'), TO_DATE('2024-01-22', 'YYYY-MM-DD'), TO_DATE('2024-01-25', 'YYYY-MM-DD'), 2930.92, 'RECEIVED', 'SUP006', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0007', TO_DATE('2024-01-22', 'YYYY-MM-DD'), TO_DATE('2024-01-27', 'YYYY-MM-DD'), TO_DATE('2024-01-29', 'YYYY-MM-DD'), 9928.31, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0008', TO_DATE('2024-01-23', 'YYYY-MM-DD'), TO_DATE('2024-01-26', 'YYYY-MM-DD'), TO_DATE('2024-01-24', 'YYYY-MM-DD'), 414.68, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0009', TO_DATE('2024-01-31', 'YYYY-MM-DD'), TO_DATE('2024-02-07', 'YYYY-MM-DD'), TO_DATE('2024-02-10', 'YYYY-MM-DD'), 3624.38, 'RECEIVED', 'SUP009', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0010', TO_DATE('2024-02-07', 'YYYY-MM-DD'), TO_DATE('2024-02-12', 'YYYY-MM-DD'), TO_DATE('2024-02-15', 'YYYY-MM-DD'), 2522.71, 'RECEIVED', 'SUP005', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0011', TO_DATE('2024-02-12', 'YYYY-MM-DD'), TO_DATE('2024-02-15', 'YYYY-MM-DD'), TO_DATE('2024-02-14', 'YYYY-MM-DD'), 7660.33, 'RECEIVED', 'SUP002', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0012', TO_DATE('2024-02-16', 'YYYY-MM-DD'), TO_DATE('2024-02-21', 'YYYY-MM-DD'), TO_DATE('2024-02-22', 'YYYY-MM-DD'), 4716.52, 'RECEIVED', 'SUP007', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0013', TO_DATE('2024-02-16', 'YYYY-MM-DD'), TO_DATE('2024-02-21', 'YYYY-MM-DD'), TO_DATE('2024-02-24', 'YYYY-MM-DD'), 7646.29, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0014', TO_DATE('2024-02-16', 'YYYY-MM-DD'), TO_DATE('2024-02-19', 'YYYY-MM-DD'), TO_DATE('2024-02-20', 'YYYY-MM-DD'), 9344.82, 'RECEIVED', 'SUP002', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0015', TO_DATE('2024-02-16', 'YYYY-MM-DD'), TO_DATE('2024-02-21', 'YYYY-MM-DD'), TO_DATE('2024-02-23', 'YYYY-MM-DD'), 904.03, 'RECEIVED', 'SUP005', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0016', TO_DATE('2024-02-16', 'YYYY-MM-DD'), TO_DATE('2024-02-21', 'YYYY-MM-DD'), TO_DATE('2024-02-22', 'YYYY-MM-DD'), 1413.07, 'RECEIVED', 'SUP004', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0017', TO_DATE('2024-02-20', 'YYYY-MM-DD'), TO_DATE('2024-02-23', 'YYYY-MM-DD'), TO_DATE('2024-02-21', 'YYYY-MM-DD'), 1423.75, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0018', TO_DATE('2024-02-21', 'YYYY-MM-DD'), TO_DATE('2024-02-24', 'YYYY-MM-DD'), TO_DATE('2024-02-25', 'YYYY-MM-DD'), 457.75, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0019', TO_DATE('2024-02-24', 'YYYY-MM-DD'), TO_DATE('2024-02-29', 'YYYY-MM-DD'), TO_DATE('2024-02-28', 'YYYY-MM-DD'), 1619.59, 'RECEIVED', 'SUP004', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0020', TO_DATE('2024-03-04', 'YYYY-MM-DD'), TO_DATE('2024-03-09', 'YYYY-MM-DD'), TO_DATE('2024-03-08', 'YYYY-MM-DD'), 2718.42, 'RECEIVED', 'SUP005', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0021', TO_DATE('2024-03-06', 'YYYY-MM-DD'), TO_DATE('2024-03-09', 'YYYY-MM-DD'), TO_DATE('2024-03-09', 'YYYY-MM-DD'), 1718.45, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0022', TO_DATE('2024-03-07', 'YYYY-MM-DD'), TO_DATE('2024-03-12', 'YYYY-MM-DD'), TO_DATE('2024-03-13', 'YYYY-MM-DD'), 1508.32, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0023', TO_DATE('2024-03-15', 'YYYY-MM-DD'), TO_DATE('2024-03-20', 'YYYY-MM-DD'), TO_DATE('2024-03-21', 'YYYY-MM-DD'), 2278.79, 'RECEIVED', 'SUP011', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0024', TO_DATE('2024-03-21', 'YYYY-MM-DD'), TO_DATE('2024-03-24', 'YYYY-MM-DD'), TO_DATE('2024-03-23', 'YYYY-MM-DD'), 1602.85, 'RECEIVED', 'SUP003', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0025', TO_DATE('2024-03-25', 'YYYY-MM-DD'), TO_DATE('2024-03-30', 'YYYY-MM-DD'), TO_DATE('2024-03-29', 'YYYY-MM-DD'), 2740.29, 'RECEIVED', 'SUP005', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0026', TO_DATE('2024-03-26', 'YYYY-MM-DD'), TO_DATE('2024-04-01', 'YYYY-MM-DD'), TO_DATE('2024-04-02', 'YYYY-MM-DD'), 3955.49, 'RECEIVED', 'SUP012', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0027', TO_DATE('2024-03-27', 'YYYY-MM-DD'), TO_DATE('2024-04-01', 'YYYY-MM-DD'), TO_DATE('2024-04-02', 'YYYY-MM-DD'), 2742.49, 'RECEIVED', 'SUP007', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0028', TO_DATE('2024-03-28', 'YYYY-MM-DD'), TO_DATE('2024-04-02', 'YYYY-MM-DD'), TO_DATE('2024-04-02', 'YYYY-MM-DD'), 3083.04, 'RECEIVED', 'SUP007', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0029', TO_DATE('2024-04-01', 'YYYY-MM-DD'), TO_DATE('2024-04-06', 'YYYY-MM-DD'), TO_DATE('2024-04-09', 'YYYY-MM-DD'), 929.5, 'RECEIVED', 'SUP004', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0030', TO_DATE('2024-04-03', 'YYYY-MM-DD'), TO_DATE('2024-04-06', 'YYYY-MM-DD'), TO_DATE('2024-04-06', 'YYYY-MM-DD'), 1735.5, 'RECEIVED', 'SUP001', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0031', TO_DATE('2024-04-04', 'YYYY-MM-DD'), TO_DATE('2024-04-07', 'YYYY-MM-DD'), TO_DATE('2024-04-06', 'YYYY-MM-DD'), 5546.4, 'RECEIVED', 'SUP001', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0032', TO_DATE('2024-04-04', 'YYYY-MM-DD'), TO_DATE('2024-04-07', 'YYYY-MM-DD'), TO_DATE('2024-04-05', 'YYYY-MM-DD'), 1799.02, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0033', TO_DATE('2024-04-04', 'YYYY-MM-DD'), TO_DATE('2024-04-07', 'YYYY-MM-DD'), TO_DATE('2024-04-05', 'YYYY-MM-DD'), 7941.27, 'RECEIVED', 'SUP002', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0034', TO_DATE('2024-04-13', 'YYYY-MM-DD'), TO_DATE('2024-04-18', 'YYYY-MM-DD'), TO_DATE('2024-04-20', 'YYYY-MM-DD'), 2279.0, 'RECEIVED', 'SUP008', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0035', TO_DATE('2024-04-15', 'YYYY-MM-DD'), TO_DATE('2024-04-18', 'YYYY-MM-DD'), TO_DATE('2024-04-19', 'YYYY-MM-DD'), 1002.61, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0036', TO_DATE('2024-04-20', 'YYYY-MM-DD'), TO_DATE('2024-04-27', 'YYYY-MM-DD'), TO_DATE('2024-05-01', 'YYYY-MM-DD'), 384.14, 'RECEIVED', 'SUP010', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0037', TO_DATE('2024-04-29', 'YYYY-MM-DD'), TO_DATE('2024-05-04', 'YYYY-MM-DD'), TO_DATE('2024-05-07', 'YYYY-MM-DD'), 600.04, 'RECEIVED', 'SUP005', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0038', TO_DATE('2024-05-04', 'YYYY-MM-DD'), TO_DATE('2024-05-07', 'YYYY-MM-DD'), TO_DATE('2024-05-06', 'YYYY-MM-DD'), 6721.11, 'RECEIVED', 'SUP002', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0039', TO_DATE('2024-05-06', 'YYYY-MM-DD'), TO_DATE('2024-05-09', 'YYYY-MM-DD'), TO_DATE('2024-05-08', 'YYYY-MM-DD'), 3132.16, 'RECEIVED', 'SUP002', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0040', TO_DATE('2024-05-14', 'YYYY-MM-DD'), TO_DATE('2024-05-19', 'YYYY-MM-DD'), TO_DATE('2024-05-21', 'YYYY-MM-DD'), 8419.38, 'RECEIVED', 'SUP008', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0041', TO_DATE('2024-05-20', 'YYYY-MM-DD'), TO_DATE('2024-05-23', 'YYYY-MM-DD'), NULL, 1026.18, 'CANCELLED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0042', TO_DATE('2024-05-21', 'YYYY-MM-DD'), TO_DATE('2024-05-26', 'YYYY-MM-DD'), TO_DATE('2024-05-29', 'YYYY-MM-DD'), 570.06, 'RECEIVED', 'SUP004', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0043', TO_DATE('2024-05-23', 'YYYY-MM-DD'), TO_DATE('2024-05-30', 'YYYY-MM-DD'), TO_DATE('2024-06-03', 'YYYY-MM-DD'), 1442.47, 'RECEIVED', 'SUP009', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0044', TO_DATE('2024-05-24', 'YYYY-MM-DD'), TO_DATE('2024-05-29', 'YYYY-MM-DD'), TO_DATE('2024-06-01', 'YYYY-MM-DD'), 6933.12, 'RECEIVED', 'SUP008', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0045', TO_DATE('2024-06-01', 'YYYY-MM-DD'), TO_DATE('2024-06-04', 'YYYY-MM-DD'), TO_DATE('2024-06-04', 'YYYY-MM-DD'), 5200.53, 'RECEIVED', 'SUP002', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0046', TO_DATE('2024-06-03', 'YYYY-MM-DD'), TO_DATE('2024-06-08', 'YYYY-MM-DD'), TO_DATE('2024-06-09', 'YYYY-MM-DD'), 5213.04, 'RECEIVED', 'SUP006', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0047', TO_DATE('2024-06-13', 'YYYY-MM-DD'), TO_DATE('2024-06-18', 'YYYY-MM-DD'), TO_DATE('2024-06-19', 'YYYY-MM-DD'), 5962.09, 'RECEIVED', 'SUP011', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0048', TO_DATE('2024-06-27', 'YYYY-MM-DD'), TO_DATE('2024-06-30', 'YYYY-MM-DD'), TO_DATE('2024-06-30', 'YYYY-MM-DD'), 3279.48, 'RECEIVED', 'SUP001', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0049', TO_DATE('2024-06-27', 'YYYY-MM-DD'), TO_DATE('2024-07-02', 'YYYY-MM-DD'), TO_DATE('2024-07-03', 'YYYY-MM-DD'), 2863.83, 'RECEIVED', 'SUP007', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0050', TO_DATE('2024-06-28', 'YYYY-MM-DD'), TO_DATE('2024-07-03', 'YYYY-MM-DD'), TO_DATE('2024-07-06', 'YYYY-MM-DD'), 2692.53, 'RECEIVED', 'SUP008', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0051', TO_DATE('2024-06-30', 'YYYY-MM-DD'), TO_DATE('2024-07-07', 'YYYY-MM-DD'), TO_DATE('2024-07-12', 'YYYY-MM-DD'), 1344.03, 'RECEIVED', 'SUP009', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0052', TO_DATE('2024-07-03', 'YYYY-MM-DD'), TO_DATE('2024-07-08', 'YYYY-MM-DD'), TO_DATE('2024-07-12', 'YYYY-MM-DD'), 7474.6, 'RECEIVED', 'SUP011', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0053', TO_DATE('2024-07-10', 'YYYY-MM-DD'), TO_DATE('2024-07-15', 'YYYY-MM-DD'), TO_DATE('2024-07-15', 'YYYY-MM-DD'), 4565.05, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0054', TO_DATE('2024-07-10', 'YYYY-MM-DD'), TO_DATE('2024-07-15', 'YYYY-MM-DD'), TO_DATE('2024-07-18', 'YYYY-MM-DD'), 6188.38, 'RECEIVED', 'SUP005', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0055', TO_DATE('2024-07-11', 'YYYY-MM-DD'), TO_DATE('2024-07-16', 'YYYY-MM-DD'), NULL, 3200.58, 'CANCELLED', 'SUP005', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0056', TO_DATE('2024-07-17', 'YYYY-MM-DD'), TO_DATE('2024-07-20', 'YYYY-MM-DD'), TO_DATE('2024-07-18', 'YYYY-MM-DD'), 5756.08, 'RECEIVED', 'SUP002', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0057', TO_DATE('2024-07-20', 'YYYY-MM-DD'), TO_DATE('2024-07-25', 'YYYY-MM-DD'), TO_DATE('2024-07-28', 'YYYY-MM-DD'), 3582.54, 'RECEIVED', 'SUP006', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0058', TO_DATE('2024-07-29', 'YYYY-MM-DD'), TO_DATE('2024-08-03', 'YYYY-MM-DD'), TO_DATE('2024-08-04', 'YYYY-MM-DD'), 9948.88, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0059', TO_DATE('2024-08-06', 'YYYY-MM-DD'), TO_DATE('2024-08-09', 'YYYY-MM-DD'), TO_DATE('2024-08-10', 'YYYY-MM-DD'), 6064.51, 'RECEIVED', 'SUP001', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0060', TO_DATE('2024-08-07', 'YYYY-MM-DD'), TO_DATE('2024-08-14', 'YYYY-MM-DD'), TO_DATE('2024-08-19', 'YYYY-MM-DD'), 2921.73, 'RECEIVED', 'SUP010', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0061', TO_DATE('2024-08-11', 'YYYY-MM-DD'), TO_DATE('2024-08-16', 'YYYY-MM-DD'), TO_DATE('2024-08-18', 'YYYY-MM-DD'), 2800.1, 'RECEIVED', 'SUP004', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0062', TO_DATE('2024-08-14', 'YYYY-MM-DD'), TO_DATE('2024-08-21', 'YYYY-MM-DD'), TO_DATE('2024-08-26', 'YYYY-MM-DD'), 1754.57, 'RECEIVED', 'SUP010', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0063', TO_DATE('2024-08-22', 'YYYY-MM-DD'), TO_DATE('2024-08-25', 'YYYY-MM-DD'), TO_DATE('2024-08-26', 'YYYY-MM-DD'), 995.66, 'RECEIVED', 'SUP003', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0064', TO_DATE('2024-08-23', 'YYYY-MM-DD'), TO_DATE('2024-08-26', 'YYYY-MM-DD'), TO_DATE('2024-08-25', 'YYYY-MM-DD'), 2281.6, 'RECEIVED', 'SUP001', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0065', TO_DATE('2024-08-29', 'YYYY-MM-DD'), TO_DATE('2024-09-01', 'YYYY-MM-DD'), TO_DATE('2024-08-31', 'YYYY-MM-DD'), 1990.77, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0066', TO_DATE('2024-09-11', 'YYYY-MM-DD'), TO_DATE('2024-09-14', 'YYYY-MM-DD'), TO_DATE('2024-09-12', 'YYYY-MM-DD'), 5199.58, 'RECEIVED', 'SUP001', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0067', TO_DATE('2024-09-11', 'YYYY-MM-DD'), TO_DATE('2024-09-16', 'YYYY-MM-DD'), TO_DATE('2024-09-16', 'YYYY-MM-DD'), 2922.32, 'RECEIVED', 'SUP006', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0068', TO_DATE('2024-09-13', 'YYYY-MM-DD'), TO_DATE('2024-09-18', 'YYYY-MM-DD'), TO_DATE('2024-09-17', 'YYYY-MM-DD'), 11829.06, 'RECEIVED', 'SUP008', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0069', TO_DATE('2024-09-14', 'YYYY-MM-DD'), TO_DATE('2024-09-17', 'YYYY-MM-DD'), TO_DATE('2024-09-15', 'YYYY-MM-DD'), 567.78, 'RECEIVED', 'SUP003', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0070', TO_DATE('2024-09-21', 'YYYY-MM-DD'), TO_DATE('2024-09-24', 'YYYY-MM-DD'), TO_DATE('2024-09-22', 'YYYY-MM-DD'), 8171.57, 'RECEIVED', 'SUP002', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0071', TO_DATE('2024-09-27', 'YYYY-MM-DD'), TO_DATE('2024-10-02', 'YYYY-MM-DD'), TO_DATE('2024-10-04', 'YYYY-MM-DD'), 3839.05, 'RECEIVED', 'SUP007', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0072', TO_DATE('2024-09-30', 'YYYY-MM-DD'), TO_DATE('2024-10-05', 'YYYY-MM-DD'), TO_DATE('2024-10-06', 'YYYY-MM-DD'), 5229.44, 'RECEIVED', 'SUP005', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0073', TO_DATE('2024-10-09', 'YYYY-MM-DD'), TO_DATE('2024-10-14', 'YYYY-MM-DD'), TO_DATE('2024-10-13', 'YYYY-MM-DD'), 5156.7, 'RECEIVED', 'SUP007', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0074', TO_DATE('2024-10-09', 'YYYY-MM-DD'), TO_DATE('2024-10-12', 'YYYY-MM-DD'), TO_DATE('2024-10-10', 'YYYY-MM-DD'), 4476.35, 'RECEIVED', 'SUP002', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0075', TO_DATE('2024-10-09', 'YYYY-MM-DD'), TO_DATE('2024-10-14', 'YYYY-MM-DD'), TO_DATE('2024-10-13', 'YYYY-MM-DD'), 5606.55, 'RECEIVED', 'SUP006', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0076', TO_DATE('2024-10-12', 'YYYY-MM-DD'), TO_DATE('2024-10-17', 'YYYY-MM-DD'), TO_DATE('2024-10-19', 'YYYY-MM-DD'), 1227.62, 'RECEIVED', 'SUP006', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0077', TO_DATE('2024-10-17', 'YYYY-MM-DD'), TO_DATE('2024-10-22', 'YYYY-MM-DD'), TO_DATE('2024-10-24', 'YYYY-MM-DD'), 8441.39, 'RECEIVED', 'SUP008', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0078', TO_DATE('2024-10-25', 'YYYY-MM-DD'), TO_DATE('2024-10-30', 'YYYY-MM-DD'), TO_DATE('2024-10-30', 'YYYY-MM-DD'), 3386.62, 'RECEIVED', 'SUP005', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0079', TO_DATE('2024-10-26', 'YYYY-MM-DD'), TO_DATE('2024-10-31', 'YYYY-MM-DD'), TO_DATE('2024-11-02', 'YYYY-MM-DD'), 5257.24, 'RECEIVED', 'SUP007', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0080', TO_DATE('2024-10-31', 'YYYY-MM-DD'), TO_DATE('2024-11-03', 'YYYY-MM-DD'), TO_DATE('2024-11-02', 'YYYY-MM-DD'), 928.92, 'RECEIVED', 'SUP001', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0081', TO_DATE('2024-11-05', 'YYYY-MM-DD'), TO_DATE('2024-11-08', 'YYYY-MM-DD'), TO_DATE('2024-11-07', 'YYYY-MM-DD'), 5176.04, 'RECEIVED', 'SUP001', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0082', TO_DATE('2024-11-06', 'YYYY-MM-DD'), TO_DATE('2024-11-11', 'YYYY-MM-DD'), TO_DATE('2024-11-11', 'YYYY-MM-DD'), 308.94, 'RECEIVED', 'SUP005', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0083', TO_DATE('2024-11-08', 'YYYY-MM-DD'), TO_DATE('2024-11-13', 'YYYY-MM-DD'), NULL, 1410.24, 'CANCELLED', 'SUP004', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0084', TO_DATE('2024-11-13', 'YYYY-MM-DD'), TO_DATE('2024-11-18', 'YYYY-MM-DD'), TO_DATE('2024-11-17', 'YYYY-MM-DD'), 1564.63, 'RECEIVED', 'SUP007', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0085', TO_DATE('2024-11-17', 'YYYY-MM-DD'), TO_DATE('2024-11-22', 'YYYY-MM-DD'), TO_DATE('2024-11-22', 'YYYY-MM-DD'), 1422.2, 'RECEIVED', 'SUP006', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0086', TO_DATE('2024-11-17', 'YYYY-MM-DD'), TO_DATE('2024-11-22', 'YYYY-MM-DD'), TO_DATE('2024-11-23', 'YYYY-MM-DD'), 2438.92, 'RECEIVED', 'SUP005', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0087', TO_DATE('2024-11-24', 'YYYY-MM-DD'), TO_DATE('2024-11-27', 'YYYY-MM-DD'), TO_DATE('2024-11-26', 'YYYY-MM-DD'), 4963.83, 'RECEIVED', 'SUP002', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0088', TO_DATE('2024-11-25', 'YYYY-MM-DD'), TO_DATE('2024-11-30', 'YYYY-MM-DD'), TO_DATE('2024-11-30', 'YYYY-MM-DD'), 2864.63, 'RECEIVED', 'SUP007', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0089', TO_DATE('2024-11-29', 'YYYY-MM-DD'), TO_DATE('2024-12-06', 'YYYY-MM-DD'), TO_DATE('2024-12-08', 'YYYY-MM-DD'), 1638.89, 'RECEIVED', 'SUP009', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0090', TO_DATE('2024-12-05', 'YYYY-MM-DD'), TO_DATE('2024-12-08', 'YYYY-MM-DD'), TO_DATE('2024-12-09', 'YYYY-MM-DD'), 6981.31, 'RECEIVED', 'SUP002', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0091', TO_DATE('2024-12-13', 'YYYY-MM-DD'), TO_DATE('2024-12-16', 'YYYY-MM-DD'), TO_DATE('2024-12-17', 'YYYY-MM-DD'), 8458.27, 'RECEIVED', 'SUP001', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0092', TO_DATE('2024-12-15', 'YYYY-MM-DD'), TO_DATE('2024-12-18', 'YYYY-MM-DD'), TO_DATE('2024-12-18', 'YYYY-MM-DD'), 8119.05, 'RECEIVED', 'SUP001', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0093', TO_DATE('2024-12-15', 'YYYY-MM-DD'), TO_DATE('2024-12-18', 'YYYY-MM-DD'), TO_DATE('2024-12-17', 'YYYY-MM-DD'), 1965.03, 'RECEIVED', 'SUP001', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0094', TO_DATE('2024-12-17', 'YYYY-MM-DD'), TO_DATE('2024-12-22', 'YYYY-MM-DD'), TO_DATE('2024-12-21', 'YYYY-MM-DD'), 466.94, 'RECEIVED', 'SUP004', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0095', TO_DATE('2024-12-25', 'YYYY-MM-DD'), TO_DATE('2024-12-30', 'YYYY-MM-DD'), TO_DATE('2025-01-01', 'YYYY-MM-DD'), 6535.66, 'RECEIVED', 'SUP006', 'S0034');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0096', TO_DATE('2024-12-26', 'YYYY-MM-DD'), TO_DATE('2024-12-31', 'YYYY-MM-DD'), TO_DATE('2025-01-03', 'YYYY-MM-DD'), 6745.86, 'RECEIVED', 'SUP006', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0097', TO_DATE('2024-12-26', 'YYYY-MM-DD'), TO_DATE('2024-12-31', 'YYYY-MM-DD'), TO_DATE('2024-12-30', 'YYYY-MM-DD'), 12710.96, 'RECEIVED', 'SUP008', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0098', TO_DATE('2024-12-27', 'YYYY-MM-DD'), TO_DATE('2024-12-30', 'YYYY-MM-DD'), TO_DATE('2024-12-30', 'YYYY-MM-DD'), 3274.02, 'RECEIVED', 'SUP001', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0099', TO_DATE('2024-12-29', 'YYYY-MM-DD'), TO_DATE('2025-01-01', 'YYYY-MM-DD'), TO_DATE('2024-12-31', 'YYYY-MM-DD'), 9502.37, 'RECEIVED', 'SUP001', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0100', TO_DATE('2025-01-02', 'YYYY-MM-DD'), TO_DATE('2025-01-07', 'YYYY-MM-DD'), TO_DATE('2025-01-09', 'YYYY-MM-DD'), 1446.33, 'RECEIVED', 'SUP004', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0101', TO_DATE('2025-01-07', 'YYYY-MM-DD'), TO_DATE('2025-01-12', 'YYYY-MM-DD'), TO_DATE('2025-01-12', 'YYYY-MM-DD'), 5134.46, 'RECEIVED', 'SUP008', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0102', TO_DATE('2025-01-07', 'YYYY-MM-DD'), TO_DATE('2025-01-12', 'YYYY-MM-DD'), TO_DATE('2025-01-12', 'YYYY-MM-DD'), 6368.2, 'RECEIVED', 'SUP006', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0103', TO_DATE('2025-01-07', 'YYYY-MM-DD'), TO_DATE('2025-01-10', 'YYYY-MM-DD'), NULL, 4800.62, 'CANCELLED', 'SUP001', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0104', TO_DATE('2025-01-08', 'YYYY-MM-DD'), TO_DATE('2025-01-11', 'YYYY-MM-DD'), TO_DATE('2025-01-09', 'YYYY-MM-DD'), 1975.78, 'RECEIVED', 'SUP002', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0105', TO_DATE('2025-01-08', 'YYYY-MM-DD'), TO_DATE('2025-01-13', 'YYYY-MM-DD'), TO_DATE('2025-01-16', 'YYYY-MM-DD'), 747.66, 'RECEIVED', 'SUP007', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0106', TO_DATE('2025-01-12', 'YYYY-MM-DD'), TO_DATE('2025-01-15', 'YYYY-MM-DD'), NULL, 9940.29, 'CANCELLED', 'SUP001', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0107', TO_DATE('2025-01-13', 'YYYY-MM-DD'), TO_DATE('2025-01-16', 'YYYY-MM-DD'), TO_DATE('2025-01-15', 'YYYY-MM-DD'), 14590.3, 'RECEIVED', 'SUP002', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0108', TO_DATE('2025-01-18', 'YYYY-MM-DD'), TO_DATE('2025-01-23', 'YYYY-MM-DD'), TO_DATE('2025-01-23', 'YYYY-MM-DD'), 5238.47, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0109', TO_DATE('2025-01-19', 'YYYY-MM-DD'), TO_DATE('2025-01-24', 'YYYY-MM-DD'), TO_DATE('2025-01-23', 'YYYY-MM-DD'), 4860.31, 'RECEIVED', 'SUP005', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0110', TO_DATE('2025-01-21', 'YYYY-MM-DD'), TO_DATE('2025-01-28', 'YYYY-MM-DD'), TO_DATE('2025-02-02', 'YYYY-MM-DD'), 1415.72, 'RECEIVED', 'SUP010', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0111', TO_DATE('2025-01-24', 'YYYY-MM-DD'), TO_DATE('2025-01-29', 'YYYY-MM-DD'), TO_DATE('2025-02-01', 'YYYY-MM-DD'), 4006.82, 'RECEIVED', 'SUP005', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0112', TO_DATE('2025-01-30', 'YYYY-MM-DD'), TO_DATE('2025-02-04', 'YYYY-MM-DD'), NULL, 2806.74, 'CANCELLED', 'SUP007', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0113', TO_DATE('2025-02-02', 'YYYY-MM-DD'), TO_DATE('2025-02-09', 'YYYY-MM-DD'), TO_DATE('2025-02-11', 'YYYY-MM-DD'), 1633.4, 'RECEIVED', 'SUP009', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0114', TO_DATE('2025-02-06', 'YYYY-MM-DD'), TO_DATE('2025-02-09', 'YYYY-MM-DD'), TO_DATE('2025-02-10', 'YYYY-MM-DD'), 3105.65, 'RECEIVED', 'SUP001', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0115', TO_DATE('2025-02-10', 'YYYY-MM-DD'), TO_DATE('2025-02-13', 'YYYY-MM-DD'), TO_DATE('2025-02-13', 'YYYY-MM-DD'), 2333.53, 'RECEIVED', 'SUP001', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0116', TO_DATE('2025-02-12', 'YYYY-MM-DD'), TO_DATE('2025-02-19', 'YYYY-MM-DD'), TO_DATE('2025-02-20', 'YYYY-MM-DD'), 1148.07, 'RECEIVED', 'SUP010', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0117', TO_DATE('2025-02-12', 'YYYY-MM-DD'), TO_DATE('2025-02-15', 'YYYY-MM-DD'), TO_DATE('2025-02-14', 'YYYY-MM-DD'), 1353.7, 'RECEIVED', 'SUP003', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0118', TO_DATE('2025-02-13', 'YYYY-MM-DD'), TO_DATE('2025-02-16', 'YYYY-MM-DD'), TO_DATE('2025-02-14', 'YYYY-MM-DD'), 5218.49, 'RECEIVED', 'SUP002', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0119', TO_DATE('2025-02-13', 'YYYY-MM-DD'), TO_DATE('2025-02-18', 'YYYY-MM-DD'), NULL, 2902.49, 'CANCELLED', 'SUP007', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0120', TO_DATE('2025-02-15', 'YYYY-MM-DD'), TO_DATE('2025-02-20', 'YYYY-MM-DD'), TO_DATE('2025-02-21', 'YYYY-MM-DD'), 4502.07, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0121', TO_DATE('2025-02-18', 'YYYY-MM-DD'), TO_DATE('2025-02-21', 'YYYY-MM-DD'), NULL, 12358.32, 'CANCELLED', 'SUP002', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0122', TO_DATE('2025-02-18', 'YYYY-MM-DD'), TO_DATE('2025-02-21', 'YYYY-MM-DD'), TO_DATE('2025-02-21', 'YYYY-MM-DD'), 6131.72, 'RECEIVED', 'SUP001', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0123', TO_DATE('2025-02-21', 'YYYY-MM-DD'), TO_DATE('2025-02-26', 'YYYY-MM-DD'), TO_DATE('2025-02-26', 'YYYY-MM-DD'), 557.5, 'RECEIVED', 'SUP004', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0124', TO_DATE('2025-02-23', 'YYYY-MM-DD'), TO_DATE('2025-02-26', 'YYYY-MM-DD'), TO_DATE('2025-02-26', 'YYYY-MM-DD'), 5582.09, 'RECEIVED', 'SUP002', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0125', TO_DATE('2025-02-25', 'YYYY-MM-DD'), TO_DATE('2025-02-28', 'YYYY-MM-DD'), TO_DATE('2025-02-26', 'YYYY-MM-DD'), 2664.23, 'RECEIVED', 'SUP002', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0126', TO_DATE('2025-03-02', 'YYYY-MM-DD'), TO_DATE('2025-03-07', 'YYYY-MM-DD'), TO_DATE('2025-03-10', 'YYYY-MM-DD'), 7498.8, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0127', TO_DATE('2025-03-05', 'YYYY-MM-DD'), TO_DATE('2025-03-10', 'YYYY-MM-DD'), TO_DATE('2025-03-09', 'YYYY-MM-DD'), 9066.71, 'RECEIVED', 'SUP008', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0128', TO_DATE('2025-03-05', 'YYYY-MM-DD'), TO_DATE('2025-03-10', 'YYYY-MM-DD'), TO_DATE('2025-03-11', 'YYYY-MM-DD'), 2350.74, 'RECEIVED', 'SUP008', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0129', TO_DATE('2025-03-08', 'YYYY-MM-DD'), TO_DATE('2025-03-13', 'YYYY-MM-DD'), TO_DATE('2025-03-14', 'YYYY-MM-DD'), 2582.23, 'RECEIVED', 'SUP007', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0130', TO_DATE('2025-03-09', 'YYYY-MM-DD'), TO_DATE('2025-03-12', 'YYYY-MM-DD'), TO_DATE('2025-03-10', 'YYYY-MM-DD'), 2080.56, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0131', TO_DATE('2025-03-09', 'YYYY-MM-DD'), TO_DATE('2025-03-14', 'YYYY-MM-DD'), TO_DATE('2025-03-16', 'YYYY-MM-DD'), 5081.47, 'RECEIVED', 'SUP008', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0132', TO_DATE('2025-03-19', 'YYYY-MM-DD'), TO_DATE('2025-03-22', 'YYYY-MM-DD'), TO_DATE('2025-03-23', 'YYYY-MM-DD'), 11879.36, 'RECEIVED', 'SUP001', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0133', TO_DATE('2025-03-21', 'YYYY-MM-DD'), TO_DATE('2025-03-24', 'YYYY-MM-DD'), TO_DATE('2025-03-25', 'YYYY-MM-DD'), 1819.17, 'RECEIVED', 'SUP003', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0134', TO_DATE('2025-03-26', 'YYYY-MM-DD'), TO_DATE('2025-03-31', 'YYYY-MM-DD'), TO_DATE('2025-03-30', 'YYYY-MM-DD'), 2162.94, 'RECEIVED', 'SUP004', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0135', TO_DATE('2025-03-26', 'YYYY-MM-DD'), TO_DATE('2025-03-29', 'YYYY-MM-DD'), TO_DATE('2025-03-27', 'YYYY-MM-DD'), 9590.08, 'RECEIVED', 'SUP002', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0136', TO_DATE('2025-03-27', 'YYYY-MM-DD'), TO_DATE('2025-04-01', 'YYYY-MM-DD'), TO_DATE('2025-04-02', 'YYYY-MM-DD'), 4243.39, 'RECEIVED', 'SUP011', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0137', TO_DATE('2025-03-31', 'YYYY-MM-DD'), TO_DATE('2025-04-07', 'YYYY-MM-DD'), TO_DATE('2025-04-14', 'YYYY-MM-DD'), 3241.65, 'RECEIVED', 'SUP010', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0138', TO_DATE('2025-04-03', 'YYYY-MM-DD'), TO_DATE('2025-04-06', 'YYYY-MM-DD'), TO_DATE('2025-04-06', 'YYYY-MM-DD'), 2080.43, 'RECEIVED', 'SUP002', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0139', TO_DATE('2025-04-07', 'YYYY-MM-DD'), TO_DATE('2025-04-10', 'YYYY-MM-DD'), TO_DATE('2025-04-11', 'YYYY-MM-DD'), 2978.64, 'RECEIVED', 'SUP002', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0140', TO_DATE('2025-04-09', 'YYYY-MM-DD'), TO_DATE('2025-04-14', 'YYYY-MM-DD'), TO_DATE('2025-04-17', 'YYYY-MM-DD'), 6073.2, 'RECEIVED', 'SUP005', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0141', TO_DATE('2025-04-11', 'YYYY-MM-DD'), TO_DATE('2025-04-16', 'YYYY-MM-DD'), TO_DATE('2025-04-16', 'YYYY-MM-DD'), 3513.0, 'RECEIVED', 'SUP011', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0142', TO_DATE('2025-04-13', 'YYYY-MM-DD'), TO_DATE('2025-04-18', 'YYYY-MM-DD'), TO_DATE('2025-04-21', 'YYYY-MM-DD'), 3051.69, 'RECEIVED', 'SUP008', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0143', TO_DATE('2025-04-18', 'YYYY-MM-DD'), TO_DATE('2025-04-23', 'YYYY-MM-DD'), TO_DATE('2025-04-22', 'YYYY-MM-DD'), 697.3, 'RECEIVED', 'SUP007', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0144', TO_DATE('2025-04-19', 'YYYY-MM-DD'), TO_DATE('2025-04-24', 'YYYY-MM-DD'), TO_DATE('2025-04-26', 'YYYY-MM-DD'), 2942.84, 'RECEIVED', 'SUP004', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0145', TO_DATE('2025-04-20', 'YYYY-MM-DD'), TO_DATE('2025-04-25', 'YYYY-MM-DD'), TO_DATE('2025-04-28', 'YYYY-MM-DD'), 10937.66, 'RECEIVED', 'SUP008', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0146', TO_DATE('2025-04-24', 'YYYY-MM-DD'), TO_DATE('2025-04-29', 'YYYY-MM-DD'), TO_DATE('2025-05-01', 'YYYY-MM-DD'), 2048.54, 'RECEIVED', 'SUP004', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0147', TO_DATE('2025-04-27', 'YYYY-MM-DD'), TO_DATE('2025-05-02', 'YYYY-MM-DD'), TO_DATE('2025-05-05', 'YYYY-MM-DD'), 3373.67, 'RECEIVED', 'SUP008', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0148', TO_DATE('2025-04-29', 'YYYY-MM-DD'), TO_DATE('2025-05-02', 'YYYY-MM-DD'), TO_DATE('2025-04-30', 'YYYY-MM-DD'), 5156.53, 'RECEIVED', 'SUP002', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0149', TO_DATE('2025-04-30', 'YYYY-MM-DD'), TO_DATE('2025-05-03', 'YYYY-MM-DD'), TO_DATE('2025-05-04', 'YYYY-MM-DD'), 129.7, 'RECEIVED', 'SUP003', 'S0070');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0150', TO_DATE('2025-05-02', 'YYYY-MM-DD'), TO_DATE('2025-05-05', 'YYYY-MM-DD'), TO_DATE('2025-05-06', 'YYYY-MM-DD'), 7122.22, 'RECEIVED', 'SUP002', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0151', TO_DATE('2025-05-04', 'YYYY-MM-DD'), TO_DATE('2025-05-11', 'YYYY-MM-DD'), TO_DATE('2025-05-18', 'YYYY-MM-DD'), 915.74, 'RECEIVED', 'SUP010', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0152', TO_DATE('2025-05-11', 'YYYY-MM-DD'), TO_DATE('2025-05-16', 'YYYY-MM-DD'), TO_DATE('2025-05-16', 'YYYY-MM-DD'), 7829.07, 'RECEIVED', 'SUP008', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0153', TO_DATE('2025-05-12', 'YYYY-MM-DD'), TO_DATE('2025-05-17', 'YYYY-MM-DD'), TO_DATE('2025-05-16', 'YYYY-MM-DD'), 5865.33, 'RECEIVED', 'SUP006', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0154', TO_DATE('2025-05-17', 'YYYY-MM-DD'), TO_DATE('2025-05-22', 'YYYY-MM-DD'), TO_DATE('2025-05-21', 'YYYY-MM-DD'), 1312.55, 'RECEIVED', 'SUP004', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0155', TO_DATE('2025-05-18', 'YYYY-MM-DD'), TO_DATE('2025-05-21', 'YYYY-MM-DD'), TO_DATE('2025-05-21', 'YYYY-MM-DD'), 2321.45, 'RECEIVED', 'SUP003', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0156', TO_DATE('2025-05-23', 'YYYY-MM-DD'), TO_DATE('2025-05-30', 'YYYY-MM-DD'), TO_DATE('2025-06-04', 'YYYY-MM-DD'), 1610.19, 'RECEIVED', 'SUP010', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0157', TO_DATE('2025-05-25', 'YYYY-MM-DD'), TO_DATE('2025-05-30', 'YYYY-MM-DD'), TO_DATE('2025-06-01', 'YYYY-MM-DD'), 4815.88, 'RECEIVED', 'SUP005', 'S0070');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0158', TO_DATE('2025-05-26', 'YYYY-MM-DD'), TO_DATE('2025-05-31', 'YYYY-MM-DD'), TO_DATE('2025-06-02', 'YYYY-MM-DD'), 5465.24, 'RECEIVED', 'SUP007', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0159', TO_DATE('2025-05-26', 'YYYY-MM-DD'), TO_DATE('2025-05-31', 'YYYY-MM-DD'), TO_DATE('2025-06-01', 'YYYY-MM-DD'), 2095.06, 'RECEIVED', 'SUP004', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0160', TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-06-04', 'YYYY-MM-DD'), TO_DATE('2025-06-02', 'YYYY-MM-DD'), 1673.7, 'RECEIVED', 'SUP002', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0161', TO_DATE('2025-06-01', 'YYYY-MM-DD'), TO_DATE('2025-06-06', 'YYYY-MM-DD'), TO_DATE('2025-06-06', 'YYYY-MM-DD'), 2327.0, 'RECEIVED', 'SUP007', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0162', TO_DATE('2025-06-06', 'YYYY-MM-DD'), TO_DATE('2025-06-11', 'YYYY-MM-DD'), TO_DATE('2025-06-15', 'YYYY-MM-DD'), 4787.64, 'RECEIVED', 'SUP011', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0163', TO_DATE('2025-06-09', 'YYYY-MM-DD'), TO_DATE('2025-06-16', 'YYYY-MM-DD'), TO_DATE('2025-06-19', 'YYYY-MM-DD'), 2989.96, 'RECEIVED', 'SUP010', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0164', TO_DATE('2025-06-11', 'YYYY-MM-DD'), TO_DATE('2025-06-16', 'YYYY-MM-DD'), TO_DATE('2025-06-18', 'YYYY-MM-DD'), 2931.43, 'RECEIVED', 'SUP007', 'S0070');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0165', TO_DATE('2025-06-11', 'YYYY-MM-DD'), TO_DATE('2025-06-18', 'YYYY-MM-DD'), TO_DATE('2025-06-23', 'YYYY-MM-DD'), 1767.91, 'RECEIVED', 'SUP010', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0166', TO_DATE('2025-06-12', 'YYYY-MM-DD'), TO_DATE('2025-06-17', 'YYYY-MM-DD'), TO_DATE('2025-06-20', 'YYYY-MM-DD'), 2397.38, 'RECEIVED', 'SUP004', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0167', TO_DATE('2025-06-15', 'YYYY-MM-DD'), TO_DATE('2025-06-18', 'YYYY-MM-DD'), TO_DATE('2025-06-19', 'YYYY-MM-DD'), 2857.68, 'RECEIVED', 'SUP003', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0168', TO_DATE('2025-06-21', 'YYYY-MM-DD'), TO_DATE('2025-06-26', 'YYYY-MM-DD'), TO_DATE('2025-06-29', 'YYYY-MM-DD'), 4013.57, 'RECEIVED', 'SUP007', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0169', TO_DATE('2025-06-21', 'YYYY-MM-DD'), TO_DATE('2025-06-26', 'YYYY-MM-DD'), TO_DATE('2025-06-25', 'YYYY-MM-DD'), 2399.18, 'RECEIVED', 'SUP004', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0170', TO_DATE('2025-07-03', 'YYYY-MM-DD'), TO_DATE('2025-07-10', 'YYYY-MM-DD'), TO_DATE('2025-07-12', 'YYYY-MM-DD'), 1808.07, 'RECEIVED', 'SUP009', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0171', TO_DATE('2025-07-04', 'YYYY-MM-DD'), TO_DATE('2025-07-07', 'YYYY-MM-DD'), TO_DATE('2025-07-06', 'YYYY-MM-DD'), 1938.58, 'RECEIVED', 'SUP002', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0172', TO_DATE('2025-07-05', 'YYYY-MM-DD'), TO_DATE('2025-07-08', 'YYYY-MM-DD'), NULL, 1865.36, 'CANCELLED', 'SUP003', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0173', TO_DATE('2025-07-06', 'YYYY-MM-DD'), TO_DATE('2025-07-09', 'YYYY-MM-DD'), NULL, 8843.7, 'CANCELLED', 'SUP001', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0174', TO_DATE('2025-07-11', 'YYYY-MM-DD'), TO_DATE('2025-07-16', 'YYYY-MM-DD'), TO_DATE('2025-07-18', 'YYYY-MM-DD'), 1237.93, 'RECEIVED', 'SUP005', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0175', TO_DATE('2025-07-16', 'YYYY-MM-DD'), TO_DATE('2025-07-19', 'YYYY-MM-DD'), TO_DATE('2025-07-18', 'YYYY-MM-DD'), 5390.99, 'RECEIVED', 'SUP002', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0176', TO_DATE('2025-07-20', 'YYYY-MM-DD'), TO_DATE('2025-07-23', 'YYYY-MM-DD'), TO_DATE('2025-07-24', 'YYYY-MM-DD'), 1707.42, 'RECEIVED', 'SUP003', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0177', TO_DATE('2025-07-21', 'YYYY-MM-DD'), TO_DATE('2025-07-26', 'YYYY-MM-DD'), TO_DATE('2025-07-27', 'YYYY-MM-DD'), 2861.81, 'RECEIVED', 'SUP006', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0178', TO_DATE('2025-07-27', 'YYYY-MM-DD'), TO_DATE('2025-08-01', 'YYYY-MM-DD'), TO_DATE('2025-08-02', 'YYYY-MM-DD'), 1901.52, 'RECEIVED', 'SUP005', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0179', TO_DATE('2025-08-02', 'YYYY-MM-DD'), TO_DATE('2025-08-05', 'YYYY-MM-DD'), TO_DATE('2025-08-06', 'YYYY-MM-DD'), 5058.48, 'RECEIVED', 'SUP002', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0180', TO_DATE('2025-08-03', 'YYYY-MM-DD'), TO_DATE('2025-08-08', 'YYYY-MM-DD'), TO_DATE('2025-08-11', 'YYYY-MM-DD'), 2293.26, 'RECEIVED', 'SUP007', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0181', TO_DATE('2025-08-03', 'YYYY-MM-DD'), TO_DATE('2025-08-08', 'YYYY-MM-DD'), TO_DATE('2025-08-07', 'YYYY-MM-DD'), 2384.11, 'RECEIVED', 'SUP007', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0182', TO_DATE('2025-08-09', 'YYYY-MM-DD'), TO_DATE('2025-08-12', 'YYYY-MM-DD'), TO_DATE('2025-08-12', 'YYYY-MM-DD'), 1255.33, 'RECEIVED', 'SUP003', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0183', TO_DATE('2025-08-10', 'YYYY-MM-DD'), TO_DATE('2025-08-15', 'YYYY-MM-DD'), TO_DATE('2025-08-14', 'YYYY-MM-DD'), 5926.54, 'RECEIVED', 'SUP005', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0184', TO_DATE('2025-08-14', 'YYYY-MM-DD'), TO_DATE('2025-08-17', 'YYYY-MM-DD'), TO_DATE('2025-08-16', 'YYYY-MM-DD'), 1581.78, 'RECEIVED', 'SUP003', 'S0048');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0185', TO_DATE('2025-08-20', 'YYYY-MM-DD'), TO_DATE('2025-08-27', 'YYYY-MM-DD'), TO_DATE('2025-08-30', 'YYYY-MM-DD'), 2007.15, 'RECEIVED', 'SUP009', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0186', TO_DATE('2025-08-24', 'YYYY-MM-DD'), TO_DATE('2025-08-29', 'YYYY-MM-DD'), TO_DATE('2025-08-29', 'YYYY-MM-DD'), 6413.7, 'RECEIVED', 'SUP006', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0187', TO_DATE('2025-08-31', 'YYYY-MM-DD'), TO_DATE('2025-09-05', 'YYYY-MM-DD'), TO_DATE('2025-09-07', 'YYYY-MM-DD'), 6467.73, 'RECEIVED', 'SUP006', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0188', TO_DATE('2025-09-06', 'YYYY-MM-DD'), TO_DATE('2025-09-09', 'YYYY-MM-DD'), TO_DATE('2025-09-09', 'YYYY-MM-DD'), 3943.11, 'RECEIVED', 'SUP002', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0189', TO_DATE('2025-09-13', 'YYYY-MM-DD'), TO_DATE('2025-09-16', 'YYYY-MM-DD'), TO_DATE('2025-09-17', 'YYYY-MM-DD'), 3035.22, 'RECEIVED', 'SUP001', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0190', TO_DATE('2025-09-15', 'YYYY-MM-DD'), TO_DATE('2025-09-18', 'YYYY-MM-DD'), TO_DATE('2025-09-18', 'YYYY-MM-DD'), 17069.55, 'RECEIVED', 'SUP001', 'S0028');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0191', TO_DATE('2025-09-15', 'YYYY-MM-DD'), TO_DATE('2025-09-20', 'YYYY-MM-DD'), TO_DATE('2025-09-19', 'YYYY-MM-DD'), 2558.76, 'RECEIVED', 'SUP011', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0192', TO_DATE('2025-09-15', 'YYYY-MM-DD'), TO_DATE('2025-09-20', 'YYYY-MM-DD'), TO_DATE('2025-09-22', 'YYYY-MM-DD'), 173.94, 'RECEIVED', 'SUP004', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0193', TO_DATE('2025-09-15', 'YYYY-MM-DD'), TO_DATE('2025-09-20', 'YYYY-MM-DD'), TO_DATE('2025-09-21', 'YYYY-MM-DD'), 3471.17, 'RECEIVED', 'SUP007', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0194', TO_DATE('2025-09-18', 'YYYY-MM-DD'), TO_DATE('2025-09-23', 'YYYY-MM-DD'), TO_DATE('2025-09-26', 'YYYY-MM-DD'), 1825.25, 'RECEIVED', 'SUP004', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0195', TO_DATE('2025-09-20', 'YYYY-MM-DD'), TO_DATE('2025-09-25', 'YYYY-MM-DD'), TO_DATE('2025-09-24', 'YYYY-MM-DD'), 5602.2, 'RECEIVED', 'SUP006', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0196', TO_DATE('2025-09-22', 'YYYY-MM-DD'), TO_DATE('2025-09-25', 'YYYY-MM-DD'), TO_DATE('2025-09-25', 'YYYY-MM-DD'), 2985.62, 'RECEIVED', 'SUP002', 'S0057');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0197', TO_DATE('2025-09-28', 'YYYY-MM-DD'), TO_DATE('2025-10-03', 'YYYY-MM-DD'), TO_DATE('2025-10-06', 'YYYY-MM-DD'), 2550.79, 'RECEIVED', 'SUP004', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0198', TO_DATE('2025-10-03', 'YYYY-MM-DD'), TO_DATE('2025-10-08', 'YYYY-MM-DD'), TO_DATE('2025-10-09', 'YYYY-MM-DD'), 1213.0, 'RECEIVED', 'SUP006', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0199', TO_DATE('2025-10-06', 'YYYY-MM-DD'), TO_DATE('2025-10-09', 'YYYY-MM-DD'), TO_DATE('2025-10-10', 'YYYY-MM-DD'), 2251.45, 'RECEIVED', 'SUP001', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0200', TO_DATE('2025-10-09', 'YYYY-MM-DD'), TO_DATE('2025-10-12', 'YYYY-MM-DD'), NULL, 5806.37, 'CANCELLED', 'SUP002', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0201', TO_DATE('2025-10-10', 'YYYY-MM-DD'), TO_DATE('2025-10-15', 'YYYY-MM-DD'), NULL, 2621.46, 'CANCELLED', 'SUP006', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0202', TO_DATE('2025-10-11', 'YYYY-MM-DD'), TO_DATE('2025-10-16', 'YYYY-MM-DD'), TO_DATE('2025-10-16', 'YYYY-MM-DD'), 1520.74, 'RECEIVED', 'SUP008', 'S0057');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0203', TO_DATE('2025-10-14', 'YYYY-MM-DD'), TO_DATE('2025-10-19', 'YYYY-MM-DD'), TO_DATE('2025-10-20', 'YYYY-MM-DD'), 4938.7, 'RECEIVED', 'SUP011', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0204', TO_DATE('2025-10-22', 'YYYY-MM-DD'), TO_DATE('2025-10-27', 'YYYY-MM-DD'), TO_DATE('2025-10-27', 'YYYY-MM-DD'), 4824.55, 'RECEIVED', 'SUP008', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0205', TO_DATE('2025-10-28', 'YYYY-MM-DD'), TO_DATE('2025-11-02', 'YYYY-MM-DD'), TO_DATE('2025-11-03', 'YYYY-MM-DD'), 2086.8, 'RECEIVED', 'SUP004', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0206', TO_DATE('2025-10-29', 'YYYY-MM-DD'), TO_DATE('2025-11-01', 'YYYY-MM-DD'), TO_DATE('2025-11-01', 'YYYY-MM-DD'), 2357.18, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0207', TO_DATE('2025-10-30', 'YYYY-MM-DD'), TO_DATE('2025-11-02', 'YYYY-MM-DD'), TO_DATE('2025-11-01', 'YYYY-MM-DD'), 1273.61, 'RECEIVED', 'SUP003', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0208', TO_DATE('2025-10-30', 'YYYY-MM-DD'), TO_DATE('2025-11-02', 'YYYY-MM-DD'), TO_DATE('2025-11-02', 'YYYY-MM-DD'), 6066.5, 'RECEIVED', 'SUP001', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0209', TO_DATE('2025-11-02', 'YYYY-MM-DD'), TO_DATE('2025-11-07', 'YYYY-MM-DD'), TO_DATE('2025-11-09', 'YYYY-MM-DD'), 3297.43, 'RECEIVED', 'SUP005', 'S0070');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0210', TO_DATE('2025-11-02', 'YYYY-MM-DD'), TO_DATE('2025-11-09', 'YYYY-MM-DD'), TO_DATE('2025-11-10', 'YYYY-MM-DD'), 3301.31, 'RECEIVED', 'SUP009', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0211', TO_DATE('2025-11-06', 'YYYY-MM-DD'), TO_DATE('2025-11-09', 'YYYY-MM-DD'), TO_DATE('2025-11-10', 'YYYY-MM-DD'), 5422.83, 'RECEIVED', 'SUP002', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0212', TO_DATE('2025-11-09', 'YYYY-MM-DD'), TO_DATE('2025-11-12', 'YYYY-MM-DD'), TO_DATE('2025-11-10', 'YYYY-MM-DD'), 1349.16, 'RECEIVED', 'SUP003', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0213', TO_DATE('2025-11-10', 'YYYY-MM-DD'), TO_DATE('2025-11-15', 'YYYY-MM-DD'), TO_DATE('2025-11-17', 'YYYY-MM-DD'), 1823.83, 'RECEIVED', 'SUP004', 'S0070');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0214', TO_DATE('2025-11-12', 'YYYY-MM-DD'), TO_DATE('2025-11-17', 'YYYY-MM-DD'), TO_DATE('2025-11-18', 'YYYY-MM-DD'), 1942.05, 'RECEIVED', 'SUP007', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0215', TO_DATE('2025-11-14', 'YYYY-MM-DD'), TO_DATE('2025-11-19', 'YYYY-MM-DD'), TO_DATE('2025-11-21', 'YYYY-MM-DD'), 3542.26, 'RECEIVED', 'SUP006', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0216', TO_DATE('2025-11-19', 'YYYY-MM-DD'), TO_DATE('2025-11-22', 'YYYY-MM-DD'), TO_DATE('2025-11-21', 'YYYY-MM-DD'), 3708.72, 'RECEIVED', 'SUP003', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0217', TO_DATE('2025-11-24', 'YYYY-MM-DD'), TO_DATE('2025-11-29', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), 1115.33, 'RECEIVED', 'SUP005', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0218', TO_DATE('2025-11-25', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), 6009.84, 'RECEIVED', 'SUP006', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0219', TO_DATE('2025-11-25', 'YYYY-MM-DD'), TO_DATE('2025-11-30', 'YYYY-MM-DD'), TO_DATE('2025-12-02', 'YYYY-MM-DD'), 6189.9, 'RECEIVED', 'SUP006', 'S0065');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0220', TO_DATE('2025-11-29', 'YYYY-MM-DD'), TO_DATE('2025-12-02', 'YYYY-MM-DD'), TO_DATE('2025-12-01', 'YYYY-MM-DD'), 5462.5, 'RECEIVED', 'SUP002', 'S0065');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0221', TO_DATE('2025-12-02', 'YYYY-MM-DD'), TO_DATE('2025-12-07', 'YYYY-MM-DD'), TO_DATE('2025-12-09', 'YYYY-MM-DD'), 4766.36, 'RECEIVED', 'SUP008', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0222', TO_DATE('2025-12-03', 'YYYY-MM-DD'), TO_DATE('2025-12-06', 'YYYY-MM-DD'), TO_DATE('2025-12-07', 'YYYY-MM-DD'), 1770.89, 'RECEIVED', 'SUP003', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0223', TO_DATE('2025-12-06', 'YYYY-MM-DD'), TO_DATE('2025-12-11', 'YYYY-MM-DD'), TO_DATE('2025-12-11', 'YYYY-MM-DD'), 3681.75, 'RECEIVED', 'SUP008', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0224', TO_DATE('2025-12-07', 'YYYY-MM-DD'), TO_DATE('2025-12-12', 'YYYY-MM-DD'), TO_DATE('2025-12-13', 'YYYY-MM-DD'), 2135.93, 'RECEIVED', 'SUP011', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0225', TO_DATE('2025-12-07', 'YYYY-MM-DD'), TO_DATE('2025-12-14', 'YYYY-MM-DD'), TO_DATE('2025-12-20', 'YYYY-MM-DD'), 2474.19, 'RECEIVED', 'SUP009', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0226', TO_DATE('2025-12-10', 'YYYY-MM-DD'), TO_DATE('2025-12-17', 'YYYY-MM-DD'), TO_DATE('2025-12-23', 'YYYY-MM-DD'), 1489.52, 'RECEIVED', 'SUP009', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0227', TO_DATE('2025-12-12', 'YYYY-MM-DD'), TO_DATE('2025-12-17', 'YYYY-MM-DD'), TO_DATE('2025-12-18', 'YYYY-MM-DD'), 1882.06, 'RECEIVED', 'SUP004', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0228', TO_DATE('2025-12-15', 'YYYY-MM-DD'), TO_DATE('2025-12-18', 'YYYY-MM-DD'), TO_DATE('2025-12-17', 'YYYY-MM-DD'), 968.36, 'RECEIVED', 'SUP003', 'S0070');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0229', TO_DATE('2025-12-20', 'YYYY-MM-DD'), TO_DATE('2025-12-25', 'YYYY-MM-DD'), TO_DATE('2025-12-27', 'YYYY-MM-DD'), 1566.16, 'RECEIVED', 'SUP006', 'S0057');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0230', TO_DATE('2025-12-23', 'YYYY-MM-DD'), TO_DATE('2025-12-26', 'YYYY-MM-DD'), TO_DATE('2025-12-26', 'YYYY-MM-DD'), 1540.6, 'RECEIVED', 'SUP003', 'S0094');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0231', TO_DATE('2025-12-23', 'YYYY-MM-DD'), TO_DATE('2025-12-28', 'YYYY-MM-DD'), TO_DATE('2025-12-31', 'YYYY-MM-DD'), 1226.23, 'RECEIVED', 'SUP004', 'S0057');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0232', TO_DATE('2025-12-25', 'YYYY-MM-DD'), TO_DATE('2025-12-28', 'YYYY-MM-DD'), TO_DATE('2025-12-28', 'YYYY-MM-DD'), 1505.11, 'RECEIVED', 'SUP001', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0233', TO_DATE('2025-12-26', 'YYYY-MM-DD'), TO_DATE('2025-12-29', 'YYYY-MM-DD'), TO_DATE('2025-12-28', 'YYYY-MM-DD'), 1825.71, 'RECEIVED', 'SUP001', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0234', TO_DATE('2025-12-28', 'YYYY-MM-DD'), TO_DATE('2026-01-04', 'YYYY-MM-DD'), TO_DATE('2026-01-09', 'YYYY-MM-DD'), 2713.95, 'RECEIVED', 'SUP009', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0235', TO_DATE('2025-12-31', 'YYYY-MM-DD'), TO_DATE('2026-01-05', 'YYYY-MM-DD'), TO_DATE('2026-01-06', 'YYYY-MM-DD'), 6231.77, 'RECEIVED', 'SUP006', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0236', TO_DATE('2026-01-01', 'YYYY-MM-DD'), TO_DATE('2026-01-04', 'YYYY-MM-DD'), TO_DATE('2026-01-04', 'YYYY-MM-DD'), 6276.34, 'RECEIVED', 'SUP002', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0237', TO_DATE('2026-01-03', 'YYYY-MM-DD'), TO_DATE('2026-01-08', 'YYYY-MM-DD'), TO_DATE('2026-01-11', 'YYYY-MM-DD'), 3856.6, 'RECEIVED', 'SUP005', 'S0065');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0238', TO_DATE('2026-01-03', 'YYYY-MM-DD'), TO_DATE('2026-01-08', 'YYYY-MM-DD'), TO_DATE('2026-01-10', 'YYYY-MM-DD'), 5083.45, 'RECEIVED', 'SUP011', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0239', TO_DATE('2026-01-08', 'YYYY-MM-DD'), TO_DATE('2026-01-13', 'YYYY-MM-DD'), TO_DATE('2026-01-16', 'YYYY-MM-DD'), 8623.83, 'RECEIVED', 'SUP008', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0240', TO_DATE('2026-01-10', 'YYYY-MM-DD'), TO_DATE('2026-01-13', 'YYYY-MM-DD'), TO_DATE('2026-01-13', 'YYYY-MM-DD'), 13455.0, 'RECEIVED', 'SUP002', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0241', TO_DATE('2026-01-12', 'YYYY-MM-DD'), TO_DATE('2026-01-15', 'YYYY-MM-DD'), TO_DATE('2026-01-15', 'YYYY-MM-DD'), 10124.0, 'RECEIVED', 'SUP002', 'S0070');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0242', TO_DATE('2026-01-16', 'YYYY-MM-DD'), TO_DATE('2026-01-21', 'YYYY-MM-DD'), TO_DATE('2026-01-21', 'YYYY-MM-DD'), 1682.5, 'RECEIVED', 'SUP007', 'S0090');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0243', TO_DATE('2026-01-19', 'YYYY-MM-DD'), TO_DATE('2026-01-22', 'YYYY-MM-DD'), TO_DATE('2026-01-23', 'YYYY-MM-DD'), 2843.39, 'RECEIVED', 'SUP003', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0244', TO_DATE('2026-01-22', 'YYYY-MM-DD'), TO_DATE('2026-01-27', 'YYYY-MM-DD'), TO_DATE('2026-01-30', 'YYYY-MM-DD'), 1638.39, 'RECEIVED', 'SUP007', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0245', TO_DATE('2026-01-22', 'YYYY-MM-DD'), TO_DATE('2026-01-29', 'YYYY-MM-DD'), TO_DATE('2026-02-01', 'YYYY-MM-DD'), 1764.45, 'RECEIVED', 'SUP010', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0246', TO_DATE('2026-01-24', 'YYYY-MM-DD'), TO_DATE('2026-01-31', 'YYYY-MM-DD'), TO_DATE('2026-02-04', 'YYYY-MM-DD'), 1878.09, 'RECEIVED', 'SUP010', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0247', TO_DATE('2026-01-26', 'YYYY-MM-DD'), TO_DATE('2026-01-31', 'YYYY-MM-DD'), TO_DATE('2026-02-01', 'YYYY-MM-DD'), 3116.38, 'RECEIVED', 'SUP007', 'S0057');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0248', TO_DATE('2026-01-27', 'YYYY-MM-DD'), TO_DATE('2026-02-01', 'YYYY-MM-DD'), TO_DATE('2026-01-31', 'YYYY-MM-DD'), 5650.27, 'RECEIVED', 'SUP005', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0249', TO_DATE('2026-01-28', 'YYYY-MM-DD'), TO_DATE('2026-02-02', 'YYYY-MM-DD'), TO_DATE('2026-02-02', 'YYYY-MM-DD'), 1193.59, 'RECEIVED', 'SUP008', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0250', TO_DATE('2026-01-28', 'YYYY-MM-DD'), TO_DATE('2026-02-02', 'YYYY-MM-DD'), TO_DATE('2026-02-02', 'YYYY-MM-DD'), 1492.59, 'RECEIVED', 'SUP005', 'S0049');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0251', TO_DATE('2026-01-30', 'YYYY-MM-DD'), TO_DATE('2026-02-04', 'YYYY-MM-DD'), TO_DATE('2026-02-05', 'YYYY-MM-DD'), 997.51, 'RECEIVED', 'SUP007', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0252', TO_DATE('2026-02-02', 'YYYY-MM-DD'), TO_DATE('2026-02-07', 'YYYY-MM-DD'), TO_DATE('2026-02-06', 'YYYY-MM-DD'), 6543.1, 'RECEIVED', 'SUP006', 'S0053');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0253', TO_DATE('2026-02-02', 'YYYY-MM-DD'), TO_DATE('2026-02-07', 'YYYY-MM-DD'), TO_DATE('2026-02-10', 'YYYY-MM-DD'), 3873.67, 'RECEIVED', 'SUP007', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0254', TO_DATE('2026-02-04', 'YYYY-MM-DD'), TO_DATE('2026-02-07', 'YYYY-MM-DD'), TO_DATE('2026-02-05', 'YYYY-MM-DD'), 1655.52, 'RECEIVED', 'SUP003', 'S0049');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0255', TO_DATE('2026-02-05', 'YYYY-MM-DD'), TO_DATE('2026-02-08', 'YYYY-MM-DD'), TO_DATE('2026-02-06', 'YYYY-MM-DD'), 640.98, 'RECEIVED', 'SUP003', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0256', TO_DATE('2026-02-08', 'YYYY-MM-DD'), TO_DATE('2026-02-11', 'YYYY-MM-DD'), TO_DATE('2026-02-10', 'YYYY-MM-DD'), 4631.07, 'RECEIVED', 'SUP002', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0257', TO_DATE('2026-02-10', 'YYYY-MM-DD'), TO_DATE('2026-02-15', 'YYYY-MM-DD'), TO_DATE('2026-02-18', 'YYYY-MM-DD'), 3152.0, 'RECEIVED', 'SUP011', 'S0090');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0258', TO_DATE('2026-02-11', 'YYYY-MM-DD'), TO_DATE('2026-02-16', 'YYYY-MM-DD'), TO_DATE('2026-02-18', 'YYYY-MM-DD'), 4923.4, 'RECEIVED', 'SUP008', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0259', TO_DATE('2026-02-12', 'YYYY-MM-DD'), TO_DATE('2026-02-15', 'YYYY-MM-DD'), TO_DATE('2026-02-13', 'YYYY-MM-DD'), 1700.32, 'RECEIVED', 'SUP003', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0260', TO_DATE('2026-02-12', 'YYYY-MM-DD'), TO_DATE('2026-02-15', 'YYYY-MM-DD'), TO_DATE('2026-02-14', 'YYYY-MM-DD'), 1804.88, 'RECEIVED', 'SUP003', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0261', TO_DATE('2026-02-18', 'YYYY-MM-DD'), TO_DATE('2026-02-23', 'YYYY-MM-DD'), TO_DATE('2026-02-26', 'YYYY-MM-DD'), 3071.29, 'RECEIVED', 'SUP007', 'S0027');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0262', TO_DATE('2026-02-24', 'YYYY-MM-DD'), TO_DATE('2026-03-01', 'YYYY-MM-DD'), TO_DATE('2026-03-03', 'YYYY-MM-DD'), 7819.18, 'RECEIVED', 'SUP008', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0263', TO_DATE('2026-02-24', 'YYYY-MM-DD'), TO_DATE('2026-03-03', 'YYYY-MM-DD'), TO_DATE('2026-03-08', 'YYYY-MM-DD'), 1705.2, 'RECEIVED', 'SUP010', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0264', TO_DATE('2026-02-26', 'YYYY-MM-DD'), TO_DATE('2026-03-03', 'YYYY-MM-DD'), TO_DATE('2026-03-05', 'YYYY-MM-DD'), 3095.31, 'RECEIVED', 'SUP005', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0265', TO_DATE('2026-02-26', 'YYYY-MM-DD'), TO_DATE('2026-03-03', 'YYYY-MM-DD'), TO_DATE('2026-03-06', 'YYYY-MM-DD'), 3174.3, 'RECEIVED', 'SUP011', 'S0053');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0266', TO_DATE('2026-02-27', 'YYYY-MM-DD'), TO_DATE('2026-03-02', 'YYYY-MM-DD'), TO_DATE('2026-02-28', 'YYYY-MM-DD'), 10559.3, 'RECEIVED', 'SUP001', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0267', TO_DATE('2026-02-27', 'YYYY-MM-DD'), TO_DATE('2026-03-02', 'YYYY-MM-DD'), TO_DATE('2026-02-28', 'YYYY-MM-DD'), 4839.81, 'RECEIVED', 'SUP002', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0268', TO_DATE('2026-03-01', 'YYYY-MM-DD'), TO_DATE('2026-03-06', 'YYYY-MM-DD'), TO_DATE('2026-03-09', 'YYYY-MM-DD'), 651.93, 'RECEIVED', 'SUP004', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0269', TO_DATE('2026-03-05', 'YYYY-MM-DD'), TO_DATE('2026-03-08', 'YYYY-MM-DD'), TO_DATE('2026-03-06', 'YYYY-MM-DD'), 2411.27, 'RECEIVED', 'SUP001', 'S0049');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0270', TO_DATE('2026-03-05', 'YYYY-MM-DD'), TO_DATE('2026-03-10', 'YYYY-MM-DD'), TO_DATE('2026-03-13', 'YYYY-MM-DD'), 3770.7, 'RECEIVED', 'SUP005', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0271', TO_DATE('2026-03-06', 'YYYY-MM-DD'), TO_DATE('2026-03-11', 'YYYY-MM-DD'), TO_DATE('2026-03-14', 'YYYY-MM-DD'), 4942.31, 'RECEIVED', 'SUP006', 'S0053');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0272', TO_DATE('2026-03-08', 'YYYY-MM-DD'), TO_DATE('2026-03-11', 'YYYY-MM-DD'), TO_DATE('2026-03-12', 'YYYY-MM-DD'), 1502.07, 'RECEIVED', 'SUP003', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0273', TO_DATE('2026-03-10', 'YYYY-MM-DD'), TO_DATE('2026-03-13', 'YYYY-MM-DD'), TO_DATE('2026-03-14', 'YYYY-MM-DD'), 1811.87, 'RECEIVED', 'SUP003', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0274', TO_DATE('2026-03-11', 'YYYY-MM-DD'), TO_DATE('2026-03-16', 'YYYY-MM-DD'), TO_DATE('2026-03-18', 'YYYY-MM-DD'), 3199.81, 'RECEIVED', 'SUP007', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0275', TO_DATE('2026-03-12', 'YYYY-MM-DD'), TO_DATE('2026-03-17', 'YYYY-MM-DD'), TO_DATE('2026-03-20', 'YYYY-MM-DD'), 3726.99, 'RECEIVED', 'SUP007', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0276', TO_DATE('2026-03-15', 'YYYY-MM-DD'), TO_DATE('2026-03-18', 'YYYY-MM-DD'), TO_DATE('2026-03-16', 'YYYY-MM-DD'), 7122.96, 'RECEIVED', 'SUP002', 'S0053');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0277', TO_DATE('2026-03-23', 'YYYY-MM-DD'), TO_DATE('2026-03-26', 'YYYY-MM-DD'), TO_DATE('2026-03-27', 'YYYY-MM-DD'), 990.57, 'RECEIVED', 'SUP003', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0278', TO_DATE('2026-03-24', 'YYYY-MM-DD'), TO_DATE('2026-03-27', 'YYYY-MM-DD'), TO_DATE('2026-03-25', 'YYYY-MM-DD'), 3553.72, 'RECEIVED', 'SUP003', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0279', TO_DATE('2026-03-25', 'YYYY-MM-DD'), TO_DATE('2026-03-30', 'YYYY-MM-DD'), TO_DATE('2026-04-01', 'YYYY-MM-DD'), 2406.95, 'RECEIVED', 'SUP004', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0280', TO_DATE('2026-03-29', 'YYYY-MM-DD'), TO_DATE('2026-04-01', 'YYYY-MM-DD'), TO_DATE('2026-03-30', 'YYYY-MM-DD'), 3073.82, 'RECEIVED', 'SUP003', 'S0094');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0281', TO_DATE('2026-03-30', 'YYYY-MM-DD'), TO_DATE('2026-04-02', 'YYYY-MM-DD'), TO_DATE('2026-04-01', 'YYYY-MM-DD'), 6224.08, 'RECEIVED', 'SUP002', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0282', TO_DATE('2026-04-02', 'YYYY-MM-DD'), TO_DATE('2026-04-07', 'YYYY-MM-DD'), TO_DATE('2026-04-07', 'YYYY-MM-DD'), 1646.71, 'RECEIVED', 'SUP004', 'S0048');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0283', TO_DATE('2026-04-04', 'YYYY-MM-DD'), TO_DATE('2026-04-07', 'YYYY-MM-DD'), TO_DATE('2026-04-06', 'YYYY-MM-DD'), 2512.7, 'RECEIVED', 'SUP001', 'S0094');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0284', TO_DATE('2026-04-04', 'YYYY-MM-DD'), TO_DATE('2026-04-09', 'YYYY-MM-DD'), TO_DATE('2026-04-11', 'YYYY-MM-DD'), 1143.65, 'RECEIVED', 'SUP004', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0285', TO_DATE('2026-04-04', 'YYYY-MM-DD'), TO_DATE('2026-04-09', 'YYYY-MM-DD'), NULL, 3362.66, 'CANCELLED', 'SUP005', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0286', TO_DATE('2026-04-05', 'YYYY-MM-DD'), TO_DATE('2026-04-08', 'YYYY-MM-DD'), TO_DATE('2026-04-09', 'YYYY-MM-DD'), 3272.0, 'RECEIVED', 'SUP003', 'S0029');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0287', TO_DATE('2026-04-16', 'YYYY-MM-DD'), TO_DATE('2026-04-23', 'YYYY-MM-DD'), NULL, 3094.83, 'CANCELLED', 'SUP010', 'S0057');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0288', TO_DATE('2026-04-17', 'YYYY-MM-DD'), TO_DATE('2026-04-22', 'YYYY-MM-DD'), TO_DATE('2026-04-25', 'YYYY-MM-DD'), 2207.07, 'RECEIVED', 'SUP006', 'S0033');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0289', TO_DATE('2026-04-17', 'YYYY-MM-DD'), TO_DATE('2026-04-20', 'YYYY-MM-DD'), TO_DATE('2026-04-21', 'YYYY-MM-DD'), 9208.58, 'RECEIVED', 'SUP001', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0290', TO_DATE('2026-04-20', 'YYYY-MM-DD'), TO_DATE('2026-04-23', 'YYYY-MM-DD'), TO_DATE('2026-04-24', 'YYYY-MM-DD'), 7572.5, 'RECEIVED', 'SUP002', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0291', TO_DATE('2026-04-23', 'YYYY-MM-DD'), TO_DATE('2026-04-28', 'YYYY-MM-DD'), TO_DATE('2026-05-01', 'YYYY-MM-DD'), 1859.58, 'RECEIVED', 'SUP004', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0292', TO_DATE('2026-04-24', 'YYYY-MM-DD'), TO_DATE('2026-05-01', 'YYYY-MM-DD'), TO_DATE('2026-05-04', 'YYYY-MM-DD'), 848.79, 'RECEIVED', 'SUP009', 'S0042');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0293', TO_DATE('2026-04-28', 'YYYY-MM-DD'), TO_DATE('2026-05-03', 'YYYY-MM-DD'), TO_DATE('2026-05-04', 'YYYY-MM-DD'), 1181.36, 'RECEIVED', 'SUP004', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0294', TO_DATE('2026-04-29', 'YYYY-MM-DD'), TO_DATE('2026-05-04', 'YYYY-MM-DD'), TO_DATE('2026-05-04', 'YYYY-MM-DD'), 8601.23, 'RECEIVED', 'SUP005', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0295', TO_DATE('2026-04-29', 'YYYY-MM-DD'), TO_DATE('2026-05-02', 'YYYY-MM-DD'), TO_DATE('2026-05-01', 'YYYY-MM-DD'), 4388.47, 'RECEIVED', 'SUP001', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0296', TO_DATE('2026-05-03', 'YYYY-MM-DD'), TO_DATE('2026-05-08', 'YYYY-MM-DD'), TO_DATE('2026-05-09', 'YYYY-MM-DD'), 3347.71, 'RECEIVED', 'SUP007', 'S0048');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0297', TO_DATE('2026-05-04', 'YYYY-MM-DD'), TO_DATE('2026-05-07', 'YYYY-MM-DD'), TO_DATE('2026-05-08', 'YYYY-MM-DD'), 3176.81, 'RECEIVED', 'SUP003', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0298', TO_DATE('2026-05-11', 'YYYY-MM-DD'), TO_DATE('2026-05-16', 'YYYY-MM-DD'), TO_DATE('2026-05-17', 'YYYY-MM-DD'), 9261.88, 'RECEIVED', 'SUP006', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0299', TO_DATE('2026-05-14', 'YYYY-MM-DD'), TO_DATE('2026-05-19', 'YYYY-MM-DD'), TO_DATE('2026-05-18', 'YYYY-MM-DD'), 2939.64, 'RECEIVED', 'SUP004', 'S0106');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0300', TO_DATE('2026-05-15', 'YYYY-MM-DD'), TO_DATE('2026-05-18', 'YYYY-MM-DD'), NULL, 3146.59, 'APPROVED', 'SUP003', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0301', TO_DATE('2026-05-19', 'YYYY-MM-DD'), TO_DATE('2026-05-24', 'YYYY-MM-DD'), TO_DATE('2026-05-26', 'YYYY-MM-DD'), 2594.69, 'RECEIVED', 'SUP008', 'S0057');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0302', TO_DATE('2026-05-21', 'YYYY-MM-DD'), NULL, NULL, 2011.52, 'PENDING', 'SUP003', 'S0030');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0303', TO_DATE('2026-05-22', 'YYYY-MM-DD'), TO_DATE('2026-05-27', 'YYYY-MM-DD'), TO_DATE('2026-05-30', 'YYYY-MM-DD'), 5298.53, 'RECEIVED', 'SUP008', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0304', TO_DATE('2026-05-22', 'YYYY-MM-DD'), TO_DATE('2026-05-25', 'YYYY-MM-DD'), TO_DATE('2026-05-25', 'YYYY-MM-DD'), 738.62, 'RECEIVED', 'SUP003', 'S0005');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0305', TO_DATE('2026-05-23', 'YYYY-MM-DD'), TO_DATE('2026-05-26', 'YYYY-MM-DD'), TO_DATE('2026-05-27', 'YYYY-MM-DD'), 5398.62, 'RECEIVED', 'SUP001', 'S0098');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0306', TO_DATE('2026-05-24', 'YYYY-MM-DD'), TO_DATE('2026-05-29', 'YYYY-MM-DD'), TO_DATE('2026-05-28', 'YYYY-MM-DD'), 4770.99, 'RECEIVED', 'SUP005', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0307', TO_DATE('2026-05-30', 'YYYY-MM-DD'), TO_DATE('2026-06-04', 'YYYY-MM-DD'), TO_DATE('2026-06-03', 'YYYY-MM-DD'), 2991.1, 'RECEIVED', 'SUP004', 'S0024');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0308', TO_DATE('2026-06-01', 'YYYY-MM-DD'), TO_DATE('2026-06-04', 'YYYY-MM-DD'), TO_DATE('2026-06-05', 'YYYY-MM-DD'), 3627.68, 'RECEIVED', 'SUP002', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0309', TO_DATE('2026-06-02', 'YYYY-MM-DD'), TO_DATE('2026-06-05', 'YYYY-MM-DD'), TO_DATE('2026-06-05', 'YYYY-MM-DD'), 13239.37, 'RECEIVED', 'SUP002', 'S0087');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0310', TO_DATE('2026-06-08', 'YYYY-MM-DD'), TO_DATE('2026-06-13', 'YYYY-MM-DD'), NULL, 5810.11, 'APPROVED', 'SUP006', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0311', TO_DATE('2026-06-10', 'YYYY-MM-DD'), TO_DATE('2026-06-15', 'YYYY-MM-DD'), NULL, 3454.6, 'APPROVED', 'SUP007', 'S0047');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0312', TO_DATE('2026-06-11', 'YYYY-MM-DD'), TO_DATE('2026-06-16', 'YYYY-MM-DD'), NULL, 3039.27, 'APPROVED', 'SUP007', 'S0096');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0313', TO_DATE('2026-06-11', 'YYYY-MM-DD'), TO_DATE('2026-06-16', 'YYYY-MM-DD'), TO_DATE('2026-06-18', 'YYYY-MM-DD'), 4164.08, 'RECEIVED', 'SUP007', 'S0064');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0314', TO_DATE('2026-06-12', 'YYYY-MM-DD'), TO_DATE('2026-06-15', 'YYYY-MM-DD'), TO_DATE('2026-06-15', 'YYYY-MM-DD'), 5705.21, 'RECEIVED', 'SUP002', 'S0049');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0315', TO_DATE('2026-06-12', 'YYYY-MM-DD'), TO_DATE('2026-06-15', 'YYYY-MM-DD'), TO_DATE('2026-06-14', 'YYYY-MM-DD'), 11690.68, 'RECEIVED', 'SUP001', 'S0098');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0316', TO_DATE('2026-06-14', 'YYYY-MM-DD'), TO_DATE('2026-06-17', 'YYYY-MM-DD'), TO_DATE('2026-06-17', 'YYYY-MM-DD'), 7244.45, 'RECEIVED', 'SUP001', 'S0088');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0317', TO_DATE('2026-06-17', 'YYYY-MM-DD'), NULL, NULL, 5569.14, 'PENDING', 'SUP011', 'S0045');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0318', TO_DATE('2026-06-20', 'YYYY-MM-DD'), TO_DATE('2026-06-25', 'YYYY-MM-DD'), TO_DATE('2026-06-26', 'YYYY-MM-DD'), 2110.58, 'RECEIVED', 'SUP004', 'S0053');
INSERT INTO Purchase_Orders (PurchaseOrderID, OrderDate, ExpectedDeliveryDate, ReceivedDate, TotalAmount, Status, SupplierID, StaffID)
VALUES ('PO0319', TO_DATE('2026-06-25', 'YYYY-MM-DD'), TO_DATE('2026-06-28', 'YYYY-MM-DD'), TO_DATE('2026-06-29', 'YYYY-MM-DD'), 5808.86, 'RECEIVED', 'SUP002', 'S0048');

-- ── Purchase_Order_Items ──
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0001', 'I0009', 176, 176, 27.51, 4841.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0001', 'I0014', 158, 158, 17.47, 2760.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0001', 'I0059', 133, 133, 1.61, 214.13);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0001', 'I0029', 50, 50, 9.1, 455.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0001', 'I0024', 102, 102, 4.25, 433.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0002', 'I0010', 30, 30, 26.55, 796.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0002', 'I0120', 39, 39, 6.41, 249.99);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0002', 'I0040', 32, 32, 14.72, 471.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0003', 'I0025', 13, 13, 12.91, 167.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0003', 'I0100', 27, 27, 35.96, 970.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0003', 'I0065', 24, 24, 7.51, 180.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0003', 'I0040', 17, 17, 13.42, 228.14);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0004', 'I0049', 138, 132, 3.45, 476.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0004', 'I0104', 20, 20, 8.66, 173.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0004', 'I0069', 182, 165, 6.47, 1177.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0004', 'I0119', 161, 154, 17.65, 2841.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0005', 'I0004', 29, 29, 2.78, 80.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0005', 'I0024', 72, 72, 4.63, 333.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0005', 'I0064', 167, 167, 19.2, 3206.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0005', 'I0059', 163, 163, 1.55, 252.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0006', 'I0021', 59, 53, 29.01, 1711.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0006', 'I0120', 10, 10, 5.04, 50.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0006', 'I0024', 133, 133, 4.91, 653.03);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0006', 'I0005', 14, 12, 24.26, 339.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0006', 'I0115', 7, 6, 25.18, 176.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0007', 'I0069', 89, 80, 6.7, 596.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0007', 'I0004', 109, 103, 2.48, 270.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0007', 'I0084', 159, 153, 28.39, 4514.01);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0007', 'I0014', 170, 160, 16.57, 2816.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0007', 'I0104', 162, 146, 9.28, 1503.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0007', 'I0059', 166, 151, 1.37, 227.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0008', 'I0045', 10, 10, 6.94, 69.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0008', 'I0030', 13, 13, 26.56, 345.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0009', 'I0017', 30, 26, 12.99, 389.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0009', 'I0012', 34, 25, 29.21, 993.14);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0009', 'I0102', 38, 37, 28.45, 1081.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0009', 'I0092', 32, 32, 22.04, 705.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0009', 'I0002', 8, 6, 8.52, 68.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0009', 'I0057', 18, 13, 21.5, 387.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0010', 'I0003', 59, 55, 16.78, 990.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0010', 'I0043', 27, 24, 26.44, 713.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0010', 'I0008', 19, 19, 10.36, 196.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0010', 'I0033', 41, 40, 15.17, 621.97);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0011', 'I0024', 165, 165, 4.19, 691.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0011', 'I0069', 131, 131, 8.15, 1067.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0011', 'I0029', 156, 156, 7.92, 1235.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0011', 'I0084', 114, 114, 29.48, 3360.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0011', 'I0104', 153, 153, 8.53, 1305.09);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0012', 'I0052', 24, 21, 34.76, 834.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0012', 'I0042', 28, 27, 24.12, 675.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0012', 'I0097', 37, 35, 25.06, 927.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0012', 'I0007', 30, 28, 29.58, 887.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0012', 'I0098', 51, 48, 20.28, 1034.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0012', 'I0002', 39, 38, 9.18, 358.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0013', 'I0029', 68, 64, 9.29, 631.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0013', 'I0009', 192, 187, 29.4, 5644.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0013', 'I0069', 51, 46, 6.58, 335.58);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0013', 'I0064', 33, 32, 20.83, 687.39);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0013', 'I0104', 40, 40, 8.67, 346.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0014', 'I0029', 152, 152, 8.29, 1260.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0014', 'I0119', 172, 172, 16.98, 2920.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0014', 'I0024', 199, 199, 4.98, 991.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0014', 'I0049', 184, 184, 3.45, 634.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0014', 'I0009', 70, 70, 32.46, 2272.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0014', 'I0089', 196, 196, 6.46, 1266.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0015', 'I0098', 15, 15, 23.18, 347.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0015', 'I0003', 13, 13, 16.14, 209.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0015', 'I0093', 41, 41, 5.01, 205.41);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0015', 'I0073', 10, 10, 14.11, 141.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0016', 'I0072', 6, 5, 8.08, 48.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0016', 'I0042', 22, 21, 23.55, 518.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0016', 'I0057', 13, 13, 20.72, 269.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0016', 'I0102', 9, 8, 28.39, 255.51);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0016', 'I0077', 13, 11, 24.74, 321.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0017', 'I0100', 11, 11, 36.43, 400.73);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0017', 'I0025', 30, 30, 14.2, 426.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0017', 'I0010', 5, 5, 30.7, 153.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0017', 'I0020', 28, 28, 15.84, 443.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0018', 'I0080', 26, 26, 7.15, 185.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0018', 'I0120', 5, 5, 5.25, 26.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0018', 'I0105', 34, 34, 4.55, 154.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0018', 'I0025', 6, 6, 15.15, 90.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0019', 'I0007', 28, 27, 30.91, 865.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0019', 'I0097', 13, 13, 22.33, 290.29);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0019', 'I0062', 22, 22, 11.77, 258.94);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0019', 'I0072', 26, 23, 7.88, 204.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0020', 'I0098', 73, 70, 19.32, 1410.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0020', 'I0088', 50, 49, 16.67, 833.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0020', 'I0103', 32, 29, 14.83, 474.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0021', 'I0105', 10, 10, 5.2, 52.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0021', 'I0030', 32, 32, 23.5, 752.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0021', 'I0035', 7, 7, 29.54, 206.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0021', 'I0080', 5, 5, 7.88, 39.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0021', 'I0005', 17, 17, 25.43, 432.31);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0021', 'I0050', 34, 34, 6.94, 235.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0022', 'I0059', 149, 135, 1.7, 253.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0022', 'I0089', 149, 136, 6.5, 968.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0022', 'I0024', 58, 54, 4.94, 286.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0023', 'I0073', 63, 52, 14.45, 910.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0023', 'I0038', 32, 32, 18.73, 599.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0023', 'I0058', 26, 22, 29.58, 769.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0024', 'I0010', 20, 20, 26.85, 537.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0024', 'I0040', 36, 36, 12.07, 434.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0024', 'I0030', 29, 29, 21.77, 631.33);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0025', 'I0098', 46, 43, 20.4, 938.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0025', 'I0073', 11, 11, 12.7, 139.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0025', 'I0043', 13, 12, 28.63, 372.19);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0025', 'I0058', 43, 41, 30.0, 1290.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0026', 'I0076', 66, 53, 9.63, 635.58);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0026', 'I0006', 156, 156, 3.26, 508.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0026', 'I0071', 163, 149, 7.35, 1198.05);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0026', 'I0106', 73, 64, 22.1, 1613.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0027', 'I0102', 40, 38, 29.21, 1168.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0027', 'I0043', 13, 11, 30.11, 391.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0027', 'I0028', 77, 75, 4.46, 343.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0027', 'I0052', 11, 10, 29.91, 329.01);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0027', 'I0033', 37, 33, 13.79, 510.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0028', 'I0097', 16, 15, 26.2, 419.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0028', 'I0078', 20, 19, 28.62, 572.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0028', 'I0043', 14, 14, 29.93, 419.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0028', 'I0077', 21, 18, 23.13, 485.73);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0028', 'I0063', 21, 19, 28.59, 600.39);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0028', 'I0038', 26, 26, 22.55, 586.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0029', 'I0062', 25, 23, 13.42, 335.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0029', 'I0057', 27, 25, 22.0, 594.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0030', 'I0041', 23, 23, 3.12, 71.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0030', 'I0106', 79, 79, 21.06, 1663.74);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0031', 'I0016', 30, 30, 9.52, 285.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0031', 'I0051', 175, 175, 5.69, 995.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0031', 'I0071', 128, 128, 6.49, 830.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0031', 'I0011', 107, 107, 6.61, 707.27);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0031', 'I0106', 129, 129, 21.14, 2727.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0032', 'I0080', 29, 29, 6.93, 200.97);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0032', 'I0030', 14, 14, 25.87, 362.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0032', 'I0075', 19, 19, 36.28, 689.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0032', 'I0035', 17, 17, 32.15, 546.55);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0033', 'I0084', 123, 123, 24.99, 3073.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0033', 'I0029', 144, 144, 8.86, 1275.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0033', 'I0064', 116, 116, 20.78, 2410.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0033', 'I0089', 182, 182, 6.49, 1181.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0034', 'I0119', 80, 78, 18.34, 1467.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0034', 'I0109', 44, 40, 18.45, 811.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0035', 'I0050', 21, 21, 6.15, 129.15);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0035', 'I0005', 34, 34, 25.69, 873.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0036', 'I0025', 6, 4, 12.54, 75.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0036', 'I0045', 6, 6, 6.39, 38.34);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0036', 'I0080', 38, 28, 7.12, 270.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0037', 'I0033', 28, 28, 12.91, 361.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0037', 'I0008', 21, 19, 11.36, 238.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0038', 'I0104', 35, 35, 10.18, 356.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0038', 'I0064', 91, 91, 21.81, 1984.71);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0038', 'I0004', 188, 188, 2.51, 471.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0038', 'I0114', 168, 168, 12.44, 2089.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0038', 'I0119', 110, 110, 16.53, 1818.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0039', 'I0029', 48, 48, 7.8, 374.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0039', 'I0049', 87, 87, 3.31, 287.97);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0039', 'I0114', 131, 131, 12.41, 1625.71);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0039', 'I0024', 106, 106, 5.08, 538.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0039', 'I0059', 191, 191, 1.6, 305.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0040', 'I0024', 64, 63, 4.48, 286.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0040', 'I0084', 47, 47, 25.31, 1189.57);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0040', 'I0119', 133, 131, 16.23, 2158.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0040', 'I0079', 175, 169, 27.34, 4784.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0041', 'I0110', 6, 0, 6.47, 38.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0041', 'I0015', 10, 0, 2.61, 26.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0041', 'I0115', 37, 0, 25.98, 961.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0042', 'I0032', 16, 14, 19.98, 319.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0042', 'I0062', 18, 16, 13.91, 250.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0043', 'I0027', 31, 22, 17.24, 534.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0043', 'I0002', 21, 20, 9.63, 202.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0043', 'I0022', 20, 14, 20.94, 418.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0043', 'I0062', 25, 24, 11.48, 287.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0044', 'I0049', 156, 143, 3.68, 574.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0044', 'I0089', 30, 30, 6.5, 195.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0044', 'I0024', 152, 140, 4.48, 680.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0044', 'I0014', 67, 65, 19.28, 1291.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0044', 'I0009', 122, 111, 28.84, 3518.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0044', 'I0069', 84, 80, 8.01, 672.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0045', 'I0004', 195, 195, 2.5, 487.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0045', 'I0084', 135, 135, 27.17, 3667.95);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0045', 'I0014', 43, 43, 19.1, 821.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0045', 'I0059', 134, 134, 1.67, 223.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0046', 'I0061', 106, 100, 12.36, 1310.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0046', 'I0009', 141, 127, 27.68, 3902.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0047', 'I0088', 62, 58, 15.89, 985.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0047', 'I0083', 64, 54, 15.1, 966.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0047', 'I0038', 59, 55, 20.25, 1194.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0047', 'I0063', 79, 70, 26.44, 2088.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0047', 'I0003', 50, 48, 14.54, 727.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0048', 'I0006', 58, 58, 3.06, 177.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0048', 'I0051', 123, 123, 5.06, 622.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0048', 'I0021', 78, 78, 31.79, 2479.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0049', 'I0087', 40, 40, 33.36, 1334.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0049', 'I0083', 37, 33, 14.19, 525.03);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0049', 'I0063', 30, 30, 28.33, 849.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0049', 'I0002', 15, 15, 10.3, 154.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0050', 'I0029', 76, 75, 8.49, 645.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0050', 'I0004', 161, 161, 2.73, 439.53);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0050', 'I0014', 99, 96, 16.24, 1607.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0051', 'I0102', 6, 5, 27.81, 166.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0051', 'I0057', 27, 20, 18.55, 500.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0051', 'I0012', 24, 20, 28.18, 676.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0052', 'I0108', 75, 70, 26.63, 1997.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0052', 'I0018', 52, 49, 24.91, 1295.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0052', 'I0098', 67, 67, 22.6, 1514.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0052', 'I0053', 79, 77, 33.77, 2667.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0053', 'I0109', 32, 30, 18.35, 587.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0053', 'I0089', 134, 126, 6.56, 879.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0053', 'I0064', 53, 50, 20.41, 1081.73);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0053', 'I0119', 117, 109, 17.24, 2017.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0054', 'I0058', 51, 48, 30.37, 1548.87);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0054', 'I0093', 30, 29, 5.1, 153.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0054', 'I0003', 29, 28, 14.71, 426.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0054', 'I0018', 65, 63, 26.01, 1690.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0054', 'I0053', 71, 63, 33.37, 2369.27);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0055', 'I0003', 36, 0, 16.12, 580.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0055', 'I0108', 44, 0, 28.53, 1255.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0055', 'I0043', 41, 0, 27.5, 1127.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0055', 'I0103', 14, 0, 16.96, 237.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0056', 'I0049', 157, 157, 3.05, 478.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0056', 'I0029', 21, 21, 8.09, 169.89);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0056', 'I0089', 154, 154, 6.1, 939.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0056', 'I0004', 65, 65, 2.54, 165.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0056', 'I0069', 130, 130, 8.06, 1047.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0056', 'I0109', 184, 184, 16.06, 2955.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0057', 'I0061', 191, 182, 11.83, 2259.53);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0057', 'I0080', 31, 29, 6.34, 196.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0057', 'I0051', 151, 150, 4.81, 726.31);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0057', 'I0091', 178, 171, 1.72, 306.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0057', 'I0095', 8, 8, 11.75, 94.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0058', 'I0064', 23, 21, 18.45, 424.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0058', 'I0089', 151, 150, 5.21, 786.71);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0058', 'I0114', 58, 57, 12.39, 718.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0058', 'I0029', 60, 59, 7.86, 471.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0058', 'I0014', 195, 187, 18.64, 3634.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0058', 'I0079', 134, 128, 29.2, 3912.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0059', 'I0071', 129, 129, 6.9, 890.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0059', 'I0016', 45, 45, 9.0, 405.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0059', 'I0011', 125, 125, 7.43, 928.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0059', 'I0106', 171, 171, 22.46, 3840.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0060', 'I0020', 37, 31, 12.58, 465.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0060', 'I0010', 15, 15, 30.55, 458.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0060', 'I0050', 13, 13, 6.17, 80.21);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0060', 'I0115', 37, 35, 28.04, 1037.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0060', 'I0070', 22, 20, 29.06, 639.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0060', 'I0030', 11, 11, 21.91, 241.01);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0061', 'I0017', 22, 21, 15.11, 332.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0061', 'I0102', 8, 8, 28.74, 229.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0061', 'I0062', 8, 7, 13.6, 108.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0061', 'I0052', 31, 29, 28.47, 882.57);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0061', 'I0092', 17, 15, 22.07, 375.19);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0061', 'I0012', 30, 29, 29.04, 871.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0062', 'I0010', 7, 6, 28.69, 200.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0062', 'I0075', 26, 23, 36.48, 948.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0062', 'I0025', 17, 15, 13.45, 228.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0062', 'I0035', 13, 13, 28.97, 376.61);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0063', 'I0100', 7, 7, 34.75, 243.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0063', 'I0010', 11, 11, 25.73, 283.03);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0063', 'I0085', 24, 24, 12.97, 311.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0063', 'I0015', 40, 40, 2.5, 100.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0063', 'I0095', 5, 5, 11.62, 58.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0064', 'I0111', 50, 50, 22.7, 1135.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0064', 'I0071', 180, 180, 6.37, 1146.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0065', 'I0035', 31, 31, 25.77, 798.87);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0065', 'I0015', 7, 7, 2.49, 17.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0065', 'I0075', 29, 29, 33.17, 961.93);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0065', 'I0080', 9, 9, 6.46, 58.14);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0065', 'I0010', 5, 5, 30.88, 154.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0066', 'I0091', 126, 126, 1.76, 221.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0066', 'I0016', 91, 91, 9.28, 844.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0066', 'I0106', 28, 28, 20.2, 565.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0066', 'I0041', 34, 34, 2.99, 101.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0066', 'I0066', 166, 166, 20.88, 3466.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0067', 'I0020', 26, 25, 15.12, 393.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0067', 'I0040', 10, 10, 12.62, 126.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0067', 'I0004', 132, 122, 2.59, 341.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0067', 'I0079', 76, 70, 27.12, 2061.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0068', 'I0049', 181, 170, 3.03, 548.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0068', 'I0079', 184, 179, 28.56, 5255.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0068', 'I0014', 119, 109, 18.26, 2172.94);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0068', 'I0084', 145, 141, 26.57, 3852.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0069', 'I0105', 39, 39, 4.68, 182.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0069', 'I0120', 7, 7, 6.38, 44.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0069', 'I0085', 26, 26, 13.1, 340.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0070', 'I0109', 23, 23, 19.19, 441.37);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0070', 'I0009', 199, 199, 32.35, 6437.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0070', 'I0089', 177, 177, 5.67, 1003.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0070', 'I0049', 96, 96, 3.01, 288.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0071', 'I0092', 38, 36, 23.0, 874.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0071', 'I0032', 17, 17, 24.87, 422.79);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0071', 'I0012', 28, 28, 29.39, 822.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0071', 'I0038', 49, 49, 18.22, 892.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0071', 'I0098', 41, 40, 20.16, 826.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0072', 'I0008', 37, 37, 12.12, 448.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0072', 'I0053', 66, 62, 36.8, 2428.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0072', 'I0058', 60, 59, 35.87, 2152.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0072', 'I0093', 40, 40, 5.0, 200.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0073', 'I0098', 24, 21, 18.92, 454.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0073', 'I0052', 23, 22, 35.74, 822.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0073', 'I0053', 33, 32, 30.12, 993.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0073', 'I0077', 34, 31, 21.68, 737.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0073', 'I0063', 60, 55, 31.38, 1882.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0073', 'I0103', 16, 14, 16.67, 266.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0074', 'I0109', 175, 175, 18.71, 3274.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0074', 'I0059', 35, 35, 1.59, 55.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0074', 'I0029', 95, 95, 8.11, 770.45);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0074', 'I0104', 40, 40, 9.4, 376.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0075', 'I0056', 131, 117, 6.17, 808.27);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0075', 'I0066', 39, 38, 18.59, 725.01);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0075', 'I0104', 40, 39, 8.54, 341.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0075', 'I0084', 153, 153, 24.39, 3731.67);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0076', 'I0085', 12, 12, 12.23, 146.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0076', 'I0095', 11, 10, 12.41, 136.51);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0076', 'I0016', 101, 101, 9.35, 944.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0077', 'I0069', 125, 113, 6.7, 837.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0077', 'I0009', 144, 139, 30.87, 4445.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0077', 'I0014', 169, 154, 18.69, 3158.61);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0078', 'I0078', 75, 74, 29.12, 2184.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0078', 'I0003', 40, 40, 13.98, 559.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0078', 'I0008', 53, 47, 12.14, 643.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0079', 'I0027', 40, 39, 20.89, 835.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0079', 'I0062', 20, 18, 11.95, 239.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0079', 'I0022', 40, 39, 22.0, 880.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0079', 'I0098', 46, 43, 20.31, 934.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0079', 'I0108', 58, 52, 23.16, 1343.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0079', 'I0037', 34, 31, 30.15, 1025.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0080', 'I0091', 138, 138, 1.75, 241.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0080', 'I0046', 54, 54, 12.73, 687.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0081', 'I0091', 59, 59, 2.04, 120.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0081', 'I0046', 173, 173, 13.29, 2299.17);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0081', 'I0071', 127, 127, 7.63, 969.01);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0081', 'I0061', 130, 130, 13.75, 1787.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0082', 'I0088', 10, 10, 17.27, 172.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0082', 'I0093', 26, 26, 5.24, 136.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0083', 'I0097', 22, 0, 22.62, 497.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0083', 'I0072', 5, 0, 8.9, 44.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0083', 'I0077', 24, 0, 22.2, 532.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0083', 'I0032', 14, 0, 23.95, 335.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0084', 'I0093', 45, 45, 4.57, 205.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0084', 'I0097', 10, 10, 23.5, 235.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0084', 'I0037', 33, 31, 34.06, 1123.98);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0085', 'I0115', 20, 19, 24.28, 485.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0085', 'I0010', 30, 27, 31.22, 936.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0086', 'I0088', 22, 19, 15.56, 342.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0086', 'I0008', 69, 63, 12.5, 862.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0086', 'I0053', 35, 35, 35.26, 1234.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0087', 'I0024', 86, 86, 4.94, 424.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0087', 'I0014', 140, 140, 18.88, 2643.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0087', 'I0009', 61, 61, 28.92, 1764.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0087', 'I0059', 77, 77, 1.71, 131.67);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0088', 'I0072', 40, 40, 9.17, 366.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0088', 'I0103', 18, 18, 15.11, 271.98);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0088', 'I0003', 29, 29, 14.26, 413.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0088', 'I0043', 61, 54, 29.71, 1812.31);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0089', 'I0032', 15, 11, 23.9, 358.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0089', 'I0092', 6, 5, 18.8, 112.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0089', 'I0072', 29, 26, 7.75, 224.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0089', 'I0097', 36, 25, 26.19, 942.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0090', 'I0084', 193, 193, 27.92, 5388.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0090', 'I0114', 27, 27, 12.95, 349.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0090', 'I0014', 62, 62, 20.05, 1243.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0091', 'I0076', 120, 120, 8.57, 1028.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0091', 'I0046', 189, 189, 13.04, 2464.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0091', 'I0061', 107, 107, 12.01, 1285.07);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0091', 'I0111', 138, 138, 23.54, 3248.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0091', 'I0051', 86, 86, 5.02, 431.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0092', 'I0111', 137, 137, 21.36, 2926.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0092', 'I0031', 151, 151, 9.85, 1487.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0092', 'I0061', 23, 23, 12.24, 281.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0092', 'I0086', 158, 158, 21.67, 3423.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0093', 'I0091', 189, 189, 2.04, 385.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0093', 'I0016', 163, 163, 9.69, 1579.47);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0094', 'I0002', 9, 9, 9.5, 85.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0094', 'I0077', 16, 15, 23.84, 381.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0095', 'I0079', 146, 133, 30.3, 4423.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0095', 'I0111', 72, 66, 21.17, 1524.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0095', 'I0084', 22, 21, 26.71, 587.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0096', 'I0050', 12, 10, 7.29, 87.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0096', 'I0031', 177, 173, 8.84, 1564.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0096', 'I0014', 109, 106, 18.78, 2047.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0096', 'I0066', 129, 127, 17.07, 2202.03);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0096', 'I0119', 45, 41, 18.77, 844.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0097', 'I0049', 106, 103, 3.13, 331.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0097', 'I0079', 108, 106, 30.56, 3300.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0097', 'I0029', 69, 64, 9.23, 636.87);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0097', 'I0084', 144, 132, 24.93, 3589.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0097', 'I0004', 175, 158, 2.74, 479.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0097', 'I0009', 141, 127, 31.01, 4372.41);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0098', 'I0071', 44, 44, 7.63, 335.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0098', 'I0046', 172, 172, 14.03, 2413.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0098', 'I0041', 154, 154, 3.41, 525.14);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0099', 'I0021', 107, 107, 31.37, 3356.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0099', 'I0061', 190, 190, 13.81, 2623.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0099', 'I0071', 140, 140, 6.97, 975.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0099', 'I0111', 62, 62, 20.5, 1271.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0099', 'I0016', 127, 127, 10.04, 1275.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0100', 'I0042', 34, 30, 23.57, 801.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0100', 'I0027', 7, 6, 19.39, 135.73);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0100', 'I0092', 19, 18, 20.82, 395.58);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0100', 'I0107', 12, 11, 9.47, 113.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0101', 'I0024', 31, 28, 4.89, 151.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0101', 'I0074', 39, 38, 30.53, 1190.67);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0101', 'I0054', 92, 84, 5.9, 542.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0101', 'I0064', 154, 152, 21.1, 3249.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0102', 'I0060', 17, 16, 37.66, 640.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0102', 'I0004', 187, 173, 2.47, 461.89);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0102', 'I0094', 134, 125, 2.46, 329.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0102', 'I0066', 138, 138, 20.49, 2827.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0102', 'I0114', 43, 41, 11.14, 479.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0102', 'I0044', 199, 188, 8.19, 1629.81);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0103', 'I0066', 90, 0, 20.38, 1834.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0103', 'I0036', 166, 0, 17.87, 2966.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0104', 'I0029', 86, 86, 9.23, 793.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0104', 'I0024', 126, 126, 4.41, 555.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0104', 'I0059', 93, 93, 1.56, 145.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0104', 'I0119', 26, 26, 18.51, 481.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0105', 'I0028', 13, 13, 4.33, 56.29);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0105', 'I0037', 5, 5, 33.87, 169.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0105', 'I0103', 10, 10, 17.42, 174.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0105', 'I0052', 11, 11, 31.62, 347.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0106', 'I0106', 68, 0, 21.61, 1469.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0106', 'I0026', 128, 0, 2.51, 321.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0106', 'I0071', 192, 0, 6.73, 1292.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0106', 'I0006', 107, 0, 3.22, 344.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0106', 'I0101', 179, 0, 27.47, 4917.13);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0106', 'I0031', 162, 0, 9.85, 1595.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0107', 'I0019', 183, 183, 14.58, 2668.14);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0107', 'I0119', 196, 196, 17.98, 3524.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0107', 'I0009', 173, 173, 29.76, 5148.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0107', 'I0109', 146, 146, 16.86, 2461.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0107', 'I0069', 99, 99, 7.96, 788.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0108', 'I0069', 85, 84, 6.93, 589.05);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0108', 'I0064', 139, 130, 21.36, 2969.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0108', 'I0044', 165, 162, 7.68, 1267.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0108', 'I0004', 146, 143, 2.83, 413.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0109', 'I0033', 34, 32, 14.29, 485.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0109', 'I0118', 68, 64, 12.53, 852.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0109', 'I0053', 77, 77, 33.12, 2550.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0109', 'I0083', 67, 64, 14.51, 972.17);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0110', 'I0030', 15, 14, 23.72, 355.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0110', 'I0055', 29, 24, 19.92, 577.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0110', 'I0010', 16, 12, 30.14, 482.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0111', 'I0013', 28, 28, 31.77, 889.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0111', 'I0098', 38, 35, 20.37, 774.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0111', 'I0043', 34, 34, 28.0, 952.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0111', 'I0063', 47, 43, 29.6, 1391.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0112', 'I0022', 21, 0, 20.92, 439.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0112', 'I0082', 37, 0, 5.87, 217.19);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0112', 'I0033', 31, 0, 15.08, 467.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0112', 'I0058', 53, 0, 31.75, 1682.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0113', 'I0092', 36, 29, 22.1, 795.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0113', 'I0082', 11, 9, 5.15, 56.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0113', 'I0062', 5, 5, 13.41, 67.05);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0113', 'I0057', 37, 26, 19.3, 714.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0114', 'I0071', 149, 149, 6.85, 1020.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0114', 'I0046', 139, 139, 15.0, 2085.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0115', 'I0021', 49, 49, 30.76, 1507.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0115', 'I0096', 22, 22, 11.16, 245.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0115', 'I0106', 27, 27, 21.51, 580.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0116', 'I0035', 5, 5, 27.08, 135.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0116', 'I0005', 26, 20, 23.79, 618.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0116', 'I0055', 11, 7, 20.42, 224.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0116', 'I0045', 11, 8, 6.92, 76.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0116', 'I0015', 33, 25, 2.83, 93.39);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0117', 'I0080', 23, 23, 7.64, 175.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0117', 'I0065', 35, 35, 7.08, 247.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0117', 'I0060', 7, 7, 35.34, 247.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0117', 'I0010', 20, 20, 34.14, 682.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0118', 'I0009', 90, 90, 32.21, 2898.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0118', 'I0064', 103, 103, 18.59, 1914.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0118', 'I0054', 78, 78, 5.19, 404.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0119', 'I0062', 32, 0, 13.62, 435.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0119', 'I0018', 57, 0, 24.19, 1378.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0119', 'I0088', 15, 0, 16.82, 252.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0119', 'I0033', 56, 0, 14.92, 835.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0120', 'I0049', 68, 61, 3.41, 231.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0120', 'I0099', 95, 89, 6.41, 608.95);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0120', 'I0004', 132, 127, 2.35, 310.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0120', 'I0119', 187, 172, 17.92, 3351.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0121', 'I0059', 102, 0, 1.76, 179.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0121', 'I0074', 96, 0, 30.07, 2886.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0121', 'I0024', 164, 0, 5.32, 872.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0121', 'I0079', 186, 0, 33.27, 6188.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0121', 'I0014', 118, 0, 18.91, 2231.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0122', 'I0001', 25, 25, 31.03, 775.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0122', 'I0071', 194, 194, 7.69, 1491.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0122', 'I0036', 116, 116, 16.73, 1940.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0122', 'I0011', 63, 63, 7.18, 452.34);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0122', 'I0016', 157, 157, 9.37, 1471.09);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0123', 'I0107', 16, 15, 10.12, 161.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0123', 'I0027', 19, 19, 20.82, 395.58);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0124', 'I0059', 146, 146, 1.78, 259.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0124', 'I0104', 28, 28, 10.52, 294.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0124', 'I0084', 193, 193, 26.05, 5027.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0125', 'I0109', 27, 27, 17.66, 476.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0125', 'I0019', 78, 78, 15.37, 1198.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0125', 'I0054', 22, 22, 5.6, 123.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0125', 'I0119', 45, 45, 19.23, 865.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0126', 'I0034', 179, 163, 5.08, 909.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0126', 'I0024', 95, 94, 5.0, 475.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0126', 'I0074', 82, 80, 30.03, 2462.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0126', 'I0094', 183, 178, 2.22, 406.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0126', 'I0064', 161, 155, 20.16, 3245.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0127', 'I0074', 87, 87, 29.66, 2580.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0127', 'I0109', 141, 130, 16.16, 2278.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0127', 'I0059', 43, 40, 1.56, 67.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0127', 'I0064', 31, 31, 21.53, 667.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0127', 'I0009', 107, 105, 32.46, 3473.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0128', 'I0104', 192, 181, 8.46, 1624.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0128', 'I0054', 78, 75, 5.0, 390.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0128', 'I0089', 54, 52, 6.23, 336.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0129', 'I0063', 76, 76, 28.71, 2181.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0129', 'I0067', 13, 13, 10.15, 131.95);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0129', 'I0088', 16, 14, 16.77, 268.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0130', 'I0105', 16, 16, 5.1, 81.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0130', 'I0025', 28, 28, 15.81, 442.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0130', 'I0120', 26, 26, 5.97, 155.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0130', 'I0100', 38, 38, 36.87, 1401.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0131', 'I0074', 175, 158, 26.85, 4698.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0131', 'I0049', 104, 95, 3.68, 382.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0132', 'I0026', 86, 86, 2.29, 196.94);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0132', 'I0041', 173, 173, 3.11, 538.03);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0132', 'I0061', 153, 153, 12.79, 1956.87);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0132', 'I0001', 184, 184, 34.13, 6279.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0132', 'I0021', 51, 51, 35.92, 1831.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0132', 'I0011', 144, 144, 7.47, 1075.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0133', 'I0020', 35, 35, 14.29, 500.15);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0133', 'I0075', 22, 22, 35.09, 771.98);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0133', 'I0085', 25, 25, 12.32, 308.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0133', 'I0080', 32, 32, 7.47, 239.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0134', 'I0107', 12, 11, 11.12, 133.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0134', 'I0032', 18, 16, 24.88, 447.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0134', 'I0057', 29, 26, 19.34, 560.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0134', 'I0017', 35, 34, 12.77, 446.95);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0134', 'I0002', 32, 31, 8.8, 281.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0134', 'I0067', 25, 23, 11.69, 292.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0135', 'I0084', 74, 74, 29.54, 2185.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0135', 'I0004', 118, 118, 2.46, 290.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0135', 'I0079', 152, 152, 33.61, 5108.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0135', 'I0009', 64, 64, 31.33, 2005.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0136', 'I0023', 52, 51, 20.95, 1089.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0136', 'I0103', 30, 27, 16.49, 494.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0136', 'I0033', 40, 32, 15.89, 635.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0136', 'I0063', 69, 59, 28.13, 1940.97);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0136', 'I0068', 22, 19, 3.76, 82.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0137', 'I0025', 17, 12, 14.26, 242.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0137', 'I0060', 39, 33, 31.57, 1231.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0137', 'I0035', 13, 10, 26.17, 340.21);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0137', 'I0070', 39, 29, 36.61, 1427.79);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0138', 'I0049', 137, 137, 3.5, 479.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0138', 'I0089', 63, 63, 6.91, 435.33);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0138', 'I0054', 54, 54, 5.9, 318.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0138', 'I0044', 100, 100, 8.47, 847.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0139', 'I0114', 195, 195, 13.04, 2542.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0139', 'I0044', 48, 48, 9.08, 435.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0140', 'I0058', 57, 55, 32.41, 1847.37);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0140', 'I0098', 73, 66, 20.61, 1504.53);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0140', 'I0018', 77, 73, 25.7, 1978.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0140', 'I0008', 58, 54, 12.8, 742.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0141', 'I0118', 35, 30, 11.54, 403.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0141', 'I0033', 80, 80, 13.5, 1080.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0141', 'I0063', 14, 14, 28.4, 397.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0141', 'I0078', 30, 27, 32.17, 965.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0141', 'I0103', 40, 39, 16.66, 666.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0142', 'I0009', 57, 52, 32.03, 1825.71);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0142', 'I0044', 147, 141, 8.34, 1225.98);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0143', 'I0028', 26, 23, 4.05, 105.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0143', 'I0003', 37, 33, 16.0, 592.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0144', 'I0022', 40, 36, 21.1, 844.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0144', 'I0117', 40, 39, 26.78, 1071.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0144', 'I0067', 31, 29, 12.28, 380.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0144', 'I0112', 34, 34, 11.56, 393.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0144', 'I0072', 17, 15, 9.67, 164.39);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0144', 'I0017', 7, 6, 12.79, 89.53);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0145', 'I0084', 101, 97, 29.1, 2939.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0145', 'I0029', 142, 136, 9.47, 1344.74);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0145', 'I0009', 142, 135, 28.95, 4110.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0145', 'I0054', 25, 24, 5.64, 141.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0145', 'I0104', 168, 163, 8.77, 1473.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0145', 'I0089', 159, 155, 5.84, 928.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0146', 'I0032', 18, 16, 25.69, 462.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0146', 'I0037', 26, 24, 36.86, 958.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0146', 'I0082', 12, 10, 5.19, 62.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0146', 'I0007', 17, 17, 30.64, 520.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0146', 'I0072', 5, 4, 8.92, 44.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0147', 'I0044', 146, 146, 8.56, 1249.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0147', 'I0059', 134, 131, 1.49, 199.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0147', 'I0069', 153, 146, 8.29, 1268.37);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0147', 'I0109', 38, 38, 17.26, 655.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0148', 'I0044', 120, 120, 8.26, 991.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0148', 'I0099', 56, 56, 5.77, 323.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0148', 'I0019', 87, 87, 17.72, 1541.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0148', 'I0084', 58, 58, 28.64, 1661.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0148', 'I0074', 21, 21, 30.45, 639.45);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0149', 'I0110', 13, 13, 6.42, 83.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0149', 'I0120', 8, 8, 5.78, 46.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0150', 'I0024', 57, 57, 5.24, 298.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0150', 'I0029', 140, 140, 8.08, 1131.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0150', 'I0059', 109, 109, 1.76, 191.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0150', 'I0074', 193, 193, 28.5, 5500.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0151', 'I0085', 24, 18, 11.72, 281.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0151', 'I0105', 38, 37, 5.02, 190.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0151', 'I0030', 6, 4, 21.75, 130.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0151', 'I0095', 29, 22, 10.8, 313.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0152', 'I0004', 83, 79, 2.85, 236.55);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0152', 'I0049', 52, 49, 3.35, 174.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0152', 'I0099', 149, 134, 6.74, 1004.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0152', 'I0079', 49, 45, 32.64, 1599.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0152', 'I0084', 165, 150, 29.18, 4814.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0153', 'I0096', 105, 95, 9.84, 1033.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0153', 'I0014', 181, 173, 19.55, 3538.55);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0153', 'I0075', 15, 15, 36.99, 554.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0153', 'I0051', 127, 120, 5.29, 671.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0153', 'I0110', 10, 10, 6.69, 66.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0154', 'I0072', 13, 11, 9.59, 124.67);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0154', 'I0067', 16, 14, 10.13, 162.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0154', 'I0057', 36, 34, 22.78, 820.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0154', 'I0082', 37, 35, 5.56, 205.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0155', 'I0090', 27, 27, 36.77, 992.79);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0155', 'I0110', 12, 12, 6.81, 81.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0155', 'I0120', 10, 10, 6.17, 61.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0155', 'I0065', 34, 34, 7.8, 265.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0155', 'I0030', 31, 31, 25.62, 794.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0155', 'I0050', 18, 18, 6.99, 125.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0156', 'I0100', 15, 11, 28.89, 433.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0156', 'I0035', 18, 12, 28.09, 505.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0156', 'I0030', 24, 18, 25.78, 618.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0156', 'I0110', 10, 8, 5.25, 52.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0157', 'I0023', 24, 21, 25.27, 606.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0157', 'I0018', 73, 72, 25.6, 1868.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0157', 'I0093', 47, 47, 5.55, 260.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0157', 'I0043', 25, 22, 32.05, 801.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0157', 'I0118', 15, 13, 11.35, 170.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0157', 'I0053', 31, 30, 35.75, 1108.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0158', 'I0098', 68, 62, 22.54, 1532.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0158', 'I0042', 40, 39, 21.27, 850.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0158', 'I0058', 24, 24, 34.28, 822.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0158', 'I0007', 40, 40, 32.82, 1312.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0158', 'I0113', 38, 36, 24.9, 946.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0159', 'I0027', 32, 32, 23.32, 746.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0159', 'I0117', 34, 31, 25.77, 876.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0159', 'I0052', 14, 14, 33.76, 472.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0160', 'I0069', 184, 184, 7.88, 1449.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0160', 'I0049', 67, 67, 3.34, 223.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0161', 'I0032', 17, 17, 22.68, 385.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0161', 'I0092', 34, 30, 23.73, 806.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0161', 'I0097', 22, 22, 23.36, 513.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0161', 'I0082', 12, 11, 5.64, 67.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0161', 'I0057', 26, 26, 21.27, 553.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0162', 'I0083', 30, 27, 14.88, 446.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0162', 'I0078', 76, 75, 33.25, 2527.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0162', 'I0108', 68, 66, 26.68, 1814.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0163', 'I0110', 30, 22, 6.5, 195.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0163', 'I0070', 10, 8, 28.55, 285.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0163', 'I0035', 34, 34, 26.69, 907.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0163', 'I0090', 19, 17, 34.83, 661.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0163', 'I0100', 31, 25, 30.33, 940.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0164', 'I0037', 31, 28, 35.22, 1091.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0164', 'I0012', 29, 28, 31.13, 902.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0164', 'I0077', 37, 37, 25.32, 936.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0165', 'I0025', 38, 32, 15.62, 593.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0165', 'I0080', 21, 14, 6.5, 136.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0165', 'I0010', 5, 3, 27.42, 137.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0165', 'I0090', 25, 20, 33.8, 845.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0165', 'I0015', 25, 25, 2.23, 55.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0166', 'I0012', 36, 35, 34.42, 1239.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0166', 'I0052', 7, 6, 33.71, 235.97);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0166', 'I0067', 29, 27, 12.18, 353.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0166', 'I0032', 21, 20, 21.92, 460.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0166', 'I0042', 5, 5, 21.75, 108.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0167', 'I0055', 16, 16, 23.08, 369.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0167', 'I0090', 38, 38, 29.38, 1116.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0167', 'I0100', 37, 37, 37.08, 1371.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0168', 'I0057', 37, 33, 20.03, 741.11);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0168', 'I0037', 33, 30, 34.24, 1129.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0168', 'I0033', 57, 56, 15.72, 896.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0168', 'I0117', 27, 25, 23.33, 629.91);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0168', 'I0118', 51, 51, 12.09, 616.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0169', 'I0002', 40, 40, 9.94, 397.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0169', 'I0077', 37, 35, 24.5, 906.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0169', 'I0112', 28, 25, 14.01, 392.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0169', 'I0097', 28, 25, 25.1, 702.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0170', 'I0112', 16, 13, 13.43, 214.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0170', 'I0012', 20, 19, 36.23, 724.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0170', 'I0062', 17, 16, 13.8, 234.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0170', 'I0052', 21, 21, 30.19, 633.99);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0171', 'I0069', 71, 71, 7.18, 509.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0171', 'I0044', 128, 128, 9.1, 1164.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0171', 'I0054', 44, 44, 6.0, 264.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0172', 'I0015', 38, 0, 2.76, 104.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0172', 'I0070', 32, 0, 34.64, 1108.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0172', 'I0120', 12, 0, 5.46, 65.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0172', 'I0020', 33, 0, 13.62, 449.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0172', 'I0105', 26, 0, 5.27, 137.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0173', 'I0016', 31, 0, 10.75, 333.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0173', 'I0091', 184, 0, 2.05, 377.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0173', 'I0101', 163, 0, 32.13, 5237.19);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0173', 'I0076', 200, 0, 9.99, 1998.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0173', 'I0096', 83, 0, 10.82, 898.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0174', 'I0118', 40, 39, 12.99, 519.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0174', 'I0108', 11, 9, 26.48, 291.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0174', 'I0093', 41, 36, 5.69, 233.29);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0174', 'I0033', 14, 14, 13.84, 193.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0175', 'I0044', 47, 47, 9.62, 452.14);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0175', 'I0099', 131, 131, 6.41, 839.71);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0175', 'I0049', 87, 87, 3.68, 320.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0175', 'I0054', 198, 198, 6.26, 1239.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0175', 'I0119', 150, 150, 16.93, 2539.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0176', 'I0045', 26, 26, 8.71, 226.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0176', 'I0055', 37, 37, 19.46, 720.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0176', 'I0020', 25, 25, 17.3, 432.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0176', 'I0035', 12, 12, 27.37, 328.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0177', 'I0090', 33, 33, 33.0, 1089.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0177', 'I0045', 19, 17, 7.02, 133.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0177', 'I0100', 37, 33, 36.9, 1365.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0177', 'I0041', 79, 76, 3.47, 274.13);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0178', 'I0118', 79, 71, 12.77, 1008.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0178', 'I0088', 21, 20, 17.05, 358.05);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0178', 'I0093', 64, 58, 5.86, 375.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0178', 'I0068', 42, 39, 3.8, 159.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0179', 'I0034', 88, 88, 4.68, 411.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0179', 'I0019', 24, 24, 16.28, 390.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0179', 'I0079', 138, 138, 30.84, 4255.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0180', 'I0093', 46, 44, 4.97, 228.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0180', 'I0027', 7, 6, 22.49, 157.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0180', 'I0017', 18, 18, 14.19, 255.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0180', 'I0058', 49, 46, 33.71, 1651.79);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0181', 'I0087', 39, 36, 30.06, 1172.34);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0181', 'I0018', 49, 47, 24.73, 1211.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0182', 'I0030', 12, 12, 26.51, 318.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0182', 'I0100', 28, 28, 29.95, 838.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0182', 'I0105', 19, 19, 5.19, 98.61);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0183', 'I0068', 23, 23, 3.8, 87.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0183', 'I0018', 50, 49, 27.39, 1369.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0183', 'I0073', 79, 71, 14.46, 1142.34);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0183', 'I0023', 28, 26, 23.85, 667.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0183', 'I0078', 75, 68, 35.46, 2659.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0184', 'I0005', 16, 16, 25.67, 410.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0184', 'I0045', 11, 11, 8.53, 93.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0184', 'I0100', 13, 13, 33.11, 430.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0184', 'I0115', 21, 21, 30.8, 646.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0185', 'I0092', 37, 27, 23.14, 856.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0185', 'I0082', 39, 30, 5.84, 227.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0185', 'I0077', 32, 29, 21.67, 693.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0185', 'I0107', 23, 20, 9.99, 229.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0186', 'I0111', 158, 150, 21.15, 3341.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0186', 'I0070', 40, 36, 33.88, 1355.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0186', 'I0026', 176, 164, 2.4, 422.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0186', 'I0100', 40, 36, 32.36, 1294.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0187', 'I0075', 19, 18, 36.11, 686.09);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0187', 'I0091', 104, 99, 1.8, 187.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0187', 'I0076', 113, 104, 10.02, 1132.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0187', 'I0111', 156, 144, 22.67, 3536.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0187', 'I0070', 31, 27, 29.86, 925.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0188', 'I0089', 179, 179, 6.61, 1183.19);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0188', 'I0044', 84, 84, 9.14, 767.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0188', 'I0049', 24, 24, 3.67, 88.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0188', 'I0074', 58, 58, 28.96, 1679.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0188', 'I0059', 132, 132, 1.7, 224.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0189', 'I0071', 141, 141, 7.06, 995.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0189', 'I0006', 119, 119, 3.53, 420.07);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0189', 'I0051', 175, 175, 5.42, 948.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0189', 'I0036', 39, 39, 17.21, 671.19);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0190', 'I0101', 183, 183, 29.95, 5480.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0190', 'I0001', 192, 192, 29.12, 5591.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0190', 'I0096', 129, 129, 11.3, 1457.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0190', 'I0111', 81, 81, 24.82, 2010.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0190', 'I0036', 141, 141, 17.94, 2529.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0191', 'I0013', 29, 24, 29.72, 861.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0191', 'I0053', 12, 12, 31.07, 372.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0191', 'I0083', 79, 71, 16.76, 1324.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0192', 'I0082', 12, 12, 5.07, 60.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0192', 'I0117', 5, 4, 22.62, 113.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0193', 'I0037', 38, 38, 30.54, 1160.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0193', 'I0098', 43, 43, 20.44, 878.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0193', 'I0028', 57, 56, 4.55, 259.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0193', 'I0093', 33, 31, 5.66, 186.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0193', 'I0103', 56, 51, 17.6, 985.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0194', 'I0087', 37, 34, 28.59, 1057.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0194', 'I0102', 5, 4, 31.66, 158.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0194', 'I0077', 27, 27, 22.56, 609.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0195', 'I0071', 160, 151, 7.19, 1150.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0195', 'I0084', 101, 95, 24.55, 2479.55);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0195', 'I0056', 185, 175, 7.3, 1350.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0195', 'I0069', 75, 72, 8.29, 621.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0196', 'I0119', 72, 72, 20.86, 1501.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0196', 'I0014', 74, 74, 20.05, 1483.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0197', 'I0102', 33, 30, 29.1, 960.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0197', 'I0107', 16, 15, 11.25, 180.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0197', 'I0042', 7, 7, 21.52, 150.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0197', 'I0052', 37, 37, 34.05, 1259.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0198', 'I0091', 42, 40, 1.96, 82.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0198', 'I0045', 14, 13, 6.99, 97.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0198', 'I0029', 113, 108, 9.14, 1032.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0199', 'I0051', 134, 134, 5.48, 734.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0199', 'I0066', 81, 81, 18.73, 1517.13);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0200', 'I0104', 63, 0, 10.76, 677.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0200', 'I0044', 165, 0, 9.27, 1529.55);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0200', 'I0029', 182, 0, 8.64, 1572.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0200', 'I0059', 192, 0, 1.5, 288.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0200', 'I0109', 58, 0, 19.49, 1130.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0200', 'I0114', 54, 0, 11.26, 608.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0201', 'I0075', 35, 0, 36.69, 1284.15);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0201', 'I0050', 19, 0, 7.27, 138.13);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0201', 'I0120', 34, 0, 5.2, 176.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0201', 'I0034', 194, 0, 5.27, 1022.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0202', 'I0024', 29, 26, 4.68, 135.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0202', 'I0044', 182, 173, 7.61, 1385.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0203', 'I0003', 75, 67, 14.54, 1090.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0203', 'I0098', 44, 43, 22.18, 975.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0203', 'I0093', 14, 12, 5.72, 80.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0203', 'I0058', 65, 52, 34.74, 2258.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0203', 'I0033', 35, 33, 15.26, 534.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0204', 'I0019', 113, 113, 17.48, 1975.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0204', 'I0054', 157, 147, 5.45, 855.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0204', 'I0089', 173, 156, 5.51, 953.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0204', 'I0114', 79, 74, 13.17, 1040.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0205', 'I0117', 32, 29, 24.26, 776.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0205', 'I0017', 10, 10, 13.76, 137.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0205', 'I0062', 24, 22, 12.51, 300.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0205', 'I0012', 18, 18, 33.53, 603.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0205', 'I0037', 9, 9, 29.9, 269.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0206', 'I0090', 37, 37, 31.04, 1148.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0206', 'I0060', 30, 30, 40.29, 1208.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0207', 'I0045', 24, 24, 8.14, 195.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0207', 'I0030', 10, 10, 26.9, 269.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0207', 'I0035', 19, 19, 28.51, 541.69);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0207', 'I0015', 40, 40, 2.72, 108.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0207', 'I0085', 12, 12, 13.23, 158.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0208', 'I0066', 114, 114, 19.76, 2252.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0208', 'I0046', 58, 58, 12.71, 737.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0208', 'I0011', 25, 25, 7.92, 198.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0208', 'I0106', 138, 138, 20.86, 2878.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0209', 'I0028', 35, 31, 4.85, 169.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0209', 'I0063', 10, 10, 34.28, 342.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0209', 'I0103', 64, 64, 17.44, 1116.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0209', 'I0113', 68, 63, 24.54, 1668.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0210', 'I0087', 38, 33, 27.51, 1045.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0210', 'I0012', 19, 14, 31.95, 607.05);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0210', 'I0072', 14, 13, 8.99, 125.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0210', 'I0117', 31, 23, 26.89, 833.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0210', 'I0007', 21, 19, 32.83, 689.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0211', 'I0024', 179, 179, 4.38, 784.02);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0211', 'I0004', 141, 141, 2.73, 384.93);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0211', 'I0114', 130, 130, 13.08, 1700.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0211', 'I0064', 123, 123, 20.76, 2553.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0212', 'I0010', 31, 31, 27.11, 840.41);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0212', 'I0020', 37, 37, 13.75, 508.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0213', 'I0017', 13, 13, 15.13, 196.69);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0213', 'I0012', 38, 34, 32.99, 1253.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0213', 'I0062', 29, 26, 12.88, 373.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0214', 'I0102', 39, 38, 32.35, 1261.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0214', 'I0007', 20, 19, 34.02, 680.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0215', 'I0026', 27, 27, 2.11, 56.97);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0215', 'I0080', 40, 39, 7.14, 285.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0215', 'I0061', 143, 133, 14.18, 2027.74);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0215', 'I0054', 81, 80, 5.75, 465.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0215', 'I0035', 22, 22, 32.1, 706.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0216', 'I0105', 8, 8, 5.57, 44.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0216', 'I0025', 23, 23, 14.88, 342.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0216', 'I0100', 37, 37, 36.14, 1337.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0216', 'I0010', 11, 11, 33.07, 363.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0216', 'I0075', 37, 37, 43.81, 1620.97);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0217', 'I0058', 13, 12, 34.91, 453.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0217', 'I0003', 45, 40, 14.7, 661.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0218', 'I0070', 19, 19, 32.35, 614.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0218', 'I0060', 31, 27, 40.34, 1250.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0218', 'I0101', 84, 76, 27.08, 2274.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0218', 'I0010', 25, 25, 27.29, 682.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0218', 'I0099', 68, 65, 6.11, 415.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0218', 'I0051', 143, 136, 5.4, 772.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0219', 'I0084', 191, 189, 28.2, 5386.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0219', 'I0030', 30, 29, 26.79, 803.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0220', 'I0109', 23, 23, 19.48, 448.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0220', 'I0019', 147, 147, 16.29, 2394.63);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0220', 'I0084', 21, 21, 30.71, 644.91);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0220', 'I0119', 97, 97, 20.36, 1974.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0221', 'I0049', 47, 45, 3.17, 148.99);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0221', 'I0074', 157, 156, 29.41, 4617.37);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0222', 'I0090', 22, 22, 34.57, 760.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0222', 'I0095', 12, 12, 11.47, 137.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0222', 'I0020', 30, 30, 16.72, 501.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0222', 'I0050', 34, 34, 7.81, 265.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0222', 'I0105', 23, 23, 4.59, 105.57);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0223', 'I0119', 200, 183, 17.77, 3554.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0223', 'I0059', 73, 68, 1.75, 127.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0224', 'I0013', 43, 34, 29.94, 1287.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0224', 'I0033', 61, 60, 13.91, 848.51);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0225', 'I0117', 25, 19, 24.02, 600.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0225', 'I0097', 26, 20, 25.9, 673.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0225', 'I0052', 7, 7, 36.43, 255.01);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0225', 'I0012', 32, 26, 29.54, 945.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0226', 'I0067', 9, 6, 10.63, 95.67);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0226', 'I0087', 24, 20, 27.64, 663.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0226', 'I0092', 9, 6, 20.65, 185.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0226', 'I0052', 16, 16, 34.04, 544.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0227', 'I0072', 16, 15, 9.29, 148.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0227', 'I0027', 38, 37, 18.76, 712.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0227', 'I0087', 22, 19, 33.47, 736.34);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0227', 'I0067', 28, 27, 10.15, 284.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0228', 'I0070', 20, 20, 37.16, 743.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0228', 'I0110', 13, 13, 6.56, 85.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0228', 'I0120', 26, 26, 5.38, 139.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0229', 'I0044', 43, 43, 8.32, 357.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0229', 'I0035', 28, 25, 32.87, 920.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0229', 'I0011', 38, 38, 7.58, 288.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0230', 'I0110', 25, 25, 6.67, 166.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0230', 'I0070', 37, 37, 36.35, 1344.95);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0230', 'I0015', 10, 10, 2.89, 28.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0231', 'I0117', 31, 28, 24.01, 744.31);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0231', 'I0067', 34, 31, 10.98, 373.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0231', 'I0082', 20, 18, 5.43, 108.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0232', 'I0081', 127, 127, 6.4, 812.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0232', 'I0026', 69, 69, 2.3, 158.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0232', 'I0051', 99, 99, 5.39, 533.61);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0233', 'I0071', 37, 37, 7.71, 285.27);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0233', 'I0046', 92, 92, 13.32, 1225.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0233', 'I0031', 35, 35, 9.0, 315.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0234', 'I0097', 32, 27, 25.89, 828.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0234', 'I0027', 18, 16, 21.91, 394.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0234', 'I0032', 27, 21, 25.15, 679.05);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0234', 'I0012', 24, 18, 31.26, 750.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0234', 'I0082', 12, 8, 5.15, 61.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0235', 'I0029', 87, 79, 8.11, 705.57);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0235', 'I0041', 103, 101, 3.17, 326.51);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0235', 'I0006', 116, 113, 3.68, 426.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0235', 'I0069', 189, 180, 7.15, 1351.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0235', 'I0066', 169, 169, 19.04, 3217.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0235', 'I0110', 35, 35, 5.82, 203.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0236', 'I0059', 198, 198, 1.75, 346.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0236', 'I0109', 176, 176, 21.42, 3769.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0236', 'I0099', 150, 150, 6.58, 987.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0236', 'I0084', 22, 22, 31.06, 683.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0236', 'I0069', 60, 60, 8.16, 489.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0237', 'I0078', 34, 31, 33.99, 1155.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0237', 'I0013', 44, 41, 31.31, 1377.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0237', 'I0018', 55, 52, 24.06, 1323.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0238', 'I0073', 46, 44, 16.36, 752.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0238', 'I0118', 49, 45, 11.94, 585.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0238', 'I0058', 22, 20, 38.34, 843.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0238', 'I0063', 32, 28, 33.09, 1058.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0238', 'I0098', 39, 33, 21.57, 841.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0238', 'I0108', 36, 28, 27.84, 1002.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0239', 'I0074', 159, 158, 28.3, 4499.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0239', 'I0119', 151, 145, 19.11, 2885.61);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0239', 'I0094', 54, 48, 2.38, 128.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0239', 'I0104', 120, 109, 9.25, 1110.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0240', 'I0109', 159, 159, 20.59, 3273.81);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0240', 'I0029', 193, 193, 9.11, 1758.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0240', 'I0014', 158, 158, 20.82, 3289.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0240', 'I0019', 187, 187, 15.04, 2812.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0240', 'I0064', 108, 108, 21.49, 2320.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0241', 'I0099', 199, 199, 7.08, 1408.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0241', 'I0039', 26, 26, 21.07, 547.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0241', 'I0079', 191, 191, 31.54, 6024.14);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0241', 'I0114', 172, 172, 12.46, 2143.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0242', 'I0092', 10, 10, 23.38, 233.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0242', 'I0018', 28, 27, 24.25, 679.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0242', 'I0008', 29, 26, 12.16, 352.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0242', 'I0077', 18, 16, 23.17, 417.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0243', 'I0045', 11, 11, 9.14, 100.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0243', 'I0030', 33, 33, 28.38, 936.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0243', 'I0060', 13, 13, 42.18, 548.34);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0243', 'I0055', 34, 34, 25.41, 863.94);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0243', 'I0015', 36, 36, 3.13, 112.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0243', 'I0025', 17, 17, 16.55, 281.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0244', 'I0017', 33, 30, 13.42, 442.86);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0244', 'I0077', 11, 9, 26.37, 290.07);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0244', 'I0038', 14, 12, 22.09, 309.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0244', 'I0043', 20, 19, 29.81, 596.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0245', 'I0010', 32, 30, 31.07, 994.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0245', 'I0115', 16, 13, 32.66, 522.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0245', 'I0015', 12, 9, 2.45, 29.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0245', 'I0045', 25, 22, 8.73, 218.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0246', 'I0100', 34, 26, 30.09, 1023.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0246', 'I0005', 12, 8, 27.57, 330.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0246', 'I0010', 11, 11, 33.76, 371.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0246', 'I0045', 17, 12, 8.99, 152.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0247', 'I0103', 33, 30, 16.02, 528.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0247', 'I0037', 17, 17, 33.16, 563.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0247', 'I0118', 40, 36, 12.33, 493.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0247', 'I0063', 43, 38, 35.6, 1530.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0248', 'I0038', 37, 33, 20.08, 742.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0248', 'I0043', 75, 75, 31.19, 2339.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0248', 'I0053', 66, 59, 38.91, 2568.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0249', 'I0029', 59, 53, 8.61, 507.99);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0249', 'I0109', 40, 36, 17.14, 685.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0250', 'I0093', 11, 9, 5.07, 55.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0250', 'I0088', 77, 73, 18.66, 1436.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0251', 'I0072', 14, 12, 9.08, 127.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0251', 'I0047', 31, 31, 6.43, 199.33);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0251', 'I0027', 29, 27, 23.14, 671.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0252', 'I0074', 97, 91, 31.2, 3026.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0252', 'I0046', 101, 94, 12.89, 1301.89);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0252', 'I0070', 26, 23, 36.55, 950.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0252', 'I0044', 137, 125, 9.23, 1264.51);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0253', 'I0027', 29, 27, 23.65, 685.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0253', 'I0078', 42, 40, 31.88, 1338.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0253', 'I0117', 25, 24, 25.37, 634.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0253', 'I0063', 15, 15, 29.93, 448.95);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0253', 'I0037', 21, 20, 36.46, 765.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0254', 'I0070', 9, 9, 36.37, 327.33);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0254', 'I0100', 22, 22, 38.19, 840.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0254', 'I0050', 39, 39, 6.79, 264.81);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0254', 'I0020', 15, 15, 14.88, 223.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0255', 'I0060', 14, 14, 42.47, 594.58);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0255', 'I0105', 10, 10, 4.64, 46.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0256', 'I0014', 42, 42, 18.58, 780.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0256', 'I0104', 174, 174, 9.2, 1600.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0256', 'I0054', 89, 89, 5.9, 525.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0256', 'I0114', 60, 60, 12.48, 748.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0256', 'I0034', 191, 191, 5.11, 976.01);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0257', 'I0003', 59, 49, 15.04, 887.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0257', 'I0013', 52, 50, 31.52, 1639.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0257', 'I0083', 40, 36, 15.64, 625.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0258', 'I0009', 108, 106, 29.35, 3169.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0258', 'I0114', 128, 126, 13.7, 1753.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0259', 'I0090', 17, 17, 33.62, 571.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0259', 'I0025', 16, 16, 15.49, 247.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0259', 'I0005', 34, 34, 25.91, 880.94);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0260', 'I0110', 27, 27, 6.92, 186.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0260', 'I0025', 29, 29, 17.29, 501.41);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0260', 'I0095', 24, 24, 13.6, 326.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0260', 'I0100', 21, 21, 37.63, 790.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0261', 'I0092', 5, 4, 22.27, 111.35);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0261', 'I0063', 54, 54, 35.24, 1902.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0261', 'I0118', 58, 52, 13.71, 795.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0261', 'I0073', 17, 17, 15.4, 261.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0262', 'I0054', 156, 146, 5.15, 803.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0262', 'I0034', 94, 84, 4.65, 437.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0262', 'I0099', 157, 151, 6.34, 995.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0262', 'I0079', 185, 185, 30.18, 5583.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0263', 'I0010', 22, 17, 29.57, 650.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0263', 'I0085', 6, 6, 12.51, 75.06);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0263', 'I0035', 30, 30, 29.88, 896.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0263', 'I0015', 32, 25, 2.6, 83.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0264', 'I0078', 24, 21, 35.67, 856.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0264', 'I0083', 68, 68, 15.48, 1052.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0264', 'I0118', 72, 64, 13.73, 988.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0264', 'I0028', 41, 39, 4.83, 198.03);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0265', 'I0023', 38, 37, 26.95, 1024.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0265', 'I0043', 52, 51, 27.31, 1420.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0265', 'I0018', 27, 22, 27.04, 730.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0266', 'I0011', 122, 122, 8.34, 1017.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0266', 'I0041', 178, 178, 3.88, 690.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0266', 'I0021', 157, 157, 34.3, 5385.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0266', 'I0036', 174, 174, 19.92, 3466.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0267', 'I0024', 71, 71, 5.53, 392.63);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0267', 'I0044', 122, 122, 10.01, 1221.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0267', 'I0119', 66, 66, 20.06, 1323.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0267', 'I0029', 200, 200, 9.51, 1902.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0268', 'I0047', 22, 22, 6.43, 141.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0268', 'I0077', 7, 7, 23.51, 164.57);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0268', 'I0012', 10, 10, 34.59, 345.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0269', 'I0051', 37, 37, 6.11, 226.07);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0269', 'I0116', 180, 180, 12.14, 2185.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0270', 'I0093', 39, 39, 5.56, 216.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0270', 'I0083', 74, 74, 15.33, 1134.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0270', 'I0008', 47, 42, 11.92, 560.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0270', 'I0048', 80, 78, 23.24, 1859.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0271', 'I0050', 9, 9, 6.46, 58.14);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0271', 'I0064', 163, 158, 19.48, 3175.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0271', 'I0004', 103, 94, 2.48, 255.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0271', 'I0099', 109, 99, 5.69, 620.21);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0271', 'I0069', 96, 88, 8.68, 833.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0272', 'I0120', 13, 13, 6.27, 81.51);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0272', 'I0055', 40, 40, 20.16, 806.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0272', 'I0105', 20, 20, 5.46, 109.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0272', 'I0040', 32, 32, 15.78, 504.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0273', 'I0010', 25, 25, 35.77, 894.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0273', 'I0040', 7, 7, 13.74, 96.18);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0273', 'I0055', 34, 34, 24.16, 821.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0274', 'I0013', 49, 49, 31.59, 1547.91);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0274', 'I0033', 29, 26, 14.88, 431.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0274', 'I0053', 23, 22, 35.89, 825.47);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0274', 'I0032', 17, 15, 23.23, 394.91);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0275', 'I0107', 33, 32, 11.38, 375.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0275', 'I0082', 6, 6, 5.33, 31.98);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0275', 'I0078', 50, 46, 32.88, 1644.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0275', 'I0047', 23, 20, 6.83, 157.09);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0275', 'I0073', 60, 57, 15.11, 906.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0275', 'I0042', 26, 24, 23.53, 611.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0276', 'I0079', 145, 145, 31.8, 4611.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0276', 'I0014', 121, 121, 20.76, 2511.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0277', 'I0120', 31, 31, 6.23, 193.13);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0277', 'I0065', 29, 29, 7.22, 209.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0277', 'I0015', 33, 33, 2.7, 89.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0277', 'I0025', 33, 33, 15.12, 498.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0278', 'I0025', 23, 23, 16.32, 375.36);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0278', 'I0090', 17, 17, 33.24, 565.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0278', 'I0010', 37, 37, 30.41, 1125.17);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0278', 'I0100', 17, 17, 37.86, 643.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0278', 'I0055', 28, 28, 21.89, 612.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0278', 'I0045', 31, 31, 7.47, 231.57);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0279', 'I0017', 24, 22, 13.5, 324.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0279', 'I0042', 34, 30, 25.94, 881.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0279', 'I0057', 15, 15, 21.47, 322.05);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0279', 'I0032', 38, 38, 23.13, 878.94);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0280', 'I0080', 22, 22, 7.7, 169.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0280', 'I0005', 12, 12, 31.24, 374.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0280', 'I0065', 21, 21, 8.21, 172.41);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0280', 'I0010', 25, 25, 33.96, 849.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0280', 'I0105', 9, 9, 4.81, 43.29);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0280', 'I0060', 39, 39, 37.56, 1464.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0281', 'I0004', 184, 184, 2.77, 509.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0281', 'I0029', 114, 114, 10.12, 1153.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0281', 'I0109', 105, 105, 19.85, 2084.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0281', 'I0034', 30, 30, 5.64, 169.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0281', 'I0074', 24, 24, 29.56, 709.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0281', 'I0084', 51, 51, 31.33, 1597.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0282', 'I0047', 10, 10, 6.85, 68.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0282', 'I0007', 20, 19, 34.04, 680.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0282', 'I0017', 32, 31, 14.26, 456.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0282', 'I0107', 39, 38, 11.31, 441.09);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0283', 'I0031', 62, 62, 11.12, 689.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0283', 'I0041', 40, 40, 3.75, 150.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0283', 'I0016', 86, 86, 11.41, 981.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0283', 'I0106', 23, 23, 25.12, 577.76);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0283', 'I0091', 51, 51, 2.24, 114.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0284', 'I0047', 22, 19, 6.31, 138.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0284', 'I0067', 28, 28, 12.51, 350.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0284', 'I0072', 15, 14, 9.77, 146.55);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0284', 'I0042', 20, 20, 25.4, 508.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0285', 'I0098', 12, 0, 21.1, 253.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0285', 'I0048', 10, 0, 21.97, 219.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0285', 'I0033', 43, 0, 13.88, 596.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0285', 'I0108', 76, 0, 30.17, 2292.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0286', 'I0050', 34, 34, 7.97, 270.98);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0286', 'I0090', 36, 36, 36.55, 1315.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0286', 'I0030', 28, 28, 27.23, 762.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0286', 'I0100', 29, 29, 31.82, 922.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0287', 'I0070', 30, 0, 35.79, 1073.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0287', 'I0075', 30, 0, 43.88, 1316.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0287', 'I0015', 30, 0, 2.58, 77.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0287', 'I0050', 39, 0, 7.79, 303.81);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0287', 'I0030', 12, 0, 26.96, 323.52);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0288', 'I0110', 17, 17, 6.34, 107.78);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0288', 'I0051', 193, 189, 5.5, 1061.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0288', 'I0085', 6, 6, 11.39, 68.34);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0288', 'I0070', 19, 17, 31.9, 606.1);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0288', 'I0041', 50, 46, 3.51, 175.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0288', 'I0026', 85, 85, 2.21, 187.85);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0289', 'I0016', 63, 63, 10.64, 670.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0289', 'I0081', 139, 139, 6.93, 963.27);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0289', 'I0056', 142, 142, 7.99, 1134.58);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0289', 'I0001', 193, 193, 33.37, 6440.41);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0290', 'I0079', 105, 105, 33.83, 3552.15);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0290', 'I0014', 40, 40, 19.43, 777.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0290', 'I0009', 37, 37, 32.41, 1199.17);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0290', 'I0034', 171, 171, 5.38, 919.98);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0290', 'I0054', 200, 200, 5.62, 1124.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0291', 'I0077', 7, 6, 27.87, 195.09);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0291', 'I0112', 23, 22, 14.44, 332.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0291', 'I0037', 23, 20, 32.01, 736.23);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0291', 'I0092', 13, 13, 25.98, 337.74);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0291', 'I0017', 17, 15, 15.2, 258.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0292', 'I0027', 16, 14, 22.13, 354.08);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0292', 'I0047', 13, 11, 6.33, 82.29);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0292', 'I0112', 34, 31, 12.13, 412.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0293', 'I0072', 28, 28, 9.05, 253.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0293', 'I0047', 12, 12, 5.9, 70.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0293', 'I0057', 36, 36, 23.81, 857.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0294', 'I0058', 79, 76, 32.74, 2586.46);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0294', 'I0108', 25, 25, 27.17, 679.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0294', 'I0038', 64, 62, 21.3, 1363.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0294', 'I0118', 68, 61, 14.09, 958.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0294', 'I0078', 35, 31, 31.54, 1103.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0294', 'I0023', 70, 63, 27.29, 1910.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0295', 'I0116', 55, 55, 12.16, 668.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0295', 'I0066', 27, 27, 21.29, 574.83);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0295', 'I0061', 174, 174, 14.56, 2533.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0295', 'I0076', 60, 60, 10.19, 611.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0296', 'I0073', 57, 57, 14.18, 808.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0296', 'I0118', 22, 22, 13.4, 294.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0296', 'I0092', 15, 14, 23.24, 348.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0296', 'I0013', 65, 58, 29.17, 1896.05);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0297', 'I0120', 10, 10, 5.78, 57.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0297', 'I0045', 39, 39, 7.93, 309.27);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0297', 'I0075', 29, 29, 38.51, 1116.79);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0297', 'I0070', 9, 9, 38.97, 350.73);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0297', 'I0025', 31, 31, 16.72, 518.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0297', 'I0060', 22, 22, 37.45, 823.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0298', 'I0051', 81, 72, 5.89, 477.09);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0298', 'I0036', 189, 185, 18.76, 3545.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0298', 'I0119', 171, 154, 17.36, 2968.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0298', 'I0114', 163, 154, 13.93, 2270.59);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0299', 'I0102', 26, 25, 34.94, 908.44);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0299', 'I0027', 36, 34, 23.4, 842.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0299', 'I0032', 7, 6, 23.18, 162.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0299', 'I0052', 27, 26, 38.02, 1026.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0300', 'I0105', 11, 0, 5.42, 59.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0300', 'I0070', 22, 0, 37.61, 827.42);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0300', 'I0115', 31, 0, 32.18, 997.58);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0300', 'I0045', 7, 0, 9.38, 65.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0300', 'I0030', 19, 0, 29.19, 554.61);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0300', 'I0100', 18, 0, 35.65, 641.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0301', 'I0049', 166, 158, 3.76, 624.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0301', 'I0074', 31, 29, 32.19, 997.89);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0301', 'I0024', 72, 69, 5.4, 388.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0301', 'I0099', 89, 86, 6.56, 583.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0302', 'I0100', 23, 0, 35.14, 808.22);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0302', 'I0065', 19, 0, 7.98, 151.62);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0302', 'I0055', 35, 0, 25.08, 877.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0302', 'I0050', 27, 0, 6.44, 173.88);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0303', 'I0059', 197, 191, 1.83, 360.51);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0303', 'I0079', 107, 101, 32.56, 3483.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0303', 'I0069', 144, 133, 8.49, 1222.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0303', 'I0094', 102, 91, 2.27, 231.54);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0304', 'I0045', 12, 12, 8.14, 97.68);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0304', 'I0015', 10, 10, 2.77, 27.7);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0304', 'I0075', 10, 10, 40.56, 405.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0304', 'I0110', 29, 29, 7.16, 207.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0305', 'I0076', 45, 45, 10.42, 468.9);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0305', 'I0001', 85, 85, 30.48, 2590.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0305', 'I0061', 117, 117, 13.78, 1612.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0305', 'I0081', 99, 99, 7.34, 726.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0306', 'I0013', 31, 27, 32.67, 1012.77);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0306', 'I0078', 78, 72, 31.54, 2460.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0306', 'I0033', 58, 55, 14.61, 847.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0306', 'I0023', 18, 16, 25.04, 450.72);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0307', 'I0062', 27, 26, 13.08, 353.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0307', 'I0012', 21, 19, 31.8, 667.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0307', 'I0092', 10, 9, 24.15, 241.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0307', 'I0072', 22, 21, 9.0, 198.0);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0307', 'I0102', 38, 37, 28.1, 1067.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0307', 'I0077', 19, 18, 24.36, 462.84);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0308', 'I0034', 199, 199, 5.19, 1032.81);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0308', 'I0039', 63, 63, 19.03, 1198.89);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0308', 'I0094', 121, 121, 2.25, 272.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0308', 'I0104', 103, 103, 10.91, 1123.73);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0309', 'I0084', 64, 64, 31.08, 1989.12);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0309', 'I0004', 58, 58, 2.61, 151.38);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0309', 'I0029', 80, 80, 10.04, 803.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0309', 'I0009', 185, 185, 35.72, 6608.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0309', 'I0119', 199, 199, 18.53, 3687.47);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0310', 'I0035', 38, 0, 30.89, 1173.82);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0310', 'I0120', 8, 0, 6.91, 55.28);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0310', 'I0044', 181, 0, 8.2, 1484.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0310', 'I0046', 190, 0, 12.45, 2365.5);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0310', 'I0100', 19, 0, 38.49, 731.31);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0311', 'I0098', 44, 0, 22.91, 1008.04);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0311', 'I0017', 37, 0, 15.47, 572.39);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0311', 'I0118', 40, 0, 12.59, 503.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0311', 'I0067', 7, 0, 12.87, 90.09);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0311', 'I0048', 53, 0, 24.16, 1280.48);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0312', 'I0042', 32, 0, 24.76, 792.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0312', 'I0088', 55, 0, 19.05, 1047.75);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0312', 'I0078', 40, 0, 29.98, 1199.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0313', 'I0007', 10, 10, 32.93, 329.3);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0313', 'I0053', 80, 73, 39.73, 3178.4);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0313', 'I0117', 7, 7, 26.28, 183.96);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0313', 'I0103', 16, 14, 18.76, 300.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0313', 'I0047', 29, 28, 5.94, 172.26);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0314', 'I0049', 126, 126, 3.41, 429.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0314', 'I0014', 36, 36, 19.8, 712.8);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0314', 'I0044', 128, 128, 9.94, 1272.32);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0314', 'I0064', 169, 169, 19.47, 3290.43);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0315', 'I0051', 186, 186, 5.53, 1028.58);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0315', 'I0066', 188, 188, 21.28, 4000.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0315', 'I0021', 177, 177, 35.45, 6274.65);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0315', 'I0011', 47, 47, 8.23, 386.81);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0316', 'I0036', 157, 157, 18.25, 2865.25);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0316', 'I0111', 170, 170, 25.76, 4379.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0317', 'I0053', 55, 0, 34.04, 1872.2);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0317', 'I0018', 59, 0, 26.96, 1590.64);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0317', 'I0043', 33, 0, 33.32, 1099.56);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0317', 'I0073', 51, 0, 15.29, 779.79);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0317', 'I0028', 51, 0, 4.45, 226.95);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0318', 'I0032', 17, 16, 23.98, 407.66);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0318', 'I0112', 39, 37, 14.28, 556.92);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0318', 'I0107', 22, 20, 11.28, 248.16);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0318', 'I0007', 9, 8, 34.36, 309.24);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0318', 'I0037', 15, 14, 39.24, 588.6);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0319', 'I0024', 47, 47, 4.53, 212.91);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0319', 'I0074', 139, 139, 30.05, 4176.95);
INSERT INTO Purchase_Order_Items (PurchaseOrderID, ItemID, QuantityOrdered, QuantityReceived, UnitCost, LineTotal)
VALUES ('PO0319', 'I0019', 86, 86, 16.5, 1419.0);

COMMIT;
