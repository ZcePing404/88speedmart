SET SERVEROUTPUT ON
SET ECHO OFF

PROMPT ============================================================
PROMPT 06 - BUSINESS RULE TRIGGERS
PROMPT ============================================================

-- ================================================================= 
-- TRIGGER 1: Prevent cumulative active returns from exceeding the 
-- quantity originally purchased for an order item.
--
-- A COMPOUND TRIGGER is used because querying Return_Requests from a
-- normal row trigger on Return_Requests would cause ORA-04091
-- (mutating table).
-- =================================================================
CREATE OR REPLACE TRIGGER TRG_VALIDATE_RETURN_QTY
FOR INSERT OR UPDATE ON Return_Requests
COMPOUND TRIGGER

    TYPE t_key_set IS TABLE OF PLS_INTEGER INDEX BY VARCHAR2(30);
    g_keys t_key_set;

    PROCEDURE add_key (
        p_order_id Return_Requests.OrderID%TYPE,
        p_item_id  Return_Requests.ItemID%TYPE
    ) IS
        v_key VARCHAR2(30);
    BEGIN
        IF p_order_id IS NOT NULL AND p_item_id IS NOT NULL THEN
            v_key := p_order_id || '|' || p_item_id;
            g_keys(v_key) := 1;
        END IF;
    END add_key;

AFTER EACH ROW IS
BEGIN
    add_key(:NEW.OrderID, :NEW.ItemID);

    IF UPDATING THEN
        add_key(:OLD.OrderID, :OLD.ItemID);
    END IF;
END AFTER EACH ROW;

AFTER STATEMENT IS
    v_key          VARCHAR2(30);
    v_separator    PLS_INTEGER;
    v_order_id     Return_Requests.OrderID%TYPE;
    v_item_id      Return_Requests.ItemID%TYPE;
    v_ordered_qty  Ordered_Items.Quantity%TYPE;
    v_returned_qty NUMBER;
BEGIN
    v_key := g_keys.FIRST;

    WHILE v_key IS NOT NULL LOOP
        v_separator := INSTR(v_key, '|');
        v_order_id  := SUBSTR(v_key, 1, v_separator - 1);
        v_item_id   := SUBSTR(v_key, v_separator + 1);

        SELECT Quantity
          INTO v_ordered_qty
          FROM Ordered_Items
         WHERE OrderID = v_order_id
           AND ItemID = v_item_id;

        SELECT NVL(SUM(QuantityReturned), 0)
          INTO v_returned_qty
          FROM Return_Requests
         WHERE OrderID = v_order_id
           AND ItemID = v_item_id
           AND Status NOT IN ('REJECTED', 'CANCELLED');

        IF v_returned_qty > v_ordered_qty THEN
            RAISE_APPLICATION_ERROR(
                -20021,
                'Total active return quantity (' || v_returned_qty ||
                ') exceeds purchased quantity (' || v_ordered_qty ||
                ') for Order ' || v_order_id ||
                ', Item ' || v_item_id || '.'
            );
        END IF;

        v_key := g_keys.NEXT(v_key);
    END LOOP;
END AFTER STATEMENT;

END TRG_VALIDATE_RETURN_QTY;
/

-- =================================================================
-- TRIGGER 2: Feedback can only be submitted after the related
-- transaction has actually been completed.
--   ITEM_QUALITY      -> related order must be COMPLETED.
--   DELIVERY_SERVICE -> related delivery must be DELIVERED.
-- =================================================================
CREATE OR REPLACE TRIGGER TRG_VALIDATE_FEEDBACK
BEFORE INSERT OR UPDATE OF FeedbackType, OrderID, DeliveryID
ON Feedbacks
FOR EACH ROW
DECLARE
    v_order_status    Orders.OrderStatus%TYPE;
    v_delivery_status Deliveries.Status%TYPE;
BEGIN
    IF :NEW.FeedbackType = 'ITEM_QUALITY' THEN
        IF :NEW.OrderID IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20031,
                'ITEM_QUALITY feedback requires an OrderID.'
            );
        END IF;

        BEGIN
            SELECT OrderStatus
              INTO v_order_status
              FROM Orders
             WHERE OrderID = :NEW.OrderID;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(
                    -20032,
                    'The referenced order does not exist.'
                );
        END;

        IF v_order_status <> 'COMPLETED' THEN
            RAISE_APPLICATION_ERROR(
                -20033,
                'Item-quality feedback is allowed only after the ' ||
                'order is COMPLETED.'
            );
        END IF;

    ELSIF :NEW.FeedbackType = 'DELIVERY_SERVICE' THEN
        IF :NEW.DeliveryID IS NULL THEN
            RAISE_APPLICATION_ERROR(
                -20034,
                'DELIVERY_SERVICE feedback requires a DeliveryID.'
            );
        END IF;

        BEGIN
            SELECT Status
              INTO v_delivery_status
              FROM Deliveries
             WHERE DeliveryID = :NEW.DeliveryID;
        EXCEPTION
            WHEN NO_DATA_FOUND THEN
                RAISE_APPLICATION_ERROR(
                    -20035,
                    'The referenced delivery does not exist.'
                );
        END;

        IF v_delivery_status <> 'DELIVERED' THEN
            RAISE_APPLICATION_ERROR(
                -20036,
                'Delivery-service feedback is allowed only after the ' ||
                'delivery status is DELIVERED.'
            );
        END IF;
    END IF;
END;
/

--- TRIGGER 3 

CREATE OR REPLACE TRIGGER TRG_UPDATE_ORDER_TOTALS
AFTER INSERT ON Ordered_Items
FOR EACH ROW
BEGIN
    UPDATE Orders
    SET
        SubtotalAmount =
            SubtotalAmount
            + (:NEW.Quantity * :NEW.UnitPrice),

        MyKasihSubsidyTotal =
            MyKasihSubsidyTotal
            + NVL(:NEW.MyKasihSubsidyAmount, 0),

        GrandTotal =
            GrandTotal
            + :NEW.LineTotal

    WHERE OrderID = :NEW.OrderID;
END;
/

SHOW ERRORS TRIGGER TRG_UPDATE_ORDER_TOTALS;

SHOW ERRORS TRIGGER TRG_VALIDATE_RETURN_QTY
SHOW ERRORS TRIGGER TRG_VALIDATE_FEEDBACK
