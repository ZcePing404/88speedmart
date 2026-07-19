-- Generated SQL for Suppliers and Delivery_Companies
-- Snapshot Date: 30 June 2026

INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP001', 'Dairy Fresh Sdn Bhd', '+604068657779', 'dairyfreshsdnbhd@my', 'No. 25, Jalan Dairy 16', 'Sungai Petani', 'Kedah', '07840', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP002', 'Sinar Padi Enterprise', '+604279011716', 'sinarpadienterprise@com.my', 'No. 84, Jalan Sinar 14', 'Bayan Lepas', 'Penang', '11288', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP003', 'Green Harvest Trading', '+604614154896', 'greenharvesttrading@com.my', 'No. 87, Jalan Green 6', 'Georgetown', 'Penang', '12620', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP004', 'Frozen Foods Malaysia', '+609564454832', 'frozenfoodsmalaysia@my', 'No. 21, Jalan Frozen 17', 'Cameron Highlands', 'Pahang', '27126', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP005', 'Clean & Clear Resources', '+609782339085', 'cleanclearresources@com.my', 'No. 27, Jalan Clean 13', 'Machang', 'Kelantan', '15772', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP006', 'Global Grocery Supply', '+607852805664', 'globalgrocerysupply@com', 'No. 17, Jalan Global 2', 'Batu Pahat', 'Johor', '84210', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP007', 'Nusa Kitchen Supplies', '+606239415869', 'nusakitchensupplies@my', 'No. 8, Jalan Nusa 12', 'Ayer Keroh', 'Melaka', '77133', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP008', 'Dry Goods Trading Co', '+604050575417', 'drygoodstradingco@my', 'No. 10, Jalan Dry 20', 'Bayan Lepas', 'Penang', '11163', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP009', 'Arctic Chill Logistics', '+604410469297', 'arcticchilllogistics@my', 'No. 51, Jalan Arctic 15', 'Kangar', 'Perlis', '01906', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP010', 'Farm to Table Sdn Bhd', '+608844524402', 'farmtotablesdnbhd@com.my', 'No. 46, Jalan Farm 14', 'Kota Kinabalu', 'Sabah', '90386', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP011', 'Home Essentials Enterprise', '+604193745097', 'homeessentialsenterprise@my', 'No. 11, Jalan Home 8', 'Kangar', 'Perlis', '02860', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP012', 'Legacy Foods Sdn Bhd', '+607125034508', 'legacyfoodssdnbhd@com', 'No. 42, Jalan Legacy 4', 'Johor Bahru', 'Johor', '84932', 'INACTIVE');

INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC001', 'SwiftSend Logistics', '+604505274371', 'swiftsendlogistics@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC002', 'NusaExpress', '+604815169178', 'nusaexpress@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC003', 'FastTrack Delivery', '+606605545585', 'fasttrackdelivery@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC004', 'UrbanParcel', '+609893312165', 'urbanparcel@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC005', 'EcoShip Sdn Bhd', '+606737026432', 'ecoshipsdnbhd@com', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC006', 'MegaCourier', '+604885721295', 'megacourier@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC007', 'BudgetFreight', '+606965424003', 'budgetfreight@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC008', 'SlowButSure Logistics', '+605826923522', 'slowbutsurelogistics@com', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC009', 'RiskyRoutes Delivery', '+609285323295', 'riskyroutesdelivery@com.my', 'INACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC010', 'Heritage Transport', '+607783072035', 'heritagetransport@com', 'INACTIVE');

COMMIT;
