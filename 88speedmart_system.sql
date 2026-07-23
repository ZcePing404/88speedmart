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
    DBMS_OUTPUT.PUT_LINE('Inserting Member 1 data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@insert_script_1.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Member 2 data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/
@@member2_master_inserts.sql
@@member2_stock_inserts.sql
@@member2_validation.sql

-- @@member2_master_inserts.sql

/*
BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Member 3 data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@member3_master_inserts.sql

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('Inserting Member 4 data');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/

@@member4_master_inserts.sql
*/

COMMIT;

BEGIN
    DBMS_OUTPUT.PUT_LINE('==========================================');
    DBMS_OUTPUT.PUT_LINE('88 Speedmart database created successfully');
    DBMS_OUTPUT.PUT_LINE('==========================================');
END;
/