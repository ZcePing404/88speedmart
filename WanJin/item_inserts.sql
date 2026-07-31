SET DEFINE OFF;
SET SQLBLANKLINES ON;
SET ECHO OFF;
SET SERVEROUTPUT ON;
WHENEVER SQLERROR CONTINUE;

REM INSERTING into ITEMS
SET DEFINE OFF;
SET SQLBLANKLINES ON;
SET ECHO OFF;
SET SERVEROUTPUT ON;
WHENEVER SQLERROR CONTINUE;

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0046', 'Coklat 100g', 1.2, 'PCS', 'Coklat 100g - Snacks and Confectionery', 'Y', 'N', 'PC005');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0047', 'Biskut 200g', 3.9, 'BOX', 'Biskut 200g - Snacks and Confectionery', 'Y', 'N', 'PC005');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0048', 'Gula-gula 150g', 2.1, 'BAG', 'Gula-gula 150g - Snacks and Confectionery', 'Y', 'N', 'PC005');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0049', 'Pudding 100g', 2.3, 'BOX', 'Pudding 100g - Snacks and Confectionery', 'Y', 'N', 'PC005');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0050', 'Kacang Putih 200g', 3.7, 'PCS', 'Kacang Putih 200g - Snacks and Confectionery', 'Y', 'N', 'PC005');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0051', 'Keropok 100g', 2.1, 'BAG', 'Keropok 100g - Snacks and Confectionery', 'N', 'N', 'PC005');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0052', 'Mochi 120g', 2.8, 'PCS', 'Mochi 120g - Snacks and Confectionery', 'Y', 'N', 'PC005');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0053', 'Susu Segar 1L', 7.9, 'BAG', 'Susu Segar 1L - Dairy Products', 'Y', 'N', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0054', 'Susu Rendah Lemak 1L', 6.9, 'CAN', 'Susu Rendah Lemak 1L - Dairy Products', 'Y', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0055', 'Keju 250g', 2.1, 'PCS', 'Keju 250g - Dairy Products', 'Y', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0056', 'Mentega 250g', 2.2, 'BOX', 'Mentega 250g - Dairy Products', 'Y', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0057', 'Yogurt 180g', 2.1, 'BOX', 'Yogurt 180g - Dairy Products', 'Y', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0058', 'Krim 200ml', 2, 'BOTTLE', 'Krim 200ml - Dairy Products', 'Y', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0059', 'Susu Cair 200ml', 2.1, 'CAN', 'Susu Cair 200ml - Dairy Products', 'Y', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0060', 'Tepung Susu 1kg', 6.3, 'BOX', 'Tepung Susu 1kg - Dairy Products', 'Y', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0061', 'Keju Mozzarella 200g', 2.1, 'BAG', 'Keju Mozzarella 200g - Dairy Products', 'N', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0062', 'Susu Kambing 1L', 5.9, 'BOX', 'Susu Kambing 1L - Dairy Products', 'Y', 'Y', 'PC006');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0063', 'Ayam Beku 1kg', 8.7, 'BAG', 'Ayam Beku 1kg - Frozen Food', 'Y', 'N', 'PC007');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0064', 'Daging Beku 500g', 3.5, 'PACK', 'Daging Beku 500g - Frozen Food', 'Y', 'N', 'PC007');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0065', 'Ikan Beku 500g', 5.6, 'PCS', 'Ikan Beku 500g - Frozen Food', 'Y', 'N', 'PC007');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0066', 'Sayuran Beku 300g', 3, 'BAG', 'Sayuran Beku 300g - Frozen Food', 'Y', 'N', 'PC007');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0067', 'Pizza Beku 400g', 4.3, 'PACK', 'Pizza Beku 400g - Frozen Food', 'N', 'N', 'PC007');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0068', 'Sosej Beku 500g', 5.2, 'PACK', 'Sosej Beku 500g - Frozen Food', 'Y', 'N', 'PC007');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0069', 'Nuget 500g', 4.4, 'PACK', 'Nuget 500g - Frozen Food', 'Y', 'N', 'PC007');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0070', 'Kentang Goreng 1kg', 9.2, 'PCS', 'Kentang Goreng 1kg - Frozen Food', 'Y', 'N', 'PC007');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0071', 'Mee Segera 80g', 1.5, 'BAG', 'Mee Segera 80g - Instant Food', 'Y', 'Y', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0072', 'Mee Segera Cup 65g', 1.6, 'BOX', 'Mee Segera Cup 65g - Instant Food', 'Y', 'N', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0073', 'Bihun Segera 60g', 1.8, 'BOX', 'Bihun Segera 60g - Instant Food', 'Y', 'Y', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0074', 'Nasi Segera 200g', 1.5, 'PCS', 'Nasi Segera 200g - Instant Food', 'Y', 'Y', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0075', 'Bubur Segera 50g', 1.6, 'PACK', 'Bubur Segera 50g - Instant Food', 'Y', 'N', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0076', 'Pasta Segera 150g', 1.5, 'BOX', 'Pasta Segera 150g - Instant Food', 'Y', 'N', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0077', 'Sos Pasta 200g', 1.7, 'PCS', 'Sos Pasta 200g - Instant Food', 'Y', 'Y', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0078', 'Cup Soup 100g', 1.6, 'BOX', 'Cup Soup 100g - Instant Food', 'Y', 'Y', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0079', 'Oat Segera 1kg', 4.5, 'BAG', 'Oat Segera 1kg - Instant Food', 'Y', 'N', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0080', 'Cereal 500g', 2.7, 'PCS', 'Cereal 500g - Instant Food', 'Y', 'N', 'PC008');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0081', 'Syampu 500ml', 6.1, 'BOTTLE', 'Syampu 500ml - Personal Care', 'Y', 'N', 'PC009');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0082', 'Sabun Mandi 100g', 3.1, 'BOX', 'Sabun Mandi 100g - Personal Care', 'Y', 'N', 'PC009');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0001', 'Beras Super 5kg', 13.6, 'PCS', 'Beras Super 5kg - Rice and Grains', 'Y', 'N', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0002', 'Beras Wangi 10kg', 16.3, 'BAG', 'Beras Wangi 10kg - Rice and Grains', 'Y', 'N', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0003', 'Tepung Gandum 1kg', 2.8, 'PACK', 'Tepung Gandum 1kg - Rice and Grains', 'Y', 'N', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0004', 'Tepung Beras 500g', 2.2, 'BOX', 'Tepung Beras 500g - Rice and Grains', 'Y', 'N', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0005', 'Beras Pulut 1kg', 4.2, 'PACK', 'Beras Pulut 1kg - Rice and Grains', 'Y', 'N', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0006', 'Oatmeal 1kg', 4.6, 'PCS', 'Oatmeal 1kg - Rice and Grains', 'Y', 'N', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0007', 'Quinoa 500g', 2.1, 'BAG', 'Quinoa 500g - Rice and Grains', 'Y', 'Y', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0008', 'Beras Basmathi 5kg', 13, 'PCS', 'Beras Basmathi 5kg - Rice and Grains', 'Y', 'Y', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0009', 'Tepung Jagung 500g', 2.1, 'BAG', 'Tepung Jagung 500g - Rice and Grains', 'Y', 'Y', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0010', 'Bijirin Sarapan 500g', 2.4, 'PACK', 'Bijirin Sarapan 500g - Rice and Grains', 'Y', 'Y', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0011', 'Beras Perang 1kg', 3.3, 'PACK', 'Beras Perang 1kg - Rice and Grains', 'Y', 'N', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0012', 'Tepung Ubi 500g', 2.1, 'PCS', 'Tepung Ubi 500g - Rice and Grains', 'Y', 'N', 'PC001');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0013', 'Minyak Masak 1kg', 4.3, 'PCS', 'Minyak Masak 1kg - Cooking Essentials', 'Y', 'Y', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0014', 'Minyak Zaitun 500ml', 2.3, 'PCS', 'Minyak Zaitun 500ml - Cooking Essentials', 'Y', 'N', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0015', 'Kicap Manis 600ml', 2.2, 'BOX', 'Kicap Manis 600ml - Cooking Essentials', 'Y', 'Y', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0016', 'Kicap Masin 600ml', 2.9, 'BOX', 'Kicap Masin 600ml - Cooking Essentials', 'Y', 'Y', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0017', 'Sos Cili 400ml', 2.3, 'BOX', 'Sos Cili 400ml - Cooking Essentials', 'Y', 'N', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0018', 'Sos Tomato 400ml', 2.2, 'PCS', 'Sos Tomato 400ml - Cooking Essentials', 'Y', 'N', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0019', 'Cuka 500ml', 2.5, 'PCS', 'Cuka 500ml - Cooking Essentials', 'Y', 'N', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0020', 'Madu 250g', 2.3, 'BAG', 'Madu 250g - Cooking Essentials', 'Y', 'N', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0021', 'Minyak Bijian 200ml', 2, 'PCS', 'Minyak Bijian 200ml - Cooking Essentials', 'Y', 'Y', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0022', 'Sos Tiram 300ml', 2.1, 'PCS', 'Sos Tiram 300ml - Cooking Essentials', 'Y', 'N', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0023', 'Tepung Jagung 200g', 2.1, 'BAG', 'Tepung Jagung 200g - Cooking Essentials', 'Y', 'N', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0024', 'Serbuk Perasa 100g', 2.1, 'PCS', 'Serbuk Perasa 100g - Cooking Essentials', 'Y', 'N', 'PC002');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0025', 'Sardin 425g', 4.5, 'BAG', 'Sardin 425g - Canned and Packaged Food', 'Y', 'N', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0026', 'Tuna Chunk 185g', 2.8, 'PACK', 'Tuna Chunk 185g - Canned and Packaged Food', 'Y', 'Y', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0027', 'Kacang Hancur 425g', 5.6, 'PCS', 'Kacang Hancur 425g - Canned and Packaged Food', 'Y', 'Y', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0028', 'Jagung Manis 425g', 6.3, 'BAG', 'Jagung Manis 425g - Canned and Packaged Food', 'Y', 'N', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0029', 'Sup Ayam 400g', 4, 'BAG', 'Sup Ayam 400g - Canned and Packaged Food', 'Y', 'N', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0030', 'Baked Beans 415g', 4.8, 'BAG', 'Baked Beans 415g - Canned and Packaged Food', 'Y', 'Y', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0031', 'Ayam Masak 400g', 5.2, 'BOX', 'Ayam Masak 400g - Canned and Packaged Food', 'Y', 'N', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0032', 'Daging Lembu 400g', 4.8, 'PACK', 'Daging Lembu 400g - Canned and Packaged Food', 'Y', 'Y', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0033', 'Cendawan Sup 300g', 2.6, 'PACK', 'Cendawan Sup 300g - Canned and Packaged Food', 'Y', 'N', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0034', 'Nangka Muda 565g', 5.1, 'BAG', 'Nangka Muda 565g - Canned and Packaged Food', 'Y', 'Y', 'PC003');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0035', 'Minuman Isotonic 500ml', 1.5, 'BOX', 'Minuman Isotonic 500ml - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0036', 'Air Mineral 1.5L', 1.7, 'BOTTLE', 'Air Mineral 1.5L - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0037', 'Jus Oren 1L', 1.5, 'PCS', 'Jus Oren 1L - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0038', 'Kola 330ml', 1.7, 'BOTTLE', 'Kola 330ml - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0039', 'Sprite 330ml', 1.7, 'BOX', 'Sprite 330ml - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0040', 'Teh Tarik 250ml', 1.7, 'PCS', 'Teh Tarik 250ml - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0041', 'Kopi 3in1 10s', 1.5, 'BAG', 'Kopi 3in1 10s - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0042', 'Milo 1kg', 1.7, 'BAG', 'Milo 1kg - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0043', 'Susu Soya 1L', 1.7, 'CAN', 'Susu Soya 1L - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0044', 'Minuman Tenaga 250ml', 1.5, 'PCS', 'Minuman Tenaga 250ml - Beverages', 'Y', 'N', 'PC004');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0045', 'Kerepek 150g', 4, 'PCS', 'Kerepek 150g - Snacks and Confectionery', 'Y', 'N', 'PC005');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0083', 'Ubat Gigi 150g', 3.1, 'BOX', 'Ubat Gigi 150g - Personal Care', 'Y', 'N', 'PC009');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0084', 'Losyen 250ml', 3.1, 'PCS', 'Losyen 250ml - Personal Care', 'Y', 'N', 'PC009');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0085', 'Deodorant 50ml', 3.1, 'PCS', 'Deodorant 50ml - Personal Care', 'Y', 'N', 'PC009');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0086', 'Pembersih Muka 100ml', 3, 'BOX', 'Pembersih Muka 100ml - Personal Care', 'Y', 'N', 'PC009');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0087', 'Krim Pelindung 50g', 3.2, 'PACK', 'Krim Pelindung 50g - Personal Care', 'Y', 'N', 'PC009');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0088', 'Balm 30g', 3.1, 'PCS', 'Balm 30g - Personal Care', 'Y', 'N', 'PC009');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0089', 'Detergen 2kg', 6.5, 'BAG', 'Detergen 2kg - Household Cleaning', 'Y', 'Y', 'PC010');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0090', 'Pembersih Lantai 1L', 4.3, 'BOTTLE', 'Pembersih Lantai 1L - Household Cleaning', 'Y', 'Y', 'PC010');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0091', 'Pewangi Pakaian 1L', 3.6, 'BAG', 'Pewangi Pakaian 1L - Household Cleaning', 'Y', 'N', 'PC010');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0092', 'Peluntur 1L', 5.7, 'BOX', 'Peluntur 1L - Household Cleaning', 'Y', 'Y', 'PC010');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0093', 'Sabun Pinggan 500ml', 2.1, 'PCS', 'Sabun Pinggan 500ml - Household Cleaning', 'Y', 'N', 'PC010');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0094', 'Pembersih Kaca 500ml', 2, 'CAN', 'Pembersih Kaca 500ml - Household Cleaning', 'Y', 'Y', 'PC010');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0095', 'Penyapu 1pc', 5.9, 'TIN', 'Penyapu 1pc - Household Cleaning', 'Y', 'Y', 'PC010');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0096', 'Mop 1pc', 3.6, 'TIN', 'Mop 1pc - Household Cleaning', 'Y', 'N', 'PC010');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0097', 'Susu Formula 900g', 12.4, 'PCS', 'Susu Formula 900g - Baby Products', 'Y', 'N', 'PC011');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0098', 'Pampers S 24pcs', 32.5, 'TIN', 'Pampers S 24pcs - Baby Products', 'Y', 'Y', 'PC011');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0099', 'Tisu Basah Baby 80pcs', 32.2, 'TIN', 'Tisu Basah Baby 80pcs - Baby Products', 'N', 'Y', 'PC011');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0100', 'Makanan Bayi 120g', 5.1, 'BOX', 'Makanan Bayi 120g - Baby Products', 'Y', 'Y', 'PC011');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0101', 'Bedak Bayi 150g', 5.1, 'BAG', 'Bedak Bayi 150g - Baby Products', 'Y', 'Y', 'PC011');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0102', 'Minyak Bayi 100ml', 5.2, 'BOX', 'Minyak Bayi 100ml - Baby Products', 'N', 'N', 'PC011');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0103', 'Sabun Bayi 250ml', 5.2, 'BOTTLE', 'Sabun Bayi 250ml - Baby Products', 'Y', 'N', 'PC011');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0104', 'Botol Susu 250ml', 5.5, 'BOX', 'Botol Susu 250ml - Baby Products', 'Y', 'Y', 'PC011');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0105', 'Kertas A4 500sheets', 8.4, 'BOTTLE', 'Kertas A4 500sheets - Stationery and Daily Needs', 'Y', 'N', 'PC012');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0106', 'Pen 10pcs', 8.3, 'BAG', 'Pen 10pcs - Stationery and Daily Needs', 'Y', 'N', 'PC012');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0107', 'Pensil 12pcs', 8.1, 'PCS', 'Pensil 12pcs - Stationery and Daily Needs', 'Y', 'N', 'PC012');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0108', 'Pemadam 5pcs', 8.7, 'TIN', 'Pemadam 5pcs - Stationery and Daily Needs', 'Y', 'N', 'PC012');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0109', 'Bateri AA 4pcs', 8.3, 'PCS', 'Bateri AA 4pcs - Stationery and Daily Needs', 'Y', 'N', 'PC012');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0110', 'Bateri AAA 4pcs', 8.3, 'CAN', 'Bateri AAA 4pcs - Stationery and Daily Needs', 'Y', 'N', 'PC012');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0111', 'Bir 330ml', 10.1, 'PCS', 'Bir 330ml - Alcoholic Beverages', 'N', 'N', 'PC013');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0112', 'Wain Merah 750ml', 12.4, 'CAN', 'Wain Merah 750ml - Alcoholic Beverages', 'N', 'N', 'PC013');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0113', 'Wain Putih 750ml', 14.1, 'BOX', 'Wain Putih 750ml - Alcoholic Beverages', 'N', 'N', 'PC013');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0114', 'Whisky 700ml', 20, 'PCS', 'Whisky 700ml - Alcoholic Beverages', 'N', 'N', 'PC013');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0115', 'Kaviar 50g', 54.3, 'BOX', 'Kaviar 50g - Premium Items', 'Y', 'N', 'PC014');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0116', 'Foie Gras 100g', 50.6, 'BOX', 'Foie Gras 100g - Premium Items', 'Y', 'N', 'PC014');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0117', 'Beras Organik 5kg', 50.5, 'BOX', 'Beras Organik 5kg - Organic Foods', 'Y', 'N', 'PC015');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0118', 'Minyak Zaitun Organik 500ml', 16, 'BAG', 'Minyak Zaitun Organik 500ml - Organic Foods', 'N', 'N', 'PC015');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0119', 'Keju Parmesan 200g', 20.7, 'BAG', 'Keju Parmesan 200g - Imported Goods', 'Y', 'N', 'PC016');

INSERT INTO Items (ItemID, ItemName, UnitPrice, UnitMeasure, Description, IsHalal, IsMyKasihEligible, CategoryID) VALUES ('I0120', 'Kopi Arabika 250g', 20.6, 'PACK', 'Kopi Arabika 250g - Imported Goods', 'Y', 'N', 'PC016');

COMMIT;
