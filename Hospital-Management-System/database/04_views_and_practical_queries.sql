
USE hospital_2;

-- 1. CREATE APPOINTMENT DETAILS VIEW
CREATE VIEW v_appointment_details AS
SELECT
    a.appointment_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    dep.department_name,
    a.appointment_date,
    a.appointment_time,
    a.status
FROM appointment a
JOIN patient p
    ON a.patient_id = p.patient_id
JOIN doctor d
    ON a.doctor_id = d.doctor_id
JOIN department dep
    ON d.department_id = dep.department_id;

-- 2. DISPLAY ALL APPOINTMENT DETAILS
SELECT *
FROM v_appointment_details
ORDER BY appointment_date;

-- 3. FILTER APPOINTMENTS BY STATUS
SELECT
    appointment_id,
    patient_name,
    doctor_name,
    department_name,
    appointment_date,
    appointment_time
FROM v_appointment_details
WHERE status = 'Scheduled'
ORDER BY appointment_date;

-- 4. SEARCH APPOINTMENTS FOR A SPECIFIC DOCTOR
SELECT *
FROM v_appointment_details
WHERE doctor_name = 'Youssef Alaoui'
ORDER BY appointment_date;

-- 5. COUNT APPOINTMENTS BY DEPARTMENT
SELECT
    department_name,
    COUNT(*) AS total_appointments
FROM v_appointment_details
GROUP BY department_name
ORDER BY total_appointments DESC;

-- 6. COUNT APPOINTMENTS BY DOCTOR
SELECT
    doctor_name,
    COUNT(*) AS total_appointments
FROM v_appointment_details
GROUP BY doctor_name
ORDER BY total_appointments DESC;



-- 7. CREATE INVOICE SUMMARY VIEW
CREATE VIEW v_invoice_summary AS
SELECT
    i.invoice_id,
    i.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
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
JOIN patient p
    ON i.patient_id = p.patient_id
LEFT JOIN payment pay
    ON i.invoice_id = pay.invoice_id
GROUP BY
    i.invoice_id,
    i.patient_id,
    p.first_name,
    p.last_name,
    i.total_amount,
    i.invoice_status;

-- 8. DISPLAY ALL INVOICE SUMMARIES
SELECT *
FROM v_invoice_summary
ORDER BY invoice_id;

-- 9. FIND UNPAID OR PARTIALLY PAID INVOICES
SELECT
    invoice_id,
    patient_name,
    total_amount,
    total_paid,
    remaining_balance,
    invoice_status
FROM v_invoice_summary
WHERE remaining_balance > 0
ORDER BY remaining_balance DESC;

-- 10. FIND FULLY PAID INVOICES
SELECT *
FROM v_invoice_summary
WHERE remaining_balance = 0
ORDER BY invoice_id;

-- 11. CALCULATE TOTAL OUTSTANDING BALANCE FOR EACH PATIENT
SELECT
    patient_id,
    patient_name,
    COUNT(*) AS invoice_count,
    SUM(remaining_balance) AS total_outstanding
FROM v_invoice_summary
WHERE remaining_balance > 0
GROUP BY patient_id, patient_name
ORDER BY total_outstanding DESC;

-- 12. CALCULATE OVERALL BILLING SUMMARY
SELECT
    COUNT(*) AS total_invoices,
    SUM(total_amount) AS total_billed,
    SUM(total_paid) AS total_collected,
    SUM(remaining_balance) AS total_outstanding
FROM v_invoice_summary;

-- 13. FIND INVOICES WITH REMAINING BALANCE ABOVE THE AVERAGE
SELECT
    invoice_id,
    patient_name,
    total_amount,
    total_paid,
    remaining_balance
FROM v_invoice_summary
WHERE remaining_balance > (
    SELECT AVG(remaining_balance)
    FROM v_invoice_summary
)
ORDER BY remaining_balance DESC;


-- 5.3 PRESCRIPTION DETAILS VIEW
CREATE VIEW v_prescription_details AS
SELECT
    pr.prescription_id,
    pr.prescription_date,
    pr.status AS prescription_status,
    mr.record_id,
    mr.visit_date,
    mr.diagnosis,
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    m.medicine_id,
    m.medicine_name,
    m.generic_name,
    m.strength,
    m.dosage_form,
    m.unit_price,
    pi.dosage,
    pi.frequency,
    pi.duration_days,
    pi.quantity,
    pi.instructions
FROM prescription pr
JOIN medical_record mr
    ON pr.record_id = mr.record_id
JOIN patient p
    ON mr.patient_id = p.patient_id
JOIN doctor d
    ON mr.doctor_id = d.doctor_id
JOIN prescription_item pi
    ON pr.prescription_id = pi.prescription_id
JOIN medicine m
    ON pi.medicine_id = m.medicine_id;


-- 5.3.1 BASIC QUERY: DISPLAY PRESCRIPTION DETAILS


SELECT *
FROM v_prescription_details;

-- 5.3.2 ADVANCED QUERY: ESTIMATED MEDICINE COST
-- Calculate the estimated medicine cost for each prescription.
SELECT
    prescription_id,
    patient_name,
    doctor_name,
    prescription_date,
    COUNT(DISTINCT medicine_id) AS different_medicines,
    SUM(unit_price * quantity) AS estimated_medicine_cost
FROM v_prescription_details
GROUP BY
    prescription_id,
    patient_name,
    doctor_name,
    prescription_date
ORDER BY estimated_medicine_cost DESC;

-- 5.3.3 ADVANCED QUERY: MULTI-MEDICINE PRESCRIPTIONS
-- Identify patients with prescriptions containing
-- more than one different medicine.

SELECT
    patient_id,
    patient_name,
    COUNT(DISTINCT prescription_id) AS total_prescriptions,
    COUNT(DISTINCT medicine_id) AS total_different_medicines
FROM v_prescription_details
GROUP BY
    patient_id,
    patient_name
HAVING COUNT(DISTINCT medicine_id) > 1
ORDER BY total_different_medicines DESC;

SELECT
    medicine_id,
    medicine_name,
    stock_quantity,
    reorder_level,

    CASE
        WHEN stock_quantity = 0 THEN 'OUT OF STOCK'
        WHEN stock_quantity <= reorder_level THEN 'LOW STOCK'
        ELSE 'AVAILABLE'
    END AS stock_status

FROM medicine
ORDER BY medicine_id;


SELECT
    i.invoice_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    i.total_amount,
    COALESCE(SUM(
        CASE
            WHEN pay.payment_status = 'Completed'
            THEN pay.amount
            ELSE 0
        END
    ), 0) AS paid_amount,
    i.total_amount - COALESCE(SUM(
        CASE
            WHEN pay.payment_status = 'Completed'
            THEN pay.amount
            ELSE 0
        END
    ), 0) AS remaining_balance,
    i.invoice_status
FROM invoice i
JOIN patient p ON i.patient_id = p.patient_id
LEFT JOIN payment pay ON i.invoice_id = pay.invoice_id
WHERE i.invoice_id = 4
GROUP BY
    i.invoice_id,
    p.first_name,
    p.last_name,
    i.total_amount,
    i.invoice_status;
