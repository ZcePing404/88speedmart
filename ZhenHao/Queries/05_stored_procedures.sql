SET SERVEROUTPUT ON
SET ECHO OFF

PROMPT ============================================================
PROMPT 05 - STORED PROCEDURES
PROMPT ============================================================

-- =================================================================
-- PROCEDURE 1: Create a validated return request.
-- Extra effort demonstrated:
--   * Uses SEQ_RETURN_ID.
--   * Custom exception e_excess_return_qty.
--   * RAISE_APPLICATION_ERROR for business validation errors.
--   * NO_DATA_FOUND predefined exception.
-- =================================================================
CREATE OR REPLACE PROCEDURE PR_CREATE_RETURN_REQUEST (
    p_order_id          IN  Return_Requests.OrderID%TYPE,
    p_item_id           IN  Return_Requests.ItemID%TYPE,
    p_quantity_returned IN  Return_Requests.QuantityReturned%TYPE,
    p_return_reason     IN  Return_Requests.ReturnReason%TYPE,
    p_remarks           IN  Return_Requests.Remarks%TYPE DEFAULT NULL,
    p_return_id         OUT Return_Requests.ReturnID%TYPE
) AS
    v_ordered_qty       Ordered_Items.Quantity%TYPE;
    v_existing_qty      NUMBER := 0;
    v_remaining_qty     NUMBER := 0;
    v_order_status      Orders.OrderStatus%TYPE;
    v_reason            Return_Requests.ReturnReason%TYPE;
    v_seq_num NUMBER;

    -- Custom exception type.
    e_excess_return_qty EXCEPTION;
BEGIN
    IF p_quantity_returned IS NULL OR p_quantity_returned <= 0 THEN
        RAISE_APPLICATION_ERROR(
            -20001,
            'Return quantity must be greater than zero.'
        );
    END IF;

    v_reason := UPPER(TRIM(p_return_reason));

    IF v_reason NOT IN (
        'MISSING', 'BROKEN', 'EXPIRED', 'WRONG_ITEM', 'OTHER'
    ) THEN
        RAISE_APPLICATION_ERROR(
            -20002,
            'Invalid return reason.'
        );
    END IF;

    -- This join verifies both that the order exists and that the item
    -- actually belongs to the specified order.
    SELECT
        oi.Quantity,
        o.OrderStatus
    INTO
        v_ordered_qty,
        v_order_status
    FROM Ordered_Items oi
    JOIN Orders o
      ON o.OrderID = oi.OrderID
    WHERE oi.OrderID = p_order_id
      AND oi.ItemID = p_item_id;

    IF v_order_status <> 'COMPLETED' THEN
        RAISE_APPLICATION_ERROR(
            -20003,
            'A return can only be requested for a COMPLETED order.'
        );
    END IF;

    -- Pending, approved and completed requests reserve returned quantity.
    -- Rejected and cancelled requests do not count against the quantity.
    SELECT NVL(SUM(QuantityReturned), 0)
      INTO v_existing_qty
      FROM Return_Requests
     WHERE OrderID = p_order_id
       AND ItemID = p_item_id
       AND Status NOT IN ('REJECTED', 'CANCELLED');

    v_remaining_qty := v_ordered_qty - v_existing_qty;

    IF p_quantity_returned > v_remaining_qty THEN
        RAISE e_excess_return_qty;
    END IF;

    SELECT SEQ_RETURN_ID.NEXTVAL
    INTO v_seq_num
    FROM dual;

    p_return_id :=
        'R' ||
        LPAD(
            TO_CHAR(v_seq_num),
            GREATEST(4, LENGTH(TO_CHAR(v_seq_num))),
            '0'
        );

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
    ) VALUES (
        p_return_id,
        SYSDATE,
        v_reason,
        p_quantity_returned,
        NULL,
        0,
        NULL,
        p_remarks,
        'PENDING',
        p_order_id,
        p_item_id,
        NULL
    );

    DBMS_OUTPUT.PUT_LINE(
        'Return request ' || p_return_id || ' created successfully.'
    );

EXCEPTION
    WHEN e_excess_return_qty THEN
        RAISE_APPLICATION_ERROR(
            -20004,
            'Requested return quantity exceeds remaining returnable ' ||
            'quantity (' || v_remaining_qty || ').'
        );
    WHEN NO_DATA_FOUND THEN
        RAISE_APPLICATION_ERROR(
            -20005,
            'The specified order/item combination does not exist.'
        );
END;
/

-- =================================================================
-- PROCEDURE 2: Process a pending return request.
-- REFUND  -> COMPLETED with a positive refund amount.
-- REPLACE -> COMPLETED with zero refund.
-- REJECT  -> REJECTED with zero refund.
-- =================================================================
CREATE OR REPLACE PROCEDURE PR_PROCESS_RETURN_REQUEST (
    p_return_id      IN Return_Requests.ReturnID%TYPE,
    p_staff_id       IN Return_Requests.StaffID%TYPE,
    p_resolution     IN Return_Requests.ResolutionType%TYPE,
    p_refund_amount  IN Return_Requests.RefundAmount%TYPE DEFAULT 0,
    p_remarks        IN Return_Requests.Remarks%TYPE DEFAULT NULL
) AS
    v_status          Return_Requests.Status%TYPE;
    v_qty_returned    Return_Requests.QuantityReturned%TYPE;
    v_line_total      Ordered_Items.LineTotal%TYPE;
    v_ordered_qty     Ordered_Items.Quantity%TYPE;
    v_resolution      Return_Requests.ResolutionType%TYPE;
    v_new_status      Return_Requests.Status%TYPE;
    v_max_refund      NUMBER(14,2);
    v_dummy_staff     Staffs.StaffID%TYPE;
BEGIN
    v_resolution := UPPER(TRIM(p_resolution));

    IF v_resolution NOT IN ('REFUND', 'REPLACE', 'REJECT') THEN
        RAISE_APPLICATION_ERROR(
            -20011,
            'Resolution must be REFUND, REPLACE or REJECT.'
        );
    END IF;

    -- Predefined NO_DATA_FOUND is handled separately for a missing request.
    BEGIN
        SELECT
            rr.Status,
            rr.QuantityReturned,
            oi.LineTotal,
            oi.Quantity
        INTO
            v_status,
            v_qty_returned,
            v_line_total,
            v_ordered_qty
        FROM Return_Requests rr
        JOIN Ordered_Items oi
          ON oi.OrderID = rr.OrderID
         AND oi.ItemID = rr.ItemID
        WHERE rr.ReturnID = p_return_id;
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20012,
                'Return request ' || p_return_id || ' does not exist.'
            );
    END;

    IF v_status <> 'PENDING' THEN
        RAISE_APPLICATION_ERROR(
            -20013,
            'Only a PENDING return request can be processed.'
        );
    END IF;

    -- Ensure the processing staff exists and has not already resigned.
    BEGIN
        SELECT StaffID
          INTO v_dummy_staff
          FROM Staffs
         WHERE StaffID = p_staff_id
           AND (ResignedDate IS NULL OR ResignedDate > SYSDATE);
    EXCEPTION
        WHEN NO_DATA_FOUND THEN
            RAISE_APPLICATION_ERROR(
                -20014,
                'Processing staff does not exist or is no longer active.'
            );
    END;

    -- Maximum refundable value for the quantity being returned.
    -- LineTotal already reflects the line-level MyKasih subsidy.
    v_max_refund := ROUND(
        (v_line_total / v_ordered_qty) * v_qty_returned,
        2
    );

    IF v_resolution = 'REFUND' THEN
        IF p_refund_amount IS NULL
           OR p_refund_amount <= 0
           OR p_refund_amount > v_max_refund THEN
            RAISE_APPLICATION_ERROR(
                -20015,
                'Refund must be greater than RM0 and cannot exceed RM' ||
                TO_CHAR(v_max_refund, 'FM999G999G990D00') || '.'
            );
        END IF;

        v_new_status := 'COMPLETED';

    ELSIF v_resolution = 'REPLACE' THEN
        IF NVL(p_refund_amount, 0) <> 0 THEN
            RAISE_APPLICATION_ERROR(
                -20016,
                'A replacement resolution cannot have a refund amount.'
            );
        END IF;

        v_new_status := 'COMPLETED';

    ELSE
        IF NVL(p_refund_amount, 0) <> 0 THEN
            RAISE_APPLICATION_ERROR(
                -20017,
                'A rejected return cannot have a refund amount.'
            );
        END IF;

        v_new_status := 'REJECTED';
    END IF;

    UPDATE Return_Requests
       SET ResolutionType = v_resolution,
           RefundAmount   = NVL(p_refund_amount, 0),
           ProcessedDate  = SYSDATE,
           Remarks        = CASE
                                WHEN p_remarks IS NULL THEN Remarks
                                ELSE p_remarks
                            END,
           Status         = v_new_status,
           StaffID        = p_staff_id
     WHERE ReturnID = p_return_id;

    DBMS_OUTPUT.PUT_LINE(
        'Return request ' || p_return_id ||
        ' processed as ' || v_resolution ||
        ' (' || v_new_status || ').'
    );
END;
/

SHOW ERRORS PROCEDURE PR_CREATE_RETURN_REQUEST
SHOW ERRORS PROCEDURE PR_PROCESS_RETURN_REQUEST
