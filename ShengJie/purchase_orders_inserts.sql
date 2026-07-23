-- ==========================================================
-- Purchase_Orders
-- Snapshot: 2026-06-30   Seed: 3183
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
