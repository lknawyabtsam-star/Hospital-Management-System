
USE hospital_2;

 -- 1. VERIFY INSERTED DATA

SELECT * FROM department;
SELECT * FROM doctor;
SELECT * FROM patient;
SELECT * FROM appointment;
SELECT * FROM medical_record;
SELECT * FROM prescription;
SELECT * FROM medicine;
SELECT * FROM prescription_item;
SELECT * FROM invoice;
SELECT * FROM payment;

 -- 2. BASIC SELECT
SELECT *
FROM patient;

SELECT patient_id, first_name, last_name, gender
FROM patient;

--  3. WHERE

SELECT *
FROM patient
WHERE gender = 'Female';

SELECT *
FROM patient
WHERE patient_id = 2;

SELECT *
FROM patient
WHERE first_name = 'Sara';

-- 4. AND / OR

SELECT *
FROM patient
WHERE gender = 'Female'
AND blood_type = 'A+';

SELECT *
FROM patient
WHERE gender = 'Female'
OR blood_type = 'O+';

-- 5. COMPARISON OPERATORS

SELECT *
FROM patient
WHERE patient_id > 1;

SELECT *
FROM patient
WHERE patient_id < 3;

SELECT *
FROM patient
WHERE patient_id >= 2;

SELECT *
FROM patient
WHERE gender <> 'Female';

-- 6. BETWEEN

SELECT *
FROM patient
WHERE patient_id BETWEEN 1 AND 10;

-- 7. IN / NOT IN

SELECT *
FROM patient
WHERE blood_type IN ('A+', 'O+');

SELECT *
FROM patient
WHERE blood_type NOT IN ('A+', 'O+');

-- 8. LIKE

SELECT *
FROM patient
WHERE first_name LIKE 'S%';

SELECT *
FROM patient
WHERE first_name LIKE 'S_ra';

-- 9. ORDER BY

SELECT *
FROM patient
ORDER BY first_name ASC;

SELECT *
FROM patient
ORDER BY patient_id DESC;

-- 10. LIMIT

SELECT *
FROM patient
LIMIT 2;

SELECT *
FROM patient
ORDER BY patient_id DESC
LIMIT 2;

-- 11. COUNT

SELECT COUNT(*) AS total_patients
FROM patient;

SELECT COUNT(*) AS female_patients
FROM patient
WHERE gender = 'Female';

SELECT COUNT(*) AS total_doctors
FROM doctor;

SELECT COUNT(*) AS total_departments
FROM department;

SELECT COUNT(*) AS total_appointments
FROM appointment;

SELECT COUNT(*) AS total_medical_records
FROM medical_record;

-- 12. GROUP BY

SELECT gender, COUNT(*) AS total_patients
FROM patient
GROUP BY gender;

SELECT department_id, COUNT(*) AS total_doctors
FROM doctor
GROUP BY department_id;

SELECT appointment_date, COUNT(*) AS total_appointments
FROM appointment
GROUP BY appointment_date
ORDER BY appointment_date;

SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointment
GROUP BY doctor_id;

-- 13. HAVING

SELECT department_id, COUNT(*) AS total_doctors
FROM doctor
GROUP BY department_id
HAVING COUNT(*) > 1;

SELECT doctor_id, COUNT(*) AS total_appointments
FROM appointment
GROUP BY doctor_id
HAVING COUNT(*) > 1;

-- 14. JOIN: PATIENT AND APPOINTMENT

SELECT
    p.patient_id,
    p.first_name,
    p.last_name,
    a.appointment_date,
    a.appointment_time,
    a.status
FROM patient p
JOIN appointment a
    ON p.patient_id = a.patient_id;

-- 15. JOIN: PATIENT, APPOINTMENT AND DOCTOR

SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    a.appointment_date,
    a.appointment_time,
    a.status
FROM patient p
JOIN appointment a
    ON p.patient_id = a.patient_id
JOIN doctor d
    ON a.doctor_id = d.doctor_id;

-- 16. JOIN: APPOINTMENT AND DEPARTMENT DETAILS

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
    ON d.department_id = dep.department_id
ORDER BY a.appointment_date;

-- 17. DOCTOR WORKLOAD

SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments
FROM doctor d
LEFT JOIN appointment a
    ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    d.first_name,
    d.last_name
ORDER BY total_appointments DESC;

-- 18. DOCTORS WITH MORE THAN SIX APPOINTMENTS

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
HAVING COUNT(a.appointment_id) > 6
ORDER BY total_appointments DESC;

-- 19. PATIENT MEDICAL RECORDS

SELECT
    mr.record_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    mr.visit_date,
    mr.symptoms,
    mr.diagnosis,
    mr.medication,
    mr.treatment,
    mr.notes
FROM medical_record mr
JOIN patient p
    ON mr.patient_id = p.patient_id
JOIN doctor d
    ON mr.doctor_id = d.doctor_id
ORDER BY mr.visit_date DESC;

-- 20. PRESCRIPTION DETAILS

SELECT
    pr.prescription_id,
    pr.prescription_date,
    pr.status,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name
FROM prescription pr
JOIN medical_record mr
    ON pr.record_id = mr.record_id
JOIN patient p
    ON mr.patient_id = p.patient_id
JOIN doctor d
    ON mr.doctor_id = d.doctor_id
ORDER BY pr.prescription_date DESC;

-- 21. PRESCRIBED MEDICINES

SELECT
    pi.prescription_item_id,
    pi.prescription_id,
    m.medicine_name,
    m.generic_name,
    pi.dosage,
    pi.frequency,
    pi.duration_days,
    pi.quantity,
    m.unit_price
FROM prescription_item pi
JOIN medicine m
    ON pi.medicine_id = m.medicine_id
ORDER BY pi.prescription_id;

-- 22. MEDICINE USAGE REPORT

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
GROUP BY
    m.medicine_id,
    m.medicine_name,
    m.generic_name,
    m.unit_price
ORDER BY
    prescription_count DESC,
    total_quantity_prescribed DESC;

-- 23. PATIENTS WITH INVOICES ABOVE THE AVERAGE

SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    i.total_amount
FROM patient p
JOIN invoice i
    ON p.patient_id = i.patient_id
WHERE i.total_amount > (
    SELECT AVG(total_amount)
    FROM invoice
)
ORDER BY i.total_amount DESC;

-- 24. INVOICE AND PAYMENT DETAILS

SELECT
    i.invoice_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    i.invoice_date,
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
    p.first_name,
    p.last_name,
    i.invoice_date,
    i.total_amount,
    i.invoice_status
ORDER BY i.invoice_date DESC;

-- 25. DOCTOR REVENUE ANALYSIS

SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    SUM(pay.amount) AS total_revenue
FROM doctor d
JOIN medical_record mr
    ON d.doctor_id = mr.doctor_id
JOIN invoice i
    ON mr.patient_id = i.patient_id
JOIN payment pay
    ON i.invoice_id = pay.invoice_id
WHERE pay.payment_status = 'Completed'
GROUP BY
    d.doctor_id,
    d.first_name,
    d.last_name
ORDER BY total_revenue DESC;

-- 26. PATIENT OVERVIEW REPORT

SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    (
        SELECT COUNT(*)
        FROM appointment a
        WHERE a.patient_id = p.patient_id
    ) AS total_appointments,
    (
        SELECT COUNT(*)
        FROM medical_record mr
        WHERE mr.patient_id = p.patient_id
    ) AS total_medical_records,
    (
        SELECT COUNT(*)
        FROM prescription pr
        JOIN medical_record mr
            ON pr.record_id = mr.record_id
        WHERE mr.patient_id = p.patient_id
    ) AS total_prescriptions,
    (
        SELECT COALESCE(SUM(i.total_amount), 0)
        FROM invoice i
        WHERE i.patient_id = p.patient_id
    ) AS total_invoiced,
    (
        SELECT COALESCE(SUM(pay.amount), 0)
        FROM invoice i
        JOIN payment pay
            ON i.invoice_id = pay.invoice_id
        WHERE i.patient_id = p.patient_id
          AND pay.payment_status = 'Completed'
    ) AS total_paid
FROM patient p
ORDER BY p.patient_id;

-- 27. APPOINTMENT CONFLICT DETECTION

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

-- 28. FINAL DATA COUNTS

SELECT 'patient' AS table_name, COUNT(*) AS total_rows FROM patient
UNION ALL
SELECT 'department', COUNT(*) FROM department
UNION ALL
SELECT 'doctor', COUNT(*) FROM doctor
UNION ALL
SELECT 'appointment', COUNT(*) FROM appointment
UNION ALL
SELECT 'medical_record', COUNT(*) FROM medical_record
UNION ALL
SELECT 'prescription', COUNT(*) FROM prescription
UNION ALL
SELECT 'medicine', COUNT(*) FROM medicine
UNION ALL
SELECT 'prescription_item', COUNT(*) FROM prescription_item
UNION ALL
SELECT 'invoice', COUNT(*) FROM invoice
UNION ALL
SELECT 'payment', COUNT(*) FROM payment;


-- 29. INNER JOIN
SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    a.appointment_date,
    a.status
FROM patient p
INNER JOIN appointment a
    ON p.patient_id = a.patient_id;

-- 30. LEFT JOIN
SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    a.appointment_id,
    a.appointment_date
FROM patient p
LEFT JOIN appointment a
    ON p.patient_id = a.patient_id;

-- 31. RIGHT JOIN
SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    a.appointment_id,
    a.appointment_date
FROM appointment a
RIGHT JOIN doctor d
    ON a.doctor_id = d.doctor_id;

-- 32. MULTIPLE TABLE JOIN
SELECT
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    dep.department_name,
    a.appointment_date,
    a.appointment_time
FROM patient p
INNER JOIN appointment a
    ON p.patient_id = a.patient_id
INNER JOIN doctor d
    ON a.doctor_id = d.doctor_id
INNER JOIN department dep
    ON d.department_id = dep.department_id;

-- 33. DISTINCT
SELECT DISTINCT blood_type
FROM patient;

SELECT DISTINCT status
FROM appointment;

-- 34. IS NULL
SELECT *
FROM patient
WHERE email IS NULL;

-- 35. IS NOT NULL
SELECT *
FROM patient
WHERE email IS NOT NULL;

-- 36. EXISTS
SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name
FROM patient p
WHERE EXISTS (
    SELECT 1
    FROM medical_record mr
    WHERE mr.patient_id = p.patient_id
);

-- 37. NOT EXISTS
SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name
FROM patient p
WHERE NOT EXISTS (
    SELECT 1
    FROM appointment a
    WHERE a.patient_id = p.patient_id
);

-- 38. CASE
SELECT
    i.invoice_id,
    i.total_amount,
    COALESCE(SUM(
        CASE
            WHEN pay.payment_status = 'Completed' THEN pay.amount
            ELSE 0
        END
    ), 0) AS total_paid,
    CASE
        WHEN COALESCE(SUM(
            CASE
                WHEN pay.payment_status = 'Completed' THEN pay.amount
                ELSE 0
            END
        ), 0) = 0 THEN 'Unpaid'
        WHEN COALESCE(SUM(
            CASE
                WHEN pay.payment_status = 'Completed' THEN pay.amount
                ELSE 0
            END
        ), 0) < i.total_amount THEN 'Partially Paid'
        ELSE 'Paid'
    END AS payment_category
FROM invoice i
LEFT JOIN payment pay
    ON i.invoice_id = pay.invoice_id
GROUP BY i.invoice_id, i.total_amount;

-- 39. AGGREGATE FUNCTIONS
SELECT
    COUNT(*) AS total_payments,
    SUM(amount) AS total_payment_amount,
    AVG(amount) AS average_payment,
    MIN(amount) AS minimum_payment,
    MAX(amount) AS maximum_payment
FROM payment
WHERE payment_status = 'Completed';

-- 40. UNION
SELECT first_name, last_name, 'Patient' AS person_type
FROM patient
UNION
SELECT first_name, last_name, 'Doctor' AS person_type
FROM doctor;

-- 41. UNION ALL
SELECT first_name, last_name, 'Patient' AS person_type
FROM patient
UNION ALL
SELECT first_name, last_name, 'Doctor' AS person_type
FROM doctor;

-- 42. DATE FUNCTIONS
SELECT
    YEAR(appointment_date) AS appointment_year,
    MONTH(appointment_date) AS appointment_month,
    COUNT(*) AS total_appointments
FROM appointment
GROUP BY YEAR(appointment_date), MONTH(appointment_date)
ORDER BY appointment_year, appointment_month;

SELECT
    DATE(payment_date) AS payment_day,
    SUM(amount) AS daily_revenue
FROM payment
WHERE payment_status = 'Completed'
GROUP BY DATE(payment_date)
ORDER BY payment_day;

-- 43. STRING FUNCTIONS
SELECT
    patient_id,
    UPPER(CONCAT(first_name, ' ', last_name)) AS patient_name
FROM patient;

SELECT
    patient_id,
    CONCAT(first_name, ' ', last_name) AS patient_name,
    LENGTH(CONCAT(first_name, ' ', last_name)) AS name_length
FROM patient;
