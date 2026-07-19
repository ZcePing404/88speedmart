-- Generated SQL for Suppliers and Delivery_Companies
-- Snapshot Date: 30 June 2026

INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP001', 'Dairy Fresh Sdn Bhd', '+604068657779', 'dairyfreshsdnbhd@com.my', 'No. 62, Jalan Dairy 7', 'Sungai Petani', 'Kedah', '09014', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP002', 'Sinar Padi Enterprise', '+609327901171', 'sinarpadienterprise@com.my', 'No. 52, Jalan Sinar 4', 'Kuala Terengganu', 'Terengganu', '23368', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP003', 'Green Harvest Trading', '+604906141548', 'greenharvesttrading@com.my', 'No. 80, Jalan Green 14', 'Kangar', 'Perlis', '01408', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP004', 'Frozen Foods Malaysia', '+604565644548', 'frozenfoodsmalaysia@com.my', 'No. 30, Jalan Frozen 5', 'Arau', 'Perlis', '02830', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP005', 'Clean & Clear Resources', '+609886778233', 'cleanclearresources@com.my', 'No. 73, Jalan Clean 2', 'Pasir Mas', 'Kelantan', '18728', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP006', 'Global Grocery Supply', '+609363478528', 'globalgrocerysupply@com.my', 'No. 83, Jalan Global 2', 'Chukai', 'Terengganu', '22855', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP007', 'Nusa Kitchen Supplies', '+609492043239', 'nusakitchensupplies@com.my', 'No. 35, Jalan Nusa 3', 'Machang', 'Kelantan', '16303', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP008', 'Dry Goods Trading Co', '+609058812050', 'drygoodstradingco@com.my', 'No. 41, Jalan Dry 15', 'Tanah Merah', 'Kelantan', '16318', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP009', 'Arctic Chill Logistics', '+606751922141', 'arcticchilllogistics@com.my', 'No. 5, Jalan Arctic 10', 'Melaka City', 'Melaka', '76710', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP010', 'Farm to Table Sdn Bhd', '+604767786144', 'farmtotablesdnbhd@com.my', 'No. 42, Jalan Farm 6', 'Arau', 'Perlis', '02504', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP011', 'Home Essentials Enterprise', '+606020569231', 'homeessentialsenterprise@com.my', 'No. 77, Jalan Home 7', 'Alor Gajah', 'Melaka', '76851', 'ACTIVE');
INSERT INTO Suppliers (SupplierID, SupplierName, PhoneNo, Email, Address, City, State, PostCode, Status)
VALUES ('SUP012', 'Legacy Foods Sdn Bhd', '+607097513401', 'legacyfoodssdnbhd@com.my', 'No. 17, Jalan Legacy 12', 'Kluang', 'Johor', '79433', 'INACTIVE');

INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC001', 'SwiftSend Logistics', '+609085122505', 'swiftsendlogistics@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC002', 'NusaExpress', '+607371082918', 'nusaexpress@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC003', 'FastTrack Delivery', '+609169178059', 'fasttrackdelivery@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC004', 'UrbanParcel', '+603554558516', 'urbanparcel@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC005', 'EcoShip Sdn Bhd', '+605312165335', 'ecoshipsdnbhd@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC006', 'MegaCourier', '+605702643299', 'megacourier@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC007', 'BudgetFreight', '+609721295333', 'budgetfreight@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC008', 'SlowButSure Logistics', '+608854240032', 'slowbutsurelogistics@com.my', 'ACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC009', 'RiskyRoutes Delivery', '+605826923522', 'riskyroutesdelivery@com.my', 'INACTIVE');
INSERT INTO Delivery_Companies (DeliveryCompanyID, CompanyName, PhoneNo, Email, Status)
VALUES ('DC010', 'Heritage Transport', '+607596285323', 'heritagetransport@com.my', 'INACTIVE');

COMMIT;
