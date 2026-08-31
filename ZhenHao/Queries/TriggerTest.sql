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


---TEST for trigger 3
--CHECK BEFORE INSERT
SELECT *
FROM Ordered_Items
WHERE OrderID = 'O00001'
AND ItemID = 'I0050';

SAVEPOINT before_order_item_trigger_test;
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


-- A Completed test for trigger 2
----------------
----------------
----------------
SET SERVEROUTPUT ON;

DECLARE
    v_item_id Items.ItemID%TYPE;

    v_original_subtotal  Orders.SubtotalAmount%TYPE;
    v_original_subsidy   Orders.MyKasihSubsidyTotal%TYPE;
    v_original_grand     Orders.GrandTotal%TYPE;

    v_insert_subtotal    Orders.SubtotalAmount%TYPE;
    v_insert_subsidy     Orders.MyKasihSubsidyTotal%TYPE;
    v_insert_grand       Orders.GrandTotal%TYPE;

    v_update_subtotal    Orders.SubtotalAmount%TYPE;
    v_update_subsidy     Orders.MyKasihSubsidyTotal%TYPE;
    v_update_grand       Orders.GrandTotal%TYPE;

    v_delete_subtotal    Orders.SubtotalAmount%TYPE;
    v_delete_subsidy     Orders.MyKasihSubsidyTotal%TYPE;
    v_delete_grand       Orders.GrandTotal%TYPE;

BEGIN
    SAVEPOINT before_trigger_test;

    SELECT ItemID
    INTO v_item_id
    FROM Items i
    WHERE NOT EXISTS (
        SELECT 1
        FROM Ordered_Items oi
        WHERE oi.OrderID = 'O00001'
          AND oi.ItemID = i.ItemID
    )
    AND ROWNUM = 1;

    DBMS_OUTPUT.PUT_LINE(
        'Test Item ID : ' || v_item_id
    );

    SELECT
        SubtotalAmount,
        MyKasihSubsidyTotal,
        GrandTotal
    INTO
        v_original_subtotal,
        v_original_subsidy,
        v_original_grand
    FROM Orders
    WHERE OrderID = 'O00001';


    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        '============================================================'
    );
    DBMS_OUTPUT.PUT_LINE(
        'ORIGINAL ORDER TOTALS'
    );
    DBMS_OUTPUT.PUT_LINE(
        '============================================================'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Subtotal       : RM ' ||
        TO_CHAR(
            v_original_subtotal,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'MyKasih Subsidy: RM ' ||
        TO_CHAR(
            v_original_subsidy,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Grand Total    : RM ' ||
        TO_CHAR(
            v_original_grand,
            'FM999G999G990D00'
        )
    );


    -- =========================================================
    -- TEST 1: INSERT
    --
    -- Quantity    = 2
    -- Unit Price  = RM10
    -- Subsidy     = RM0
    -- Line Total  = RM20
    -- =========================================================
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
        v_item_id,
        2,
        10,
        0,
        20
    );


    SELECT
        SubtotalAmount,
        MyKasihSubsidyTotal,
        GrandTotal
    INTO
        v_insert_subtotal,
        v_insert_subsidy,
        v_insert_grand
    FROM Orders
    WHERE OrderID = 'O00001';


    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        '============================================================'
    );
    DBMS_OUTPUT.PUT_LINE(
        'TEST 1 - AFTER INSERT'
    );
    DBMS_OUTPUT.PUT_LINE(
        '============================================================'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Inserted: 2 x RM10.00, Subsidy RM0.00, LineTotal RM20.00'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Subtotal       : RM ' ||
        TO_CHAR(
            v_insert_subtotal,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'MyKasih Subsidy: RM ' ||
        TO_CHAR(
            v_insert_subsidy,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Grand Total    : RM ' ||
        TO_CHAR(
            v_insert_grand,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Subtotal Change: RM ' ||
        TO_CHAR(
            v_insert_subtotal - v_original_subtotal,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Grand Change   : RM ' ||
        TO_CHAR(
            v_insert_grand - v_original_grand,
            'FM999G999G990D00'
        )
    );


    -- =========================================================
    -- TEST 2: UPDATE
    --
    -- OLD:
    -- 2 x RM10 = RM20
    -- Subsidy  = RM0
    -- LineTotal = RM20
    --
    -- NEW:
    -- 3 x RM12 = RM36
    -- Subsidy  = RM2
    -- LineTotal = RM34
    --
    -- Trigger should:
    -- Subtotal: -20 + 36 = +16
    -- Subsidy : -0  + 2  = +2
    -- Grand   : -20 + 34 = +14
    -- =========================================================
    UPDATE Ordered_Items
    SET
        Quantity = 3,
        UnitPrice = 12,
        MyKasihSubsidyAmount = 0,
        LineTotal = 36
    WHERE OrderID = 'O00001'
      AND ItemID = v_item_id;


    SELECT
        SubtotalAmount,
        MyKasihSubsidyTotal,
        GrandTotal
    INTO
        v_update_subtotal,
        v_update_subsidy,
        v_update_grand
    FROM Orders
    WHERE OrderID = 'O00001';


    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        '============================================================'
    );
    DBMS_OUTPUT.PUT_LINE(
        'TEST 2 - AFTER UPDATE'
    );
    DBMS_OUTPUT.PUT_LINE(
        '============================================================'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Updated to: 3 x RM12.00, Subsidy RM2.00, LineTotal RM34.00'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Subtotal       : RM ' ||
        TO_CHAR(
            v_update_subtotal,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'MyKasih Subsidy: RM ' ||
        TO_CHAR(
            v_update_subsidy,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Grand Total    : RM ' ||
        TO_CHAR(
            v_update_grand,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Subtotal change from INSERT state: RM ' ||
        TO_CHAR(
            v_update_subtotal - v_insert_subtotal,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Subsidy change from INSERT state : RM ' ||
        TO_CHAR(
            v_update_subsidy - v_insert_subsidy,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Grand change from INSERT state   : RM ' ||
        TO_CHAR(
            v_update_grand - v_insert_grand,
            'FM999G999G990D00'
        )
    );


    -- =========================================================
    -- TEST 3: DELETE
    --
    -- Removing the test item should remove its entire
    -- contribution and restore the original totals.
    -- =========================================================
    DELETE FROM Ordered_Items
    WHERE OrderID = 'O00001'
      AND ItemID = v_item_id;


    SELECT
        SubtotalAmount,
        MyKasihSubsidyTotal,
        GrandTotal
    INTO
        v_delete_subtotal,
        v_delete_subsidy,
        v_delete_grand
    FROM Orders
    WHERE OrderID = 'O00001';


    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        '============================================================'
    );
    DBMS_OUTPUT.PUT_LINE(
        'TEST 3 - AFTER DELETE'
    );
    DBMS_OUTPUT.PUT_LINE(
        '============================================================'
    );

    DBMS_OUTPUT.PUT_LINE(
        'Subtotal       : RM ' ||
        TO_CHAR(
            v_delete_subtotal,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'MyKasih Subsidy: RM ' ||
        TO_CHAR(
            v_delete_subsidy,
            'FM999G999G990D00'
        )
    );

    DBMS_OUTPUT.PUT_LINE(
        'Grand Total    : RM ' ||
        TO_CHAR(
            v_delete_grand,
            'FM999G999G990D00'
        )
    );


    -- =========================================================
    -- Check whether DELETE returned everything to original state
    -- =========================================================
    DBMS_OUTPUT.PUT_LINE('');

    IF NVL(v_delete_subtotal, 0)
            = NVL(v_original_subtotal, 0)
       AND
       NVL(v_delete_subsidy, 0)
            = NVL(v_original_subsidy, 0)
       AND
       NVL(v_delete_grand, 0)
            = NVL(v_original_grand, 0)
    THEN

        DBMS_OUTPUT.PUT_LINE(
            'TEST PASSED: Order totals returned to their original values.'
        );

    ELSE

        DBMS_OUTPUT.PUT_LINE(
            'TEST FAILED: Order totals did not return to original values.'
        );

    END IF;


    -- =========================================================
    -- Restore database
    -- =========================================================
    ROLLBACK TO before_trigger_test;

    DBMS_OUTPUT.PUT_LINE('');
    DBMS_OUTPUT.PUT_LINE(
        'All test changes have been rolled back.'
    );

END;
/