SET DEFINE OFF;
SET SQLBLANKLINES ON;
SET ECHO OFF;
SET SERVEROUTPUT ON;
WHENEVER SQLERROR CONTINUE;

INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B001', 'Ampang 88 Speedmart', '165 Jalan Sultan Azlan Shah', 'Ampang', 'Selangor', '68000', TO_DATE('2023-07-06','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B002', 'Cheras 88 Speedmart', '532 Jalan Gaya', 'Cheras', 'Kuala Lumpur', '56000', TO_DATE('2022-01-04','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B003', 'Petaling Jaya 88 Speedmart', '831 Jalan Sultan Azlan Shah', 'Petaling Jaya', 'Selangor', '47300', TO_DATE('2024-05-17','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B004', 'Shah Alam 88 Speedmart', '803 Jalan Penang', 'Shah Alam', 'Selangor', '40000', TO_DATE('2018-08-04','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B005', 'Klang 88 Speedmart', '544 Jalan Penang', 'Klang', 'Selangor', '41000', TO_DATE('2025-04-22','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B006', 'Johor Bahru 88 Speedmart', '796 Jalan PJU', 'Johor Bahru', 'Johor', '80000', TO_DATE('2024-10-14','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B007', 'Ipoh 88 Speedmart', '669 Persiaran Shah Alam', 'Ipoh', 'Perak', '30000', TO_DATE('2021-02-21','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B008', 'George Town 88 Speedmart', '580 Persiaran Shah Alam', 'George Town', 'Penang', '10000', TO_DATE('2023-02-20','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B009', 'Seremban 88 Speedmart', '43 Jalan Hang Tuah', 'Seremban', 'Negeri Sembilan', '70000', TO_DATE('2026-03-11','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B010', 'Melaka 88 Speedmart', '364 Jalan Gaya', 'Melaka', 'Melaka', '75000', TO_DATE('2018-07-03','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B011', 'Kota Kinabalu 88 Speedmart', '212 Persiaran Shah Alam', 'Kota Kinabalu', 'Sabah', '88000', TO_DATE('2020-02-11','YYYY-MM-DD'), 'ACTIVE');
INSERT INTO Branches (BranchID, BranchName, Address, City, State, PostCode, OpeningDate, Status) VALUES ('B012', 'Kuching 88 Speedmart', '194 Jalan Sultan Azlan Shah', 'Kuching', 'Sarawak', '93000', TO_DATE('2025-03-23','YYYY-MM-DD'), 'INACTIVE');
