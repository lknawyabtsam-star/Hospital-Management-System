USE hospital_2;

-- 1. SUBQUERY: PATIENTS WITH INVOICES ABOVE THE AVERAGE

SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    i.invoice_id,
    i.total_amount
FROM patient p
JOIN invoice i
    ON p.patient_id = i.patient_id
WHERE i.total_amount > (
    SELECT AVG(total_amount)
    FROM invoice
)
ORDER BY i.total_amount DESC;


-- 2. CTE: DOCTOR REVENUE ANALYSIS

WITH PatientPayments AS (
    SELECT
        i.patient_id,
        SUM(pay.amount) AS total_paid
    FROM invoice i
    JOIN payment pay
        ON i.invoice_id = pay.invoice_id
    WHERE pay.payment_status = 'Completed'
    GROUP BY i.patient_id
),
DoctorRevenue AS (
    SELECT
        mr.doctor_id,
        SUM(pp.total_paid) AS total_revenue
    FROM medical_record mr
    JOIN PatientPayments pp
        ON mr.patient_id = pp.patient_id
    GROUP BY mr.doctor_id
)
SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    dr.total_revenue
FROM DoctorRevenue dr
JOIN doctor d
    ON dr.doctor_id = d.doctor_id
ORDER BY dr.total_revenue DESC;


-- 3. CTE: COMPLETE PATIENT OVERVIEW REPORT

WITH AppointmentSummary AS (
    SELECT
        patient_id,
        COUNT(*) AS total_appointments
    FROM appointment
    GROUP BY patient_id
),
MedicalSummary AS (
    SELECT
        patient_id,
        COUNT(*) AS total_medical_records
    FROM medical_record
    GROUP BY patient_id
),
PrescriptionSummary AS (
    SELECT
        mr.patient_id,
        COUNT(DISTINCT pr.prescription_id) AS total_prescriptions
    FROM medical_record mr
    JOIN prescription pr
        ON mr.record_id = pr.record_id
    GROUP BY mr.patient_id
),
InvoiceSummary AS (
    SELECT
        patient_id,
        SUM(total_amount) AS total_invoiced
    FROM invoice
    GROUP BY patient_id
),
PaymentSummary AS (
    SELECT
        i.patient_id,
        SUM(
            CASE
                WHEN pay.payment_status = 'Completed'
                THEN pay.amount
                ELSE 0
            END
        ) AS total_paid
    FROM invoice i
    LEFT JOIN payment pay
        ON i.invoice_id = pay.invoice_id
    GROUP BY i.patient_id
)
SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    COALESCE(a.total_appointments, 0) AS total_appointments,
    COALESCE(m.total_medical_records, 0) AS total_medical_records,
    COALESCE(pr.total_prescriptions, 0) AS total_prescriptions,
    COALESCE(i.total_invoiced, 0) AS total_invoiced,
    COALESCE(pay.total_paid, 0) AS total_paid,
    COALESCE(i.total_invoiced, 0)
        - COALESCE(pay.total_paid, 0) AS outstanding_balance
FROM patient p
LEFT JOIN AppointmentSummary a
    ON p.patient_id = a.patient_id
LEFT JOIN MedicalSummary m
    ON p.patient_id = m.patient_id
LEFT JOIN PrescriptionSummary pr
    ON p.patient_id = pr.patient_id
LEFT JOIN InvoiceSummary i
    ON p.patient_id = i.patient_id
LEFT JOIN PaymentSummary pay
    ON p.patient_id = pay.patient_id
ORDER BY p.patient_id;


-- 4. GROUP BY AND HAVING: APPOINTMENT CONFLICT DETECTION

SELECT
    a.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    a.appointment_date,
    a.appointment_time,
    COUNT(*) AS conflicting_appointments
FROM appointment a
JOIN doctor d
    ON a.doctor_id = d.doctor_id
WHERE a.status = 'Scheduled'
GROUP BY
    a.doctor_id,
    d.first_name,
    d.last_name,
    a.appointment_date,
    a.appointment_time
HAVING COUNT(*) > 1;


-- 5. DERIVED TABLE: DOCTORS WITH MORE THAN SIX APPOINTMENTS

SELECT
    doctor_id,
    doctor_name,
    total_appointments
FROM (
    SELECT
        d.doctor_id,
        CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
        COUNT(a.appointment_id) AS total_appointments
    FROM doctor d
    JOIN appointment a
        ON d.doctor_id = a.doctor_id
    GROUP BY
        d.doctor_id,
        d.first_name,
        d.last_name
) AS DoctorStats
WHERE total_appointments > 6
ORDER BY total_appointments DESC;


-- PHARMACY: PRESCRIPTION AND MEDICINE USAGE

SELECT
    m.medicine_id,
    m.medicine_name,
    m.generic_name,
    COUNT(DISTINCT pi.prescription_id) AS prescription_count,
    SUM(pi.quantity) AS total_quantity_prescribed,
    m.unit_price,
    SUM(pi.quantity * m.unit_price) AS estimated_medicine_value
FROM medicine m
JOIN prescription_item pi
    ON m.medicine_id = pi.medicine_id
JOIN prescription pr
    ON pi.prescription_id = pr.prescription_id
GROUP BY
    m.medicine_id,
    m.medicine_name,
    m.generic_name,
    m.unit_price
ORDER BY
    prescription_count DESC,
    total_quantity_prescribed DESC;
    
    -- DERIVED TABLE: PATIENT SPENDING ANALYSIS

SELECT
    PatientStats.patient_id,
    PatientStats.patient_name,
    PatientStats.total_invoiced,
    PatientStats.total_paid
FROM (
    SELECT
        p.patient_id,
        CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
        SUM(i.total_amount) AS total_invoiced,
        SUM(
            CASE
                WHEN pay.payment_status = 'Completed'
                THEN pay.amount
                ELSE 0
            END
        ) AS total_paid
    FROM patient p
    JOIN invoice i
        ON p.patient_id = i.patient_id
    LEFT JOIN payment pay
        ON i.invoice_id = pay.invoice_id
    GROUP BY
        p.patient_id,
        p.first_name,
        p.last_name
    HAVING SUM(i.total_amount) > 0
) AS PatientStats
WHERE PatientStats.total_invoiced > 500
  AND PatientStats.total_paid > 0
ORDER BY PatientStats.total_invoiced DESC;
WITH MonthlyPayments AS (
    SELECT
        DATE_FORMAT(payment_date, '%Y-%m') AS payment_month,
        SUM(amount) AS monthly_revenue
    FROM payment
    WHERE payment_status = 'Completed'
    GROUP BY DATE_FORMAT(payment_date, '%Y-%m')
)
SELECT
    payment_month,
    monthly_revenue
FROM MonthlyPayments
ORDER BY payment_month;
-- Window functions – Doctor workload ranking
SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments,
    RANK() OVER (
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS rank_result,
    DENSE_RANK() OVER (
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS dense_rank_result,
    ROW_NUMBER() OVER (
        ORDER BY COUNT(a.appointment_id) DESC, d.doctor_id
    ) AS row_number_result
FROM doctor d
LEFT JOIN appointment a
    ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    d.first_name,
    d.last_name
ORDER BY total_appointments DESC, d.doctor_id;
-- Aggregate financial analysiS
SELECT
    invoice_status,
    COUNT(*) AS total_invoices,
    SUM(total_amount) AS total_invoice_value,
    ROUND(AVG(total_amount), 2) AS average_invoice_value,
    MIN(total_amount) AS smallest_invoice,
    MAX(total_amount) AS largest_invoice
FROM invoice
GROUP BY invoice_status
ORDER BY total_invoice_value DESC;
--  rank 
SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments,
    RANK() OVER (
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS rank_result,
    DENSE_RANK() OVER (
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS dense_rank_result,
    ROW_NUMBER() OVER (
        ORDER BY COUNT(a.appointment_id) DESC, d.doctor_id
    ) AS row_number_result
FROM doctor d
LEFT JOIN appointment a
    ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    d.first_name,
    d.last_name
ORDER BY total_appointments DESC, d.doctor_id;

