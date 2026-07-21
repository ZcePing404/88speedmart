-- ==========================================
-- Oracle SQL Session Directives
-- ==========================================
SET DEFINE OFF;
SET SQLBLANKLINES ON;
SET ECHO OFF;
SET SERVEROUTPUT ON;
WHENEVER SQLERROR CONTINUE;

-- Generated SQL for Vouchers Table

INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V001', 'Weekend Grocery Special', 'DISCOUNT', 0, 30.0, 150.0, TO_DATE('2024-05-13', 'YYYY-MM-DD'), TO_DATE('2024-11-09', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V002', 'Free Shipping Min Spend RM50', 'FREE_DELIVERY', 100, 4.0, 80.0, TO_DATE('2024-02-22', 'YYYY-MM-DD'), TO_DATE('2024-04-22', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V003', 'Holiday Free Express Shipping', 'FREE_DELIVERY', 200, 4.0, 15.0, TO_DATE('2024-11-08', 'YYYY-MM-DD'), TO_DATE('2024-12-08', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V004', 'Point Redemption RM15', 'DISCOUNT', 0, 50.0, 150.0, TO_DATE('2024-10-10', 'YYYY-MM-DD'), TO_DATE('2025-10-10', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V005', '11.11 Mega Sale 2024', 'DISCOUNT', 200, 5.0, 20.0, TO_DATE('2024-06-02', 'YYYY-MM-DD'), TO_DATE('2024-08-01', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V006', 'Express Delivery Privilege', 'FREE_DELIVERY', 500, 4.0, 15.0, TO_DATE('2024-03-02', 'YYYY-MM-DD'), TO_DATE('2024-08-29', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V007', 'Raya Celebration Deal', 'DISCOUNT', 1000, 40.0, 120.0, TO_DATE('2024-12-15', 'YYYY-MM-DD'), TO_DATE('2025-02-13', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V008', 'Payday Sale RM12', 'DISCOUNT', 500, 15.0, 75.0, TO_DATE('2025-07-21', 'YYYY-MM-DD'), TO_DATE('2026-01-17', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V009', 'Point Redemption RM30', 'DISCOUNT', 1000, 12.0, 36.0, TO_DATE('2025-08-12', 'YYYY-MM-DD'), TO_DATE('2026-02-08', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V010', 'Weekend Free Shipping', 'FREE_DELIVERY', 0, 10.0, 80.0, TO_DATE('2025-11-18', 'YYYY-MM-DD'), TO_DATE('2026-11-18', 'YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V011', 'Mega Savings RM20', 'DISCOUNT', 1000, 15.0, 60.0, TO_DATE('2025-04-17', 'YYYY-MM-DD'), TO_DATE('2025-05-17', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V012', 'Flash Sale RM15', 'DISCOUNT', 1000, 18.0, 90.0, TO_DATE('2025-07-04', 'YYYY-MM-DD'), TO_DATE('2026-07-04', 'YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V013', 'Free Delivery - New User', 'FREE_DELIVERY', 500, 10.0, 80.0, TO_DATE('2025-01-16', 'YYYY-MM-DD'), TO_DATE('2025-03-17', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V014', 'Year End Blowout 2024', 'DISCOUNT', 0, 18.0, 54.0, TO_DATE('2025-09-01', 'YYYY-MM-DD'), TO_DATE('2025-10-31', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V015', 'Fresh Produce Saver', 'DISCOUNT', 0, 18.0, 54.0, TO_DATE('2025-12-07', 'YYYY-MM-DD'), TO_DATE('2026-03-07', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V016', 'Member Loyalty RM40', 'DISCOUNT', 0, 20.0, 60.0, TO_DATE('2025-11-15', 'YYYY-MM-DD'), TO_DATE('2026-01-14', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V017', 'Loyalty Free Delivery Pass', 'FREE_DELIVERY', 1000, 4.0, 30.0, TO_DATE('2025-09-28', 'YYYY-MM-DD'), TO_DATE('2026-09-28', 'YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V018', 'Points Reward Free Shipping', 'FREE_DELIVERY', 0, 15.0, 30.0, TO_DATE('2026-03-02', 'YYYY-MM-DD'), TO_DATE('2026-05-01', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V019', 'VIP Gold Member RM50', 'DISCOUNT', 0, 15.0, 45.0, TO_DATE('2026-06-15', 'YYYY-MM-DD'), TO_DATE('2027-06-15', 'YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V020', 'New Year Clearance 2024', 'DISCOUNT', 100, 12.0, 48.0, TO_DATE('2026-02-28', 'YYYY-MM-DD'), TO_DATE('2026-08-27', 'YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V021', 'Super Shopper RM25', 'DISCOUNT', 0, 20.0, 100.0, TO_DATE('2026-03-07', 'YYYY-MM-DD'), TO_DATE('2026-04-06', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V022', 'Mid-Year Festival RM18', 'DISCOUNT', 0, 40.0, 160.0, TO_DATE('2026-03-19', 'YYYY-MM-DD'), TO_DATE('2026-05-18', 'YYYY-MM-DD'), 'EXPIRED');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V023', 'Bulk Order Free Delivery', 'FREE_DELIVERY', 200, 4.0, 80.0, TO_DATE('2026-06-28', 'YYYY-MM-DD'), TO_DATE('2027-06-28', 'YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Vouchers (VoucherID, VoucherName, VoucherType, PointsRequired, DiscountAmount, MinSpendAmount, StartDate, EndDate, Status)
VALUES ('V024', 'Welcome New Member RM5', 'DISCOUNT', 200, 10.0, 40.0, TO_DATE('2026-05-07', 'YYYY-MM-DD'), TO_DATE('2026-06-06', 'YYYY-MM-DD'), 'EXPIRED');

COMMIT;
