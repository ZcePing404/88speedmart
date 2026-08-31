SET SERVEROUTPUT ON
SET ECHO OFF

-- =================================================================
-- TRIGGER 1: Feedback can only be submitted after the related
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

--- TRIGGER 2

CREATE OR REPLACE TRIGGER TRG_UPDATE_ORDER_TOTALS
AFTER INSERT OR UPDATE OR DELETE ON Ordered_Items
FOR EACH ROW
BEGIN

    IF INSERTING THEN

        UPDATE Orders
        SET
            SubtotalAmount =
                NVL(SubtotalAmount, 0)
                + (:NEW.Quantity * :NEW.UnitPrice),

            MyKasihSubsidyTotal =
                NVL(MyKasihSubsidyTotal, 0)
                + NVL(:NEW.MyKasihSubsidyAmount, 0),

            GrandTotal =
                NVL(GrandTotal, 0)
                + NVL(:NEW.LineTotal, 0)

        WHERE OrderID = :NEW.OrderID;


    ELSIF UPDATING THEN

        IF :OLD.OrderID = :NEW.OrderID THEN

            UPDATE Orders
            SET
                SubtotalAmount =
                    NVL(SubtotalAmount, 0)
                    - (:OLD.Quantity * :OLD.UnitPrice)
                    + (:NEW.Quantity * :NEW.UnitPrice),

                MyKasihSubsidyTotal =
                    NVL(MyKasihSubsidyTotal, 0)
                    - NVL(:OLD.MyKasihSubsidyAmount, 0)
                    + NVL(:NEW.MyKasihSubsidyAmount, 0),

                GrandTotal =
                    NVL(GrandTotal, 0)
                    - NVL(:OLD.LineTotal, 0)
                    + NVL(:NEW.LineTotal, 0)

            WHERE OrderID = :NEW.OrderID;

        ELSE

            UPDATE Orders
            SET
                SubtotalAmount =
                    NVL(SubtotalAmount, 0)
                    - (:OLD.Quantity * :OLD.UnitPrice),

                MyKasihSubsidyTotal =
                    NVL(MyKasihSubsidyTotal, 0)
                    - NVL(:OLD.MyKasihSubsidyAmount, 0),

                GrandTotal =
                    NVL(GrandTotal, 0)
                    - NVL(:OLD.LineTotal, 0)

            WHERE OrderID = :OLD.OrderID;


            UPDATE Orders
            SET
                SubtotalAmount =
                    NVL(SubtotalAmount, 0)
                    + (:NEW.Quantity * :NEW.UnitPrice),

                MyKasihSubsidyTotal =
                    NVL(MyKasihSubsidyTotal, 0)
                    + NVL(:NEW.MyKasihSubsidyAmount, 0),

                GrandTotal =
                    NVL(GrandTotal, 0)
                    + NVL(:NEW.LineTotal, 0)

            WHERE OrderID = :NEW.OrderID;

        END IF;

    ELSIF DELETING THEN

        UPDATE Orders
        SET
            SubtotalAmount =
                NVL(SubtotalAmount, 0)
                - (:OLD.Quantity * :OLD.UnitPrice),

            MyKasihSubsidyTotal =
                NVL(MyKasihSubsidyTotal, 0)
                - NVL(:OLD.MyKasihSubsidyAmount, 0),

            GrandTotal =
                NVL(GrandTotal, 0)
                - NVL(:OLD.LineTotal, 0)

        WHERE OrderID = :OLD.OrderID;

    END IF;

END;
/

SHOW ERRORS TRIGGER TRG_UPDATE_ORDER_TOTALS;

SHOW ERRORS TRIGGER TRG_VALIDATE_FEEDBACK
