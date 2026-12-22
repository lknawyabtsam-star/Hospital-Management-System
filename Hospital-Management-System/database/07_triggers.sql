USE hospital_2;

-- 1. TRIGGER: UPDATE INVOICE STATUS AFTER PAYMENT

DROP TRIGGER IF EXISTS trg_update_invoice_after_payment;

DELIMITER //

CREATE TRIGGER trg_update_invoice_after_payment
AFTER INSERT ON payment
FOR EACH ROW
BEGIN
    DECLARE v_total_paid DECIMAL(10,2);
    DECLARE v_invoice_total DECIMAL(10,2);

    SELECT COALESCE(SUM(amount), 0)
    INTO v_total_paid
    FROM payment
    WHERE invoice_id = NEW.invoice_id
      AND payment_status = 'Completed';

    SELECT total_amount
    INTO v_invoice_total
    FROM invoice
    WHERE invoice_id = NEW.invoice_id;

    UPDATE invoice
    SET invoice_status =
        CASE
            WHEN v_total_paid = 0 THEN 'Unpaid'
            WHEN v_total_paid < v_invoice_total THEN 'Partial'
            ELSE 'Paid'
        END
    WHERE invoice_id = NEW.invoice_id;
END //

DELIMITER ;

-- 2. VERIFY THE TRIGGER

SHOW TRIGGERS FROM hospital_2;

-- 3. VIEW THE TRIGGER DEFINITION

SHOW CREATE TRIGGER trg_update_invoice_after_payment;

-- 4. PRACTICAL QUERIES: TRIGGER RESULTS

-- View invoice status and payment information

SELECT
    i.invoice_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    i.total_amount,
    i.invoice_status
FROM invoice i
JOIN patient p
    ON i.patient_id = p.patient_id
ORDER BY i.invoice_id;


-- View payment history for each invoice

SELECT
    i.invoice_id,
    pay.payment_id,
    pay.amount,
    pay.payment_status,
    pay.payment_date
FROM invoice i
LEFT JOIN payment pay
    ON i.invoice_id = pay.invoice_id
ORDER BY i.invoice_id, pay.payment_date;


-- Calculate completed payments and remaining balance

SELECT
    i.invoice_id,
    i.total_amount,
    COALESCE(SUM(
        CASE
            WHEN pay.payment_status = 'Completed'
            THEN pay.amount
            ELSE 0
        END
    ), 0) AS total_paid,
    i.total_amount - COALESCE(SUM(
        CASE
            WHEN pay.payment_status = 'Completed'
            THEN pay.amount
            ELSE 0
        END
    ), 0) AS remaining_balance,
    i.invoice_status
FROM invoice i
LEFT JOIN payment pay
    ON i.invoice_id = pay.invoice_id
GROUP BY
    i.invoice_id,
    i.total_amount,
    i.invoice_status
ORDER BY i.invoice_id;


-- Find unpaid invoices

SELECT
    invoice_id,
    total_amount,
    invoice_status
FROM invoice
WHERE invoice_status = 'Unpaid';


-- Find partially paid invoices

SELECT
    invoice_id,
    total_amount,
    invoice_status
FROM invoice
WHERE invoice_status = 'Partial';