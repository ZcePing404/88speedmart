--An invalid test of trigger 1
SET SERVEROUTPUT ON;

DECLARE
    v_order_id Ordered_Items.OrderID%TYPE;
    v_item_id  Ordered_Items.ItemID%TYPE;
    v_qty      Ordered_Items.Quantity%TYPE;
BEGIN
    SELECT OrderID, ItemID, Quantity
    INTO v_order_id, v_item_id, v_qty
    FROM Ordered_Items
    WHERE ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('Testing TRG_VALIDATE_RETURN_QTY');
    DBMS_OUTPUT.PUT_LINE('Order ID       : ' || v_order_id);
    DBMS_OUTPUT.PUT_LINE('Item ID        : ' || v_item_id);
    DBMS_OUTPUT.PUT_LINE('Purchased Qty  : ' || v_qty);
    DBMS_OUTPUT.PUT_LINE('Attempt Return : ' || (v_qty + 1));
    DBMS_OUTPUT.PUT_LINE('');

    INSERT INTO Return_Requests (
        ReturnID,
        RequestDate,
        ReturnReason,
        QuantityReturned,
        ResolutionType,
        RefundAmount,
        ProcessedDate,
        Remarks,
        Status,
        OrderID,
        ItemID,
        StaffID
    )
    VALUES (
        'TRGQTY01',
        SYSDATE,
        'BROKEN',
        v_qty + 1,
        NULL,
        0,
        NULL,
        'Trigger test - excessive quantity',
        'PENDING',
        v_order_id,
        v_item_id,
        NULL
    );

    DBMS_OUTPUT.PUT_LINE(
        'TEST FAILED: Trigger allowed excessive return quantity.'
    );

EXCEPTION
    WHEN OTHERS THEN
        IF SQLCODE = -20021 THEN
            DBMS_OUTPUT.PUT_LINE('TEST PASSED');
            DBMS_OUTPUT.PUT_LINE(
                'Trigger correctly rejected the return.'
            );
            DBMS_OUTPUT.PUT_LINE('Message: ' || SQLERRM);
        ELSE
            DBMS_OUTPUT.PUT_LINE(
                'Unexpected error: ' || SQLERRM
            );
        END IF;
END;
/


--------An invalid test of trigger 2

SET SERVEROUTPUT ON;

DECLARE
    v_delivery_id Deliveries.DeliveryID%TYPE;
BEGIN
    SAVEPOINT before_delivery_trigger_test;

    -- Pick one existing completed delivery
    SELECT DeliveryID
    INTO v_delivery_id
    FROM Deliveries
    WHERE Status = 'DELIVERED'
      AND ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE('Testing TRG_VALIDATE_FEEDBACK');
    DBMS_OUTPUT.PUT_LINE('Selected Delivery ID : ' || v_delivery_id);

    -- Temporarily simulate a delivery that is still in progress
    UPDATE Deliveries
    SET Status = 'PICKED_UP'
    WHERE DeliveryID = v_delivery_id;

    DBMS_OUTPUT.PUT_LINE('Temporary Status     : PICKED_UP');
    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        'Attempting to submit DELIVERY_SERVICE feedback...'
    );

    BEGIN
        INSERT INTO Feedbacks (
            FeedbackID,
            FeedbackType,
            Subject,
            Message,
            RatingScore,
            OrderID,
            DeliveryID
        )
        VALUES (
            'TRGFB002',
            'DELIVERY_SERVICE',
            'Trigger Test',
            'Testing feedback while delivery is still in progress.',
            3,
            NULL,
            v_delivery_id
        );

        DBMS_OUTPUT.PUT_LINE(
            'TEST FAILED: Trigger allowed feedback before delivery completion.'
        );

    EXCEPTION
        WHEN OTHERS THEN
            IF SQLCODE = -20036 THEN
                DBMS_OUTPUT.PUT_LINE('TEST PASSED');
                DBMS_OUTPUT.PUT_LINE(
                    'Trigger correctly rejected the feedback.'
                );
                DBMS_OUTPUT.PUT_LINE(
                    'Error: ' || SQLERRM
                );
            ELSE
                DBMS_OUTPUT.PUT_LINE(
                    'Unexpected error: ' || SQLERRM
                );
            END IF;
    END;

    -- Restore all test changes
    ROLLBACK TO before_delivery_trigger_test;

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        'Test changes rolled back. Original delivery data restored.'
    );
END;
/


-- A valid test of trigger 2
SAVEPOINT before_feedback_test;

INSERT INTO Feedbacks (
    FeedbackID,
    FeedbackType,
    Subject,
    Message,
    RatingScore,
    OrderID,
    DeliveryID
)
VALUES (
    'TRGFB003',
    'ITEM_QUALITY',
    'Valid Feedback Test',
    'Product quality was satisfactory.',
    4,
    'O00001',
    NULL
);

SELECT
    FeedbackID,
    FeedbackType,
    RatingScore,
    OrderID
FROM Feedbacks
WHERE FeedbackID = 'TRGFB003';

ROLLBACK TO before_feedback_test;


---TEST for trigger update orders
SELECT *
FROM Ordered_Items
WHERE OrderID = 'O00001'
AND ItemID = 'I0050';

SAVEPOINT before_order_item_trigger_test;

--CHECK BEFORE INSERT
SELECT
    OrderID,
    SubtotalAmount,
    VoucherDiscountAmount,
    MyKasihSubsidyTotal,
    GrandTotal
FROM Orders
WHERE OrderID = 'O00001';

---INSERT NEW RECORD INTO ORDERED ITEMS
INSERT INTO Ordered_Items (
    OrderID,
    ItemID,
    Quantity,
    UnitPrice,
    MyKasihSubsidyAmount,
    LineTotal
)
VALUES (
    'O00001',
    'I0050',
    2,
    3.5,
    0,
    7.00
);

--CHECK AFTER INSERT NEW ORDERED_ITEMS
SELECT
    OrderID,
    ItemID,
    Quantity,
    UnitPrice,
    MyKasihSubsidyAmount,
    LineTotal
FROM Ordered_Items
WHERE OrderID = 'O00001'
AND ItemID = 'I0050';

SELECT
    OrderID,
    SubtotalAmount,
    VoucherDiscountAmount,
    MyKasihSubsidyTotal,
    GrandTotal
FROM Orders
WHERE OrderID = 'O00001';

ROLLBACK TO before_order_item_trigger_test;


-- A Completed test
----------------
----------------
----------------
SET SERVEROUTPUT ON;

DECLARE
    v_old_subtotal Orders.SubtotalAmount%TYPE;
    v_old_grand    Orders.GrandTotal%TYPE;
    v_new_subtotal Orders.SubtotalAmount%TYPE;
    v_new_grand    Orders.GrandTotal%TYPE;
BEGIN
    SAVEPOINT before_trigger_test;

    SELECT
        SubtotalAmount,
        GrandTotal
    INTO
        v_old_subtotal,
        v_old_grand
    FROM Orders
    WHERE OrderID = 'O00001';

    DBMS_OUTPUT.PUT_LINE('BEFORE INSERT');
    DBMS_OUTPUT.PUT_LINE(
        'Subtotal    : RM ' ||
        TO_CHAR(v_old_subtotal, 'FM999G999G990D00')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Grand Total : RM ' ||
        TO_CHAR(v_old_grand, 'FM999G999G990D00')
    );

    INSERT INTO Ordered_Items (
        OrderID,
        ItemID,
        Quantity,
        UnitPrice,
        MyKasihSubsidyAmount,
        LineTotal
    )
    VALUES (
        'O00001',
        'I0050',
        2,
        10,
        0,
        20
    );

    SELECT
        SubtotalAmount,
        GrandTotal
    INTO
        v_new_subtotal,
        v_new_grand
    FROM Orders
    WHERE OrderID = 'O00001';

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE('AFTER INSERT');
    DBMS_OUTPUT.PUT_LINE(
        'Subtotal    : RM ' ||
        TO_CHAR(v_new_subtotal, 'FM999G999G990D00')
    );

    DBMS_OUTPUT.PUT_LINE(
        'Grand Total : RM ' ||
        TO_CHAR(v_new_grand, 'FM999G999G990D00')
    );

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        'Subtotal increased by: RM ' ||
        TO_CHAR(
            v_new_subtotal - v_old_subtotal,
            'FM999G999G990D00'
        )
    );

    ROLLBACK TO before_trigger_test;

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        'Test completed and all changes rolled back.'
    );
END;
/