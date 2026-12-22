USE hospital_2;

-- 1. VERIFY DATABASE TABLES

SHOW FULL TABLES IN hospital_2;

SELECT COUNT(*) AS total_tables
FROM information_schema.tables
WHERE table_schema = 'hospital_2'
  AND table_type = 'BASE TABLE';


-- 2. VERIFY ROW COUNTS IN ALL TABLES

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


-- 3. VERIFY FOREIGN KEYS

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM information_schema.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'hospital_2'
  AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;


-- 4. VERIFY VIEWS

SHOW FULL TABLES
WHERE Table_type = 'VIEW';


-- 5. VERIFY STORED PROCEDURES

SHOW PROCEDURE STATUS
WHERE Db = 'hospital_2';


-- 6. VERIFY TRIGGERS

SHOW TRIGGERS FROM hospital_2;


-- 7. VERIFY INDEXES ON PAYMENT

SHOW INDEX FROM payment;


-- 8. INSPECT PAYMENT QUERY EXECUTION PLAN

EXPLAIN
SELECT *
FROM payment
WHERE payment_status = 'Completed'
  AND payment_date >= '2026-10-01';


-- 9. INSPECT TABLE STRUCTURE
DESCRIBE patient;
DESCRIBE doctor;
DESCRIBE appointment;
DESCRIBE medicine;
DESCRIBE invoice;
DESCRIBE payment;