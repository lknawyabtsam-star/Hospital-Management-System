USE hospital_2;

-- 1. INDEX CREATED IN THE HOSPITAL PROJECT

-- Composite index on payment status and payment date.
-- This index was created as part of the project.

CREATE INDEX idx_payment_status_date
ON payment(payment_status, payment_date);


-- 2. ADDITIONAL INDEX CREATION PRACTICE

-- Single-column index on appointment date.

-- CREATE INDEX idx_appointment_date
-- ON appointment(appointment_date);


-- Composite index on patient ID and invoice date.

-- CREATE INDEX idx_invoice_patient_date
-- ON invoice(patient_id, invoice_date);


-- Unique index on patient email.

-- CREATE UNIQUE INDEX idx_patient_email
-- ON patient(email);


-- 3. VIEW EXISTING INDEXES

SHOW INDEX FROM payment;
SHOW INDEX FROM appointment;
SHOW INDEX FROM invoice;
SHOW INDEX FROM patient;


-- 4. TEST PAYMENT QUERY

SELECT
    payment_id,
    invoice_id,
    amount,
    payment_status,
    payment_date
FROM payment
WHERE payment_status = 'Completed'
  AND payment_date >= '2026-10-01';


-- 5. EXPLAIN PAYMENT QUERY

EXPLAIN
SELECT
    payment_id,
    invoice_id,
    amount,
    payment_status,
    payment_date
FROM payment
WHERE payment_status = 'Completed'
  AND payment_date >= '2026-10-01';


-- 6. EXPLAIN PAYMENT STATUS SEARCH

EXPLAIN
SELECT *
FROM payment
WHERE payment_status = 'Completed';


-- 7. EXPLAIN PAYMENT DATE SEARCH

EXPLAIN
SELECT *
FROM payment
WHERE payment_date >= '2026-10-01';


-- 8. EXPLAIN APPOINTMENT DATE SEARCH

EXPLAIN
SELECT *
FROM appointment
WHERE appointment_date >= '2026-10-01';


-- 9. EXPLAIN PATIENT INVOICE SEARCH

EXPLAIN
SELECT *
FROM invoice
WHERE patient_id = 4
  AND invoice_date >= '2026-10-01';