SET DEFINE OFF
SET SQLBLANKLINES ON
SET SERVEROUTPUT ON
SET ECHO OFF
SET FEEDBACK ON
SET VERIFY OFF

WHENEVER SQLERROR CONTINUE NONE
WHENEVER OSERROR CONTINUE NONE

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Creating 88 Speedmart database');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ddl_script.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Customer data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ZcePing/customer_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Member Tier data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ZcePing/member_tier_inserts.sql


BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Branch data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@WanJin/branch_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Product Category data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@WanJin/product_category_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Supplier data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ShengJie/supplier_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Voucher data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ZhenHao/voucher_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Delivery Company data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ShengJie/delivery_company_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Member Profile data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ZcePing/member_profile_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Mykasih Beneficiaries data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ZcePing/mykasih_beneficiaries_inserts.sql


BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Staff data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@WanJin/staff_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Item data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@WanJin/item_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Stock data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@WanJin/stock_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Purchase Order data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ShengJie/purchase_order_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Order data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ZhenHao/order_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Order Item data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ZhenHao/order_item_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Customer data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@ZcePing/point_transaction_inserts.sql

COMMIT;

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('88 Speedmart database created successfully');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/