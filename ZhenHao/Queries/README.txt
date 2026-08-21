ORDER / ORDERED_ITEMS / VOUCHERS / RETURN_REQUESTS / FEEDBACKS
SQL ASSIGNMENT FILE GUIDE
============================================================

These scripts were designed against the supplied ddl_script.sql.
Run ddl_script.sql first so that all base tables exist.

RECOMMENDED RUN ORDER
---------------------
1. @ddl_script.sql
2. @01_create_sequence_indexes.sql
3. @02_create_views.sql
4. @05_stored_procedures.sql
5. @06_triggers.sql
6. @07_reports.sql

Or, after ddl_script.sql, run:
   @run_all.sql

The two management queries are interactive and are run separately:
   @03_query1_voucher_effectiveness.sql
   @04_query2_aftersales_quality.sql

FILES AND MARKING REQUIREMENTS
------------------------------
01_create_sequence_indexes.sql
  - 1 sequence: SEQ_RETURN_ID
  - 2 indexes:
      IDX_ORDERS_VOUCHER_DATE
      IDX_RETURN_ORDER_ITEM_STATUS

02_create_views.sql
  - View 1: VW_VOUCHER_ORDER_DETAILS
  - View 2: VW_AFTERSALES_ORDER_KPI

03_query1_voucher_effectiveness.sql
  - Query 1: Voucher Campaign Effectiveness
  - Multiple tables through VW_VOUCHER_ORDER_DETAILS
  - Aggregates: COUNT, COUNT DISTINCT, SUM, AVG
  - Strategic/Tactical management information
  - SQL*Plus and TO_CHAR output formatting

04_query2_aftersales_quality.sql
  - Query 2: Branch After-Sales Quality
  - Multiple tables through VW_AFTERSALES_ORDER_KPI
  - Aggregates and conditional aggregation
  - Tactical management information
  - SQL*Plus and TO_CHAR output formatting

05_stored_procedures.sql
  - PR_CREATE_RETURN_REQUEST
  - PR_PROCESS_RETURN_REQUEST
  - Uses sequence, validation, INSERT and UPDATE
  - Exception efforts include:
      RAISE_APPLICATION_ERROR
      custom exception e_excess_return_qty
      predefined NO_DATA_FOUND

06_triggers.sql
  - TRG_VALIDATE_RETURN_QTY
      Prevents cumulative active return quantity from exceeding
      quantity purchased. Uses a compound trigger to avoid mutating-table
      errors.
  - TRG_VALIDATE_FEEDBACK
      ITEM_QUALITY feedback requires COMPLETED order.
      DELIVERY_SERVICE feedback requires DELIVERED delivery.

07_reports.sql
  - PR_RPT_VOUCHER_PERFORMANCE
      Nested cursor: voucher -> branch detail
  - PR_RPT_RETURN_ANALYSIS
      Nested cursor: return reason -> return-request detail
      Optional branch parameter for on-demand reporting

08_demo_calls.sql
  - Commented examples showing how to execute procedures/reports.

IMPORTANT DESIGN NOTE
---------------------
The Feedbacks table has OrderID and DeliveryID but no ItemID. Therefore,
ITEM_QUALITY feedback can safely be analysed by order/branch, but it should
not be claimed to identify a specific item within a multi-item order.

TRANSACTION NOTE
----------------
The data-manipulation procedures intentionally do not COMMIT. This lets the
caller decide whether to COMMIT or ROLLBACK the transaction after checking
results.
