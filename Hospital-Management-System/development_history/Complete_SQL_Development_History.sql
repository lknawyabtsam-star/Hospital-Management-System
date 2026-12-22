
USE hospital_2;
-- PATIENT TABLE
CREATE TABLE patient(
    patient_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    gender VARCHAR(10),
    date_of_birth DATE,
    phone VARCHAR(20),
    email VARCHAR(100),
    blood_type VARCHAR(5)
);

DESCRIBE patient;
-- DEPARTMENT TABLE
CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100),
    location VARCHAR(100)
);
DESCRIBE department;
-- DOCTOR TABLE
CREATE TABLE doctor (
    doctor_id INT PRIMARY KEY,
    first_name VARCHAR(50),
    last_name VARCHAR(50),
    specialty VARCHAR(100),
    department_id INT,
    phone VARCHAR(20),
    email VARCHAR(100),

    FOREIGN KEY (department_id)
        REFERENCES department(department_id)
);
DESCRIBE doctor;

-- APPOINTMENT TABLE

CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    appointment_date DATE,
    appointment_time TIME,
    status VARCHAR(20),

    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id),

    FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id)
);


-- MEDICAL RECORD TABLE

CREATE TABLE medical_record (
    record_id INT PRIMARY KEY,
    patient_id INT,
    doctor_id INT,
    visit_date DATE,
    symptoms VARCHAR(500),
    diagnosis VARCHAR(200),
    medication VARCHAR(200),
    treatment VARCHAR(200),
    operation VARCHAR(200),
    notes VARCHAR(500),

    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id),

    FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id)
);

DESCRIBE medical_record;
DESCRIBE appointment;

SHOW TABLES;


-- =========================================================
-- 2. INSERT DEPARTMENTS
-- =========================================================

INSERT INTO department
(department_id, department_name, location)
VALUES
(1, 'Cardiology', 'Building A - Floor 2'),
(2, 'Neurology', 'Building A - Floor 3'),
(3, 'Pediatrics', 'Building B - Floor 1');


-- =========================================================
-- 3. INSERT DOCTORS
-- =========================================================

INSERT INTO doctor
(doctor_id, first_name, last_name, specialty, department_id, phone, email)
VALUES
(101, 'Ahmed', 'Hassan', 'Cardiology', 1,
 '13800138001', 'ahmed@hospital.com');

INSERT INTO doctor
(doctor_id, first_name, last_name, specialty, department_id, phone, email)
VALUES
(102, 'Sara', 'Ali', 'Neurology', 2,
 '13800138002', 'sara@hospital.com'),

(103, 'John', 'Wang', 'Pediatrics', 3,
 '13800138003', 'john@hospital.com');


-- =========================================================
-- 4. INSERT PATIENTS
-- =========================================================

INSERT INTO patient
(patient_id, first_name, last_name, gender, date_of_birth,
 phone, email, blood_type)
VALUES
(1, 'Sara', 'Benali', 'Female', '2002-05-14',
 '13800138004', 'sara.benali@email.com', 'A+');

INSERT INTO patient
(patient_id, first_name, last_name, gender, date_of_birth,
 phone, email, blood_type)
VALUES
(2, 'Youssef', 'Alaoui', 'Male', '1998-11-20',
 '13800138005', 'youssef.alaoui@email.com', 'O+'),

(3, 'Lina', 'Wang', 'Female', '2010-03-08',
 '13800138006', 'lina.wang@email.com', 'B+');


-- =========================================================
-- 5. INSERT APPOINTMENTS
-- =========================================================

INSERT INTO appointment
(appointment_id, patient_id, doctor_id,
 appointment_date, appointment_time, status)
VALUES
(1, 1, 101, '2026-10-05', '10:30:00', 'Scheduled');

INSERT INTO appointment
(appointment_id, patient_id, doctor_id,
 appointment_date, appointment_time, status)
VALUES
(2, 2, 102, '2026-10-06', '14:00:00', 'Scheduled'),

(3, 1, 101, '2026-10-20', '11:00:00', 'Scheduled');


-- =========================================================
-- 6. INSERT MEDICAL RECORDS
-- =========================================================

INSERT INTO medical_record
(record_id, patient_id, doctor_id, visit_date,
 symptoms, diagnosis, medication, treatment, operation, notes)
VALUES
(1, 1, 101, '2026-10-05',
 'Chest pain and shortness of breath',
 'Possible mild heart condition',
 'Aspirin',
 'Rest and follow-up',
 'None',
 'Patient should return for a follow-up examination');

INSERT INTO medical_record
(record_id, patient_id, doctor_id, visit_date,
 symptoms, diagnosis, medication, treatment, operation, notes)
VALUES
(2, 2, 102, '2026-10-06',
 'Headache and dizziness',
 'Migraine',
 'Ibuprofen',
 'Rest and hydration',
 'None',
 'Patient should avoid stress and return if symptoms continue'),

(3, 3, 103, '2026-10-07',
 'Fever and cough',
 'Common cold',
 'Paracetamol',
 'Rest and fluids',
 'None',
 'Monitor temperature for the next few days');


-- =========================================================
-- 7. VERIFY THE DATA
-- =========================================================

SELECT * FROM department;

SELECT * FROM doctor;

SELECT * FROM patient;

SELECT * FROM appointment;

SELECT * FROM medical_record;


-- =========================================================
-- 8. BASIC SELECT
-- =========================================================

SELECT *
FROM patient;


-- =========================================================
-- 9. WHERE
-- =========================================================

SELECT *
FROM patient
WHERE gender = 'Female';

SELECT *
FROM patient
WHERE patient_id = 2;

SELECT *
FROM patient
WHERE first_name = 'Sara';


-- =========================================================
-- 10. AND / OR
-- =========================================================

SELECT *
FROM patient
WHERE gender = 'Female'
AND blood_type = 'A+';

SELECT *
FROM patient
WHERE gender = 'Female'
OR blood_type = 'O+';


-- =========================================================
-- 11. COMPARISON OPERATORS
-- =========================================================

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


-- =========================================================
-- 12. BETWEEN
-- =========================================================

SELECT *
FROM patient
WHERE patient_id BETWEEN 1 AND 2;


-- =========================================================
-- 13. IN / NOT IN
-- =========================================================

SELECT *
FROM patient
WHERE blood_type IN ('A+', 'O+');

SELECT *
FROM patient
WHERE blood_type NOT IN ('A+', 'O+');


-- =========================================================
-- 14. LIKE
-- =========================================================

SELECT *
FROM patient
WHERE first_name LIKE 'S%';

SELECT *
FROM patient
WHERE first_name LIKE 'S_ra';


-- =========================================================
-- 15. ORDER BY
-- =========================================================

SELECT *
FROM patient
ORDER BY first_name ASC;

SELECT *
FROM patient
ORDER BY patient_id DESC;


-- =========================================================
-- 16. LIMIT
-- =========================================================

SELECT *
FROM patient
LIMIT 2;

SELECT *
FROM patient
ORDER BY patient_id DESC
LIMIT 2;


-- =========================================================
-- 17. COUNT
-- =========================================================

SELECT COUNT(*)
FROM patient;

SELECT COUNT(*)
FROM patient
WHERE gender = 'Female';


-- =========================================================
-- 18. GROUP BY
-- =========================================================

SELECT gender, COUNT(*)
FROM patient
GROUP BY gender;

SELECT department_id, COUNT(*)
FROM doctor
GROUP BY department_id;


-- =========================================================
-- 19. HAVING
-- =========================================================

SELECT department_id, COUNT(*)
FROM doctor
GROUP BY department_id
HAVING COUNT(*) > 1;


-- =========================================================
-- 20. JOIN
-- PATIENT + APPOINTMENT
-- =========================================================

SELECT
    patient.first_name,
    patient.last_name,
    appointment.appointment_date
FROM patient
JOIN appointment
    ON patient.patient_id = appointment.patient_id;


-- =========================================================
-- 21. JOIN
-- PATIENT + APPOINTMENT + DOCTOR
-- =========================================================

SELECT
    patient.first_name,
    patient.last_name,
    doctor.first_name,
    doctor.last_name,
    appointment.appointment_date
FROM patient
JOIN appointment
    ON patient.patient_id = appointment.patient_id
JOIN doctor
    ON appointment.doctor_id = doctor.doctor_id;

-- 22. JOIN
-- PATIENT + APPOINTMENT + DOCTOR + DEPARTMENT
SELECT
    patient.first_name,
    patient.last_name,
    doctor.first_name,
    doctor.last_name,
    appointment.appointment_date,
    department.department_name
FROM patient
JOIN appointment
    ON patient.patient_id = appointment.patient_id
JOIN doctor
    ON appointment.doctor_id = doctor.doctor_id
JOIN department
    ON department.department_id = doctor.department_id;
select gender, COUNT(*)
FROM patient 
group by gender;
select department_id, count(*)
from doctor
GROUP by department_id;
SELECT appointment_date , count(*)
from appointment
group by appointment_id;
SELECT appointment_date, COUNT(*)
FROM appointment
GROUP BY appointment_date;
select doctor_id , COUNT(*)
FROM appointment
GROUP BY doctor_id
HAVING COUNT(*)>1;
USE hospital_2;
SHOW DATABASES;
SHOW TABLES;
SELECT COUNT(*) AS total_patients
FROM patient;

SELECT COUNT(*) AS total_doctors
FROM doctor;

SELECT COUNT(*) AS total_departments
FROM department;

SELECT COUNT(*) AS total_appointments
FROM appointment;

SELECT COUNT(*) AS total_medical_records
FROM medical_record;
DESCRIBE patient;

DESCRIBE doctor;

DESCRIBE department;

DESCRIBE appointment;

DESCRIBE medical_record;
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'hospital_2'
AND REFERENCED_TABLE_NAME IS NOT NULL;
USE hospital_2;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE,
    COLUMN_KEY,
    EXTRA
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'hospital_2';

CREATE TABLE Prescription(
 prescription_id INT NOT NULL AUTO_INCREMENT,
 record_id INT NOT NULL,
 prescription_date DATE NOT NULL,
 status VARCHAR(20) NOT NULL default 'active',
 created_at timestamp DEFAULT current_timestamp, 
 
    PRIMARY KEY (prescription_id),

    FOREIGN KEY (record_id)
        REFERENCES medical_record(record_id)
 );
DESCRIBE Prescription;
SHOW CREATE TABLE prescription;
-- table 2 
CREATE TABLE Medicine(
 medicine_id INT NOT NULL AUTO_INCREMENT,
 medicine_name VARCHAR(100) not null,
 generic_name	VARCHAR(100)	NOT NULL,
 description	VARCHAR(500),
 strength	VARCHAR(50)	NOT NULL,
 dosage_form	VARCHAR(50)	NOT NULL,
 manufacturer	VARCHAR(100),
 unit_price	DECIMAL(10,2) NOT Null,
 reorder_level	INT	NOT NULL DEFAULT 10,	-- Minimum stock threshold
 is_active	BOOLEAN	NOT NULL DEFAULT TRUE, -- whether medicine is avail
 created_at timestamp default current_timestamp not null,
   primary key(medicine_id)
   );
ALTER TABLE medicine 
MODIFY unit_price DECIMAL (10,2) NOT NULL;
describe Medicine;
 
CREATE TABLE medicine_batch (
    batch_id INT NOT NULL AUTO_INCREMENT,
    medicine_id INT NOT NULL,
    batch_number VARCHAR(50) NOT NULL,
    expiry_date DATE NOT NULL,
    quantity_received INT NOT NULL,
    quantity_available INT NOT NULL,
    received_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (batch_id),

    CONSTRAINT fk_batch_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicine(medicine_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT uq_medicine_batch
        UNIQUE (medicine_id, batch_number),

    CONSTRAINT chk_quantity_received
        CHECK (quantity_received >= 0),

    CONSTRAINT chk_quantity_available
        CHECK (
            quantity_available >= 0
            AND quantity_available <= quantity_received
        )
);
DESCRIBE medicine_batch;
SHOW CREATE TABLE medicine_batch;

CREATE TABLE room (
room_id INT NOT NULL auto_increment,
room_number  VARCHAR(20) NOT NULL,
room_type VARCHAR(50) NOT NULL,
floor_number INT NOT NULL,
daily_rate DECIMAL(10,2) NOT NULL,
status VARCHAR(20) NOT NULL DEFAULT 'Available',
created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
  primary key(room_id),
  constraint uq_room_number
  unique(room_number),
  constraint chk_daily_rate
  check(daily_rate>=0),
  constraint chk_status
  check(status in('available','occupied', 'maintenance'))
  );
 DESCRIBE room; 
-- admissions section 
CREATE TABLE admission (
    admission_id INT NOT NULL AUTO_INCREMENT,
    patient_id INT NOT NULL,
    room_id INT NOT NULL,
    admission_date DATETIME NOT NULL,
    discharge_date DATETIME NULL,
    admission_status VARCHAR(20) NOT NULL DEFAULT 'Admitted',
    reason VARCHAR(500) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (admission_id),

    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    FOREIGN KEY (room_id)
        REFERENCES room(room_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_admission_dates
        CHECK (
            discharge_date IS NULL
            OR discharge_date >= admission_date
        ),

    CONSTRAINT chk_admission_status
        CHECK (
            admission_status IN ('Admitted', 'Discharged', 'Cancelled')
        )
);

DESCRIBE admission;

CREATE TABLE prescription_item (
    prescription_item_id INT NOT NULL AUTO_INCREMENT,
    prescription_id INT NOT NULL,
    medicine_id INT NOT NULL,
    dosage VARCHAR(50) NOT NULL,
    frequency VARCHAR(100) NOT NULL,
    duration_days INT NOT NULL,
    quantity INT NOT NULL,
    instructions VARCHAR(500) NULL,

    PRIMARY KEY (prescription_item_id),

    CONSTRAINT fk_item_prescription
        FOREIGN KEY (prescription_id)
        REFERENCES prescription(prescription_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT fk_item_medicine
        FOREIGN KEY (medicine_id)
        REFERENCES medicine(medicine_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT uq_prescription_medicine
        UNIQUE (prescription_id, medicine_id),

    CONSTRAINT chk_duration
        CHECK (duration_days > 0),

    CONSTRAINT chk_prescribed_quantity
        CHECK (quantity > 0)
);

DESCRIBE prescription_item;
CREATE TABLE invoice (
    invoice_id INT NOT NULL AUTO_INCREMENT,
    patient_id INT NOT NULL,
    invoice_date DATETIME NOT NULL,
    total_amount DECIMAL(10,2) NOT NULL,
    invoice_status VARCHAR(20) NOT NULL DEFAULT 'Unpaid',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (invoice_id),

    CONSTRAINT fk_invoice_patient
        FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_invoice_amount
        CHECK (total_amount >= 0),

    CONSTRAINT chk_invoice_status
        CHECK (
            invoice_status IN ('Unpaid', 'Partial', 'Paid', 'Cancelled')
        )
);

DESCRIBE invoice;
CREATE TABLE payment (
    payment_id INT NOT NULL AUTO_INCREMENT,
    invoice_id INT NOT NULL,
    payment_date DATETIME NOT NULL,
    amount DECIMAL(10,2) NOT NULL,
    payment_method VARCHAR(30) NOT NULL,
    payment_status VARCHAR(20) NOT NULL DEFAULT 'Completed',
    transaction_reference VARCHAR(100) NULL,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,

    PRIMARY KEY (payment_id),

    CONSTRAINT fk_payment_invoice
        FOREIGN KEY (invoice_id)
        REFERENCES invoice(invoice_id)
        ON UPDATE CASCADE
        ON DELETE RESTRICT,

    CONSTRAINT chk_payment_amount
        CHECK (amount > 0),

    CONSTRAINT chk_payment_method
        CHECK (
            payment_method IN ('Cash', 'Card', 'Bank Transfer', 'Online')
        ),

    CONSTRAINT chk_payment_status
        CHECK (
            payment_status IN ('Completed', 'Pending', 'Failed', 'Refunded')
        )
);

DESCRIBE payment;
SHOW TABLES;
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    CONSTRAINT_NAME,
    REFERENCED_TABLE_NAME,
    REFERENCED_COLUMN_NAME
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE
WHERE TABLE_SCHEMA = 'hospital_2'
AND REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY TABLE_NAME;
DESCRIBE patient;
DESCRIBE department;
DESCRIBE doctor;
DESCRIBE appointment;
DESCRIBE medical_record;
DESCRIBE prescription;
DESCRIBE medicine;
DESCRIBE prescription_item;
DESCRIBE invoice;
DESCRIBE payment;
ALTER TABLE patient
MODIFY first_name VARCHAR(50) NOT NULL,
MODIFY last_name VARCHAR(50) NOT NULL;
ALTER TABLE department
MODIFY department_name VARCHAR(100) NOT NULL,
ADD CONSTRAINT uq_department_name UNIQUE (department_name);
ALTER TABLE appointment
MODIFY patient_id INT NOT NULL,
MODIFY doctor_id INT NOT NULL,
MODIFY appointment_date DATE NOT NULL,
MODIFY appointment_time TIME NOT NULL,
MODIFY status VARCHAR(20) NOT NULL DEFAULT 'Scheduled';
ALTER TABLE medical_record
MODIFY patient_id INT NOT NULL,
MODIFY doctor_id INT NOT NULL,
MODIFY visit_date DATE NOT NULL;
ALTER TABLE prescription
MODIFY created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;
USE hospital_2;

SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE,
    COLUMN_KEY,
    COLUMN_DEFAULT,
    EXTRA
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'hospital_2'
ORDER BY TABLE_NAME, ORDINAL_POSITION;
SELECT
    COUNT(*) AS total_medicines,
    SUM(unit_price IS NULL) AS missing_prices,
    SUM(created_at IS NULL) AS missing_creation_dates
FROM medicine;

SELECT
    COUNT(*) AS total_doctors,
    SUM(first_name IS NULL) AS missing_first_names,
    SUM(last_name IS NULL) AS missing_last_names,
    SUM(department_id IS NULL) AS missing_departments
FROM doctor;
SHOW CREATE TABLE medicine;
SHOW CREATE TABLE prescription_item;
SHOW CREATE TABLE invoice;
SHOW CREATE TABLE payment;
SELECT
    COUNT(*) AS total_medicines,
    SUM(unit_price IS NULL) AS missing_prices,
    SUM(created_at IS NULL) AS missing_creation_dates
FROM medicine;
SELECT * FROM patient;
SELECT 'patient' AS table_name, COUNT(*) AS total FROM patient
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
USE hospital_2;

SHOW CREATE TABLE medicine;
SHOW CREATE TABLE prescription_item;
SHOW CREATE TABLE invoice;
SHOW CREATE TABLE payment;
SELECT
    TABLE_NAME,
    COLUMN_NAME,
    COLUMN_TYPE,
    IS_NULLABLE,
    COLUMN_DEFAULT,
    EXTRA
FROM INFORMATION_SCHEMA.COLUMNS
WHERE TABLE_SCHEMA = 'hospital_2'
AND TABLE_NAME IN (
    'medicine',
    'prescription_item',
    'invoice',
    'payment'
)
ORDER BY TABLE_NAME, ORDINAL_POSITION;
SELECT
    TABLE_NAME,
    CONSTRAINT_NAME,
    CONSTRAINT_TYPE
FROM INFORMATION_SCHEMA.TABLE_CONSTRAINTS
WHERE TABLE_SCHEMA = 'hospital_2'
AND TABLE_NAME IN (
    'medicine',
    'prescription_item',
    'invoice',
    'payment'
)
ORDER BY TABLE_NAME, CONSTRAINT_TYPE;
SELECT VERSION() AS mysql_version;
ALTER TABLE medicine
MODIFY COLUMN unit_price DECIMAL(10,2) NOT NULL,
MODIFY COLUMN created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP;
DESCRIBE medicine;
 -- inserting 
 
 USE hospital_2;

INSERT INTO medicine
(medicine_name, generic_name, description, strength,
 dosage_form, manufacturer, unit_price, reorder_level)
VALUES
('Paracetamol', 'Acetaminophen', 'Pain and fever relief',
 '500 mg', 'Tablet', 'Pharma A', 2.50, 20),

('Amoxicillin', 'Amoxicillin', 'Antibiotic',
 '500 mg', 'Capsule', 'Pharma B', 5.00, 15),

('Ibuprofen', 'Ibuprofen', 'Pain and inflammation relief',
 '200 mg', 'Tablet', 'Pharma C', 3.00, 20),

('Cetirizine', 'Cetirizine', 'Allergy relief',
 '10 mg', 'Tablet', 'Pharma D', 2.00, 10),

('Omeprazole', 'Omeprazole', 'Reduces stomach acid',
 '20 mg', 'Capsule', 'Pharma E', 4.50, 10),

('Metformin', 'Metformin', 'Blood glucose management',
 '500 mg', 'Tablet', 'Pharma F', 3.50, 20),

('Loratadine', 'Loratadine', 'Allergy relief',
 '10 mg', 'Tablet', 'Pharma G', 2.80, 10),

('Azithromycin', 'Azithromycin', 'Antibiotic',
 '250 mg', 'Tablet', 'Pharma H', 8.00, 10),

('Vitamin C', 'Ascorbic Acid', 'Vitamin supplement',
 '500 mg', 'Tablet', 'Pharma I', 1.50, 25),

('Aspirin', 'Acetylsalicylic Acid', 'Pain relief',
 '100 mg', 'Tablet', 'Pharma J', 2.20, 15),

('Losartan', 'Losartan', 'Blood pressure management',
 '50 mg', 'Tablet', 'Pharma K', 4.00, 10),

('Salbutamol', 'Albuterol', 'Bronchodilator',
 '2 mg', 'Tablet', 'Pharma L', 3.80, 10),

('Diclofenac', 'Diclofenac Sodium', 'Anti-inflammatory',
 '50 mg', 'Tablet', 'Pharma M', 3.20, 15),

('Fluconazole', 'Fluconazole', 'Antifungal medicine',
 '150 mg', 'Capsule', 'Pharma N', 6.50, 10),

('Pantoprazole', 'Pantoprazole', 'Reduces stomach acid',
 '40 mg', 'Tablet', 'Pharma O', 5.50, 10);
 SELECT medicine_id, medicine_name, generic_name,
       strength, dosage_form, unit_price
FROM medicine;
SELECT * FROM patient;
SELECT * FROM doctor;
SELECT * FROM department;
INSERT INTO patient
(patient_id, first_name, last_name, gender, date_of_birth,
 phone, email, blood_type)
VALUES
(4, 'Omar', 'Khalid', 'Male', '1995-02-11', '13800138007', 'omar.khalid@email.com', 'A+'),
(5, 'Maya', 'Chen', 'Female', '2001-07-19', '13800138008', 'maya.chen@email.com', 'O-'),
(6, 'Adam', 'Hassan', 'Male', '1987-09-23', '13800138009', 'adam.hassan@email.com', 'B+'),
(7, 'Nora', 'Zhang', 'Female', '1999-12-05', '13800138010', 'nora.zhang@email.com', 'AB+'),
(8, 'Karim', 'Saidi', 'Male', '1992-04-16', '13800138011', 'karim.saidi@email.com', 'O+'),
(9, 'Emma', 'Wilson', 'Female', '2003-08-28', '13800138012', 'emma.wilson@email.com', 'A-'),
(10, 'Daniel', 'Lee', 'Male', '1980-06-13', '13800138013', 'daniel.lee@email.com', 'B-'),
(11, 'Amina', 'Yusuf', 'Female', '1997-01-30', '13800138014', 'amina.yusuf@email.com', 'AB-'),
(12, 'Lucas', 'Martin', 'Male', '2005-03-21', '13800138015', 'lucas.martin@email.com', 'A+'),
(13, 'Hana', 'Kim', 'Female', '1994-10-09', '13800138016', 'hana.kim@email.com', 'O+'),
(14, 'Mehdi', 'Rami', 'Male', '1989-05-17', '13800138017', 'mehdi.rami@email.com', 'B+'),
(15, 'Sophia', 'Brown', 'Female', '2000-11-24', '13800138018', 'sophia.brown@email.com', 'A+'),
(16, 'Adam', 'Chen', 'Male', '1996-03-14', '13800138019', 'adam.chen@email.com', 'O-'),
(17, 'Yasmine', 'Idrissi', 'Female', '1993-07-07', '13800138020', 'yasmine.idrissi@email.com', 'AB+'),
(18, 'Ethan', 'Taylor', 'Male', '2004-02-26', '13800138021', 'ethan.taylor@email.com', 'B+'),
(19, 'Salma', 'Amrani', 'Female', '1985-12-18', '13800138022', 'salma.amrani@email.com', 'A-'),
(20, 'Noah', 'Garcia', 'Male', '1991-09-02', '13800138023', 'noah.garcia@email.com', 'O+'),
(21, 'Laila', 'Haddad', 'Female', '2002-06-22', '13800138024', 'laila.haddad@email.com', 'B-'),
(22, 'Ryan', 'Wang', 'Male', '1978-04-03', '13800138025', 'ryan.wang@email.com', 'AB+'),
(23, 'Mariam', 'Ali', 'Female', '1998-08-15', '13800138026', 'mariam.ali@email.com', 'A+'),
(24, 'Leo', 'Zhao', 'Male', '2006-01-12', '13800138027', 'leo.zhao@email.com', 'O+'),
(25, 'Aya', 'Bennani', 'Female', '1990-05-29', '13800138028', 'aya.bennani@email.com', 'B+'),
(26, 'Samuel', 'Davis', 'Male', '1983-10-20', '13800138029', 'samuel.davis@email.com', 'A-'),
(27, 'Imane', 'Fassi', 'Female', '2001-02-08', '13800138030', 'imane.fassi@email.com', 'O-'),
(28, 'Alex', 'Miller', 'Male', '1995-11-11', '13800138031', 'alex.miller@email.com', 'AB-'),
(29, 'Sara', 'Zhou', 'Female', '2007-07-25', '13800138032', 'sara.zhou@email.com', 'A+'),
(30, 'Rayan', 'El Mansouri', 'Male', '1999-04-19', '13800138033', 'rayan.mansouri@email.com', 'B+');
INSERT INTO doctor
(doctor_id, first_name, last_name, specialty,
 department_id, phone, email)
VALUES
(104, 'Fatima', 'Rahman', 'Cardiology', 1, '13800138034', 'fatima@hospital.com'),
(105, 'David', 'Miller', 'Neurology', 2, '13800138035', 'david@hospital.com'),
(106, 'Mei', 'Lin', 'Pediatrics', 3, '13800138036', 'mei@hospital.com');
SELECT COUNT(*) AS total_patients FROM patient;

SELECT COUNT(*) AS total_doctors FROM doctor;
SELECT doctor_id, first_name, last_name, specialty
FROM doctor
ORDER BY doctor_id;
INSERT INTO doctor
(doctor_id, first_name, last_name, specialty,
 department_id, phone, email)
VALUES
(104, 'Fatima', 'Rahman', 'Cardiology', 1, '13800138034', 'fatima@hospital.com'),
(105, 'David', 'Miller', 'Neurology', 2, '13800138035', 'david@hospital.com'),
(106, 'Mei', 'Lin', 'Pediatrics', 3, '13800138036', 'mei@hospital.com');
SELECT * FROM appointment
ORDER BY appointment_id;
INSERT INTO appointment
(appointment_id, patient_id, doctor_id,
 appointment_date, appointment_time, status)
VALUES
(4, 3, 103, '2026-10-21', '09:00:00', 'Completed'),
(5, 4, 104, '2026-10-22', '10:00:00', 'Completed'),
(6, 5, 105, '2026-10-23', '11:00:00', 'Completed'),
(7, 6, 106, '2026-10-24', '14:00:00', 'Completed'),
(8, 7, 101, '2026-10-25', '15:00:00', 'Completed'),
(9, 8, 102, '2026-10-26', '09:30:00', 'Completed'),
(10, 9, 103, '2026-10-27', '10:30:00', 'Completed'),
(11, 10, 104, '2026-10-28', '11:30:00', 'Completed'),
(12, 11, 105, '2026-10-29', '13:00:00', 'Completed'),
(13, 12, 106, '2026-10-30', '14:30:00', 'Completed'),
(14, 13, 101, '2026-11-01', '09:00:00', 'Completed'),
(15, 14, 102, '2026-11-02', '10:00:00', 'Completed'),
(16, 15, 103, '2026-11-03', '11:00:00', 'Completed'),
(17, 16, 104, '2026-11-04', '13:30:00', 'Completed'),
(18, 17, 105, '2026-11-05', '14:00:00', 'Completed'),
(19, 18, 106, '2026-11-06', '15:00:00', 'Completed'),
(20, 19, 101, '2026-11-07', '09:30:00', 'Completed'),
(21, 20, 102, '2026-11-08', '10:30:00', 'Completed'),
(22, 21, 103, '2026-11-09', '11:30:00', 'Completed'),
(23, 22, 104, '2026-11-10', '13:00:00', 'Completed'),
(24, 23, 105, '2026-11-11', '14:30:00', 'Completed'),
(25, 24, 106, '2026-11-12', '15:30:00', 'Completed'),
(26, 25, 101, '2026-11-13', '09:00:00', 'Completed'),
(27, 26, 102, '2026-11-14', '10:00:00', 'Completed'),
(28, 27, 103, '2026-11-15', '11:00:00', 'Completed'),
(29, 28, 104, '2026-11-16', '13:00:00', 'Completed'),
(30, 29, 105, '2026-11-17', '14:00:00', 'Completed'),
(31, 30, 106, '2026-11-18', '15:00:00', 'Completed'),
(32, 1, 102, '2026-12-09', '09:00:00', 'Scheduled'),
(33, 2, 103, '2026-12-10', '10:00:00', 'Scheduled'),
(34, 3, 104, '2026-12-11', '11:00:00', 'Scheduled'),
(35, 4, 105, '2026-12-12', '13:00:00', 'Scheduled'),
(36, 5, 106, '2026-12-13', '14:00:00', 'Scheduled'),
(37, 6, 101, '2026-12-14', '15:00:00', 'Scheduled'),
(38, 7, 102, '2026-12-15', '09:30:00', 'Scheduled'),
(39, 8, 103, '2026-12-16', '10:30:00', 'Cancelled'),
(40, 9, 104, '2026-12-17', '11:30:00', 'Cancelled');
SELECT * FROM medical_record
ORDER BY record_id;
INSERT INTO medical_record
(record_id, patient_id, doctor_id, visit_date,
 symptoms, diagnosis, medication, treatment, operation, notes)
VALUES
(4, 3, 103, '2026-10-21', 'Persistent cough and fever',
 'Upper respiratory infection', 'Paracetamol',
 'Rest and hydration', 'None', 'Follow-up if symptoms persist'),

(5, 4, 104, '2026-10-22', 'Chest discomfort',
 'Mild hypertension', 'Losartan',
 'Blood pressure monitoring', 'None', 'Regular blood pressure checks'),

(6, 5, 105, '2026-10-23', 'Frequent headaches',
 'Migraine', 'Ibuprofen',
 'Rest and symptom monitoring', 'None', 'Avoid known headache triggers'),

(7, 6, 106, '2026-10-24', 'Sore throat and fever',
 'Pharyngitis', 'Paracetamol',
 'Rest and fluids', 'None', 'Monitor temperature'),

(8, 7, 101, '2026-10-25', 'Fatigue and dizziness',
 'Anemia suspected', 'None',
 'Blood tests recommended', 'None', 'Return with laboratory results'),

(9, 8, 102, '2026-10-26', 'Seasonal sneezing',
 'Allergic rhinitis', 'Cetirizine',
 'Allergy management', 'None', 'Avoid suspected allergens'),

(10, 9, 103, '2026-10-27', 'Stomach discomfort',
 'Gastric irritation', 'Omeprazole',
 'Dietary advice', 'None', 'Follow-up if symptoms continue'),

(11, 10, 104, '2026-10-28', 'Joint pain',
 'Joint inflammation', 'Ibuprofen',
 'Symptom management', 'None', 'Review pain level at follow-up'),

(12, 11, 105, '2026-10-29', 'Nasal congestion',
 'Common cold', 'Paracetamol',
 'Rest and fluids', 'None', 'Monitor symptoms'),

(13, 12, 106, '2026-10-30', 'Abdominal discomfort',
 'Gastric irritation', 'Omeprazole',
 'Dietary recommendations', 'None', 'Return if pain worsens'),

(14, 13, 101, '2026-11-01', 'High blood pressure',
 'Hypertension', 'Losartan',
 'Blood pressure monitoring', 'None', 'Schedule regular checks'),

(15, 14, 102, '2026-11-02', 'Headache and nausea',
 'Migraine', 'Ibuprofen',
 'Rest and hydration', 'None', 'Monitor headache frequency'),

(16, 15, 103, '2026-11-03', 'Fever and sore throat',
 'Upper respiratory infection', 'Paracetamol',
 'Rest and fluids', 'None', 'Follow-up if fever persists'),

(17, 16, 104, '2026-11-04', 'Muscle pain',
 'Muscle inflammation', 'Diclofenac',
 'Rest and symptom management', 'None', 'Avoid strenuous activity'),

(18, 17, 105, '2026-11-05', 'Allergic skin reaction',
 'Allergic reaction', 'Cetirizine',
 'Allergy management', 'None', 'Monitor skin condition'),

(19, 18, 106, '2026-11-06', 'Persistent cough',
 'Respiratory irritation', 'None',
 'Clinical observation', 'None', 'Return if symptoms worsen'),

(20, 19, 101, '2026-11-07', 'Fatigue and weakness',
 'Possible nutritional deficiency', 'Vitamin C',
 'Dietary advice', 'None', 'Further evaluation recommended'),

(21, 20, 102, '2026-11-08', 'Dizziness',
 'Migraine', 'Ibuprofen',
 'Rest and hydration', 'None', 'Follow-up recommended'),

(22, 21, 103, '2026-11-09', 'Fever and cough',
 'Common cold', 'Paracetamol',
 'Rest and fluids', 'None', 'Monitor temperature'),

(23, 22, 104, '2026-11-10', 'Joint discomfort',
 'Joint inflammation', 'Diclofenac',
 'Symptom management', 'None', 'Review at next visit'),

(24, 23, 105, '2026-11-11', 'Stomach acidity',
 'Acid reflux symptoms', 'Pantoprazole',
 'Dietary recommendations', 'None', 'Follow-up if symptoms persist'),

(25, 24, 106, '2026-11-12', 'Seasonal allergies',
 'Allergic rhinitis', 'Loratadine',
 'Allergy management', 'None', 'Avoid suspected allergens'),

(26, 25, 101, '2026-11-13', 'Headache',
 'Tension headache', 'Paracetamol',
 'Rest and hydration', 'None', 'Monitor symptoms'),

(27, 26, 102, '2026-11-14', 'Stomach discomfort',
 'Gastric irritation', 'Omeprazole',
 'Dietary advice', 'None', 'Follow-up if symptoms continue'),

(28, 27, 103, '2026-11-15', 'Fever',
 'Common cold', 'Paracetamol',
 'Rest and fluids', 'None', 'Monitor temperature'),

(29, 28, 104, '2026-11-16', 'Muscle and joint pain',
 'Muscle inflammation', 'Ibuprofen',
 'Rest and symptom management', 'None', 'Follow-up recommended'),

(30, 29, 105, '2026-11-17', 'Skin itching',
 'Allergic reaction', 'Cetirizine',
 'Allergy management', 'None', 'Monitor skin condition');
 DESCRIBE prescription;
 INSERT INTO prescription
(record_id, prescription_date, status)
VALUES
(4, '2026-10-21', 'active'),
(5, '2026-10-22', 'active'),
(6, '2026-10-23', 'active'),
(7, '2026-10-24', 'active'),
(9, '2026-10-26', 'active'),
(10, '2026-10-27', 'active'),
(11, '2026-10-28', 'active'),
(12, '2026-10-29', 'active'),
(13, '2026-10-30', 'active'),
(14, '2026-11-01', 'active'),
(15, '2026-11-02', 'active'),
(16, '2026-11-03', 'active'),
(17, '2026-11-04', 'active'),
(18, '2026-11-05', 'active'),
(20, '2026-11-07', 'active'),
(21, '2026-11-08', 'active'),
(22, '2026-11-09', 'active'),
(23, '2026-11-10', 'active'),
(24, '2026-11-11', 'active'),
(25, '2026-11-12', 'active');
SELECT * FROM prescription
ORDER BY prescription_id;
DELETE FROM prescription
WHERE prescription_id BETWEEN 21 AND 40;
SELECT COUNT(*) AS total_prescriptions
FROM prescription;
DESCRIBE prescription_item;
INSERT INTO prescription_item
(prescription_id, medicine_id, dosage, frequency,
 duration_days, quantity, instructions)
VALUES
(1, 1, '500 mg', 'Twice daily', 5, 10, 'Take after meals'),
(2, 11, '50 mg', 'Once daily', 30, 30, 'Monitor blood pressure'),
(3, 3, '200 mg', 'As needed, up to twice daily', 3, 6, 'Take with food'),
(4, 1, '500 mg', 'Twice daily', 5, 10, 'Take after meals'),
(5, 4, '10 mg', 'Once daily', 7, 7, 'Take in the evening'),
(6, 5, '20 mg', 'Once daily', 14, 14, 'Take before breakfast'),
(7, 3, '200 mg', 'Twice daily', 5, 10, 'Take with food'),
(8, 1, '500 mg', 'Twice daily', 5, 10, 'Take after meals'),
(9, 5, '20 mg', 'Once daily', 7, 7, 'Take before breakfast'),
(10, 11, '50 mg', 'Once daily', 30, 30, 'Monitor blood pressure'),
(11, 3, '200 mg', 'As needed, up to twice daily', 3, 6, 'Take with food'),
(12, 1, '500 mg', 'Twice daily', 5, 10, 'Take after meals'),
(13, 13, '50 mg', 'Twice daily', 5, 10, 'Take with food'),
(14, 4, '10 mg', 'Once daily', 7, 7, 'Take in the evening'),
(15, 9, '500 mg', 'Once daily', 10, 10, 'Take after meals'),
(16, 3, '200 mg', 'Twice daily', 3, 6, 'Take with food'),
(17, 1, '500 mg', 'Twice daily', 5, 10, 'Take after meals'),
(18, 13, '50 mg', 'Twice daily', 5, 10, 'Take with food'),
(19, 15, '40 mg', 'Once daily', 14, 14, 'Take before breakfast'),
(20, 7, '10 mg', 'Once daily', 7, 7, 'Take in the evening'),
(1, 9, '500 mg', 'Once daily', 10, 10, 'Additional medicine entry'),
(3, 9, '500 mg', 'Once daily', 10, 10, 'Additional medicine entry'),
(5, 1, '500 mg', 'Twice daily', 5, 10, 'Additional medicine entry'),
(10, 9, '500 mg', 'Once daily', 10, 10, 'Additional medicine entry'),
(15, 1, '500 mg', 'Twice daily', 5, 10, 'Additional medicine entry');
SELECT COUNT(*) AS total_prescription_items
FROM prescription_item;
SELECT
    pi.prescription_item_id,
    pi.prescription_id,
    m.medicine_name,
    pi.dosage,
    pi.frequency,
    pi.duration_days,
    pi.quantity
FROM prescription_item pi
JOIN medicine m
    ON pi.medicine_id = m.medicine_id
ORDER BY pi.prescription_id;
DESCRIBE invoice;
INSERT INTO invoice
(patient_id, invoice_date, total_amount, invoice_status)
VALUES
(1,  '2026-10-05 11:30:00', 250.00, 'Paid'),
(2,  '2026-10-06 15:00:00', 180.00, 'Paid'),
(3,  '2026-10-07 10:00:00', 120.00, 'Paid'),
(4,  '2026-10-22 11:00:00', 350.00, 'Partial'),
(5,  '2026-10-23 12:00:00', 200.00, 'Paid'),
(6,  '2026-10-24 15:00:00', 150.00, 'Unpaid'),
(7,  '2026-10-25 16:00:00', 300.00, 'Paid'),
(8,  '2026-10-26 10:30:00', 220.00, 'Paid'),
(9,  '2026-10-27 11:30:00', 175.00, 'Partial'),
(10, '2026-10-28 12:30:00', 400.00, 'Paid'),
(11, '2026-10-29 14:00:00', 160.00, 'Unpaid'),
(12, '2026-10-30 15:00:00', 280.00, 'Paid'),
(13, '2026-11-01 10:00:00', 320.00, 'Paid'),
(14, '2026-11-02 11:00:00', 190.00, 'Partial'),
(15, '2026-11-03 12:00:00', 240.00, 'Paid'),
(16, '2026-11-04 14:00:00', 450.00, 'Unpaid'),
(17, '2026-11-05 15:00:00', 210.00, 'Paid'),
(18, '2026-11-06 16:00:00', 130.00, 'Paid'),
(19, '2026-11-07 10:30:00', 270.00, 'Partial'),
(20, '2026-11-08 11:30:00', 360.00, 'Paid'),
(21, '2026-11-09 12:30:00', 150.00, 'Unpaid'),
(22, '2026-11-10 14:00:00', 290.00, 'Paid'),
(23, '2026-11-11 15:30:00', 500.00, 'Partial'),
(24, '2026-11-12 16:00:00', 180.00, 'Paid'),
(25, '2026-11-13 10:00:00', 330.00, 'Unpaid');
SELECT
    invoice_id,
    patient_id,
    total_amount,
    invoice_status
FROM invoice
ORDER BY invoice_id;
DELETE FROM invoice
WHERE invoice_id BETWEEN 26 AND 50;
DESCRIBE payment;
INSERT INTO payment
(invoice_id, payment_date, amount, payment_method,
 payment_status, transaction_reference)
VALUES
(1,  '2026-10-05 12:00:00', 250.00, 'Cash', 'Completed', 'TXN-1001'),
(2,  '2026-10-06 16:00:00', 180.00, 'Card', 'Completed', 'TXN-1002'),
(3,  '2026-10-07 11:00:00', 120.00, 'Online', 'Completed', 'TXN-1003'),
(4,  '2026-10-22 12:00:00', 150.00, 'Card', 'Completed', 'TXN-1004'),
(5,  '2026-10-23 13:00:00', 200.00, 'Cash', 'Completed', 'TXN-1005'),
(7,  '2026-10-25 17:00:00', 300.00, 'Online', 'Completed', 'TXN-1007'),
(8,  '2026-10-26 11:30:00', 220.00, 'Card', 'Completed', 'TXN-1008'),
(9,  '2026-10-27 12:30:00', 75.00, 'Cash', 'Completed', 'TXN-1009'),
(10, '2026-10-28 13:30:00', 400.00, 'Bank Transfer', 'Completed', 'TXN-1010'),
(12, '2026-10-30 16:00:00', 280.00, 'Online', 'Completed', 'TXN-1012'),
(13, '2026-11-01 11:00:00', 320.00, 'Card', 'Completed', 'TXN-1013'),
(14, '2026-11-02 12:00:00', 90.00, 'Cash', 'Completed', 'TXN-1014'),
(15, '2026-11-03 13:00:00', 240.00, 'Online', 'Completed', 'TXN-1015'),
(17, '2026-11-05 16:00:00', 210.00, 'Card', 'Completed', 'TXN-1017'),
(18, '2026-11-06 17:00:00', 130.00, 'Cash', 'Completed', 'TXN-1018'),
(19, '2026-11-07 11:30:00', 100.00, 'Card', 'Completed', 'TXN-1019'),
(20, '2026-11-08 12:30:00', 360.00, 'Online', 'Completed', 'TXN-1020'),
(22, '2026-11-10 15:00:00', 290.00, 'Bank Transfer', 'Completed', 'TXN-1022'),
(23, '2026-11-11 16:30:00', 200.00, 'Card', 'Completed', 'TXN-1023'),
(24, '2026-11-12 17:00:00', 180.00, 'Cash', 'Completed', 'TXN-1024');
SELECT
    invoice_id,
    COUNT(*) AS payment_count,
    SUM(amount) AS total_paid
FROM payment
WHERE payment_status = 'Completed'
GROUP BY invoice_id
ORDER BY invoice_id;
DELETE FROM payment
WHERE payment_id BETWEEN 21 AND 40;
SELECT
    i.invoice_id,
    i.total_amount,
    COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Completed'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS total_paid,
    i.invoice_status,
    CASE
        WHEN COALESCE(SUM(
            CASE WHEN p.payment_status = 'Completed'
                 THEN p.amount ELSE 0 END
        ), 0) = 0 THEN 'Unpaid'
        WHEN COALESCE(SUM(
            CASE WHEN p.payment_status = 'Completed'
                 THEN p.amount ELSE 0 END
        ), 0) < i.total_amount THEN 'Partial'
        ELSE 'Paid'
    END AS calculated_status
FROM invoice i
LEFT JOIN payment p
    ON i.invoice_id = p.invoice_id
GROUP BY
    i.invoice_id,
    i.total_amount,
    i.invoice_status
ORDER BY i.invoice_id;
-- advanced sql

SELECT
    a.appointment_id,
    p.patient_name,
    d.doctor_name,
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
DESCRIBE patient;
SELECT
    a.appointment_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    d.doctor_name,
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
DESCRIBE doctor;
DESCRIBE department;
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
--  doctors have handled more than 6 appointments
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
-- patients have an invoice higher than the average invoice amount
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
-- How much revenue has each doctor generated through the invoices of their patients?
WITH PatientPayments AS (
    SELECT
        i.patient_id,
        SUM(p.amount) AS total_paid
    FROM invoice i
    JOIN payment p
        ON i.invoice_id = p.invoice_id
    WHERE p.payment_status = 'Completed'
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

-- create the view 1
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
    -- 1st query 
    SELECT *
FROM v_appointment_details
ORDER BY appointment_date;
-- Create a financial summary view 2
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
 -- 1st query 
 SELECT *
FROM v_invoice_summary
ORDER BY invoice_id;


DELIMITER //

CREATE PROCEDURE GetPatientMedicalHistory(
    IN p_patient_id INT
)
BEGIN
    SELECT
        mr.record_id,
        CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
        CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
        mr.visit_date,
        mr.symptoms,
        mr.diagnosis,
        mr.medication,
        mr.treatment,
        mr.operation,
        mr.notes
    FROM medical_record mr
    JOIN patient p
        ON mr.patient_id = p.patient_id
        
    JOIN doctor d
        ON mr.doctor_id = d.doctor_id
    WHERE mr.patient_id = p_patient_id
    ORDER BY mr.visit_date DESC;
END //

DELIMITER ;
CALL GetPatientMedicalHistory(2);

--  retrieve all invoices and payment details for a particular patient
DELIMITER //

CREATE PROCEDURE GetPatientInvoices(
    IN p_patient_id INT
)
BEGIN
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
    WHERE i.patient_id = p_patient_id
    GROUP BY
        i.invoice_id,
        p.first_name,
        p.last_name,
        i.invoice_date,
        i.total_amount,
        i.invoice_status
    ORDER BY i.invoice_date DESC;
END //
DELIMITER ;
CALL GetPatientInvoices(4);
-- trigger

USE hospital_2;

--  1. TRIGGER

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


-- 2. CURSOR: DISPLAY ALL PATIENTS

DROP PROCEDURE IF EXISTS DisplayAllPatients;

DELIMITER //

CREATE PROCEDURE DisplayAllPatients()
BEGIN
    DECLARE finished INT DEFAULT 0;
    DECLARE v_patient_id INT;
    DECLARE v_patient_name VARCHAR(101);

    DECLARE patient_cursor CURSOR FOR
        SELECT patient_id,
               CONCAT(first_name, ' ', last_name)
        FROM patient
        ORDER BY patient_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET finished = 1;

    OPEN patient_cursor;

    patient_loop: LOOP

        FETCH patient_cursor
        INTO v_patient_id, v_patient_name;

        IF finished = 1 THEN
            LEAVE patient_loop;
        END IF;

        SELECT
            v_patient_id AS patient_id,
            v_patient_name AS patient_name;

    END LOOP;

    CLOSE patient_cursor;
END //

DELIMITER ;



-- 3. STORED PROCEDURE: DISPLAY INVOICE SUMMARY
-- 

DROP PROCEDURE IF EXISTS DisplayInvoiceSummary;

DELIMITER //

CREATE PROCEDURE DisplayInvoiceSummary()
BEGIN
    SELECT
        i.invoice_id,
        i.total_amount,

        COALESCE(
            SUM(
                CASE
                    WHEN pay.payment_status = 'Completed'
                    THEN pay.amount
                    ELSE 0
                END
            ), 0
        ) AS total_paid,

        i.total_amount -
        COALESCE(
            SUM(
                CASE
                    WHEN pay.payment_status = 'Completed'
                    THEN pay.amount
                    ELSE 0
                END
            ), 0
        ) AS remaining_balance

    FROM invoice i

    LEFT JOIN payment pay
        ON i.invoice_id = pay.invoice_id

    GROUP BY
        i.invoice_id,
        i.total_amount

    ORDER BY i.invoice_id;
END //

DELIMITER ;


--  CTE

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


-- 5. INDEX: PAYMENT STATUS AND DATE
-- ALREADY CREATED IN YOUR DATABASE
-- 

-- CREATE INDEX idx_payment_status_date
-- ON payment(payment_status, payment_date);

SHOW INDEX FROM payment;


-- 6. EXPLAIN: PAYMENT QUERY PERFORMANCE
-- 

EXPLAIN
SELECT
    payment_date,
    amount

FROM payment

WHERE payment_status = 'Completed'

ORDER BY payment_date;


-- 7. PHARMACY: PRESCRIPTION AND MEDICINE USAGE

SELECT
    m.medicine_id,
    m.medicine_name,
    m.generic_name,

    COUNT(DISTINCT pi.prescription_id)
        AS prescription_count,

    SUM(pi.quantity)
        AS total_quantity_prescribed,

    m.unit_price,

    SUM(pi.quantity * m.unit_price)
        AS estimated_medicine_value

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


-- 8. PHARMACY: MEDICINE INVENTORY REPORT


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


-- 9. PHARMACY: LOW-STOCK MONITORING REPORT


SELECT
    medicine_id,
    medicine_name,
    stock_quantity,
    reorder_level,

    reorder_level - stock_quantity AS units_needed,

    CASE
        WHEN stock_quantity = 0 THEN 'OUT OF STOCK'
        ELSE 'LOW STOCK'
    END AS stock_status

FROM medicine

WHERE stock_quantity <= reorder_level
  AND is_active = 1

ORDER BY stock_quantity ASC;


-- 10. PATIENT OVERVIEW REPORT


WITH
AppointmentSummary AS (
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
        i.patient_id,
        SUM(i.total_amount) AS total_invoiced
    FROM invoice i
    GROUP BY i.patient_id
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

    COALESCE(m.total_medical_records, 0)
        AS total_medical_records,

    COALESCE(pr.total_prescriptions, 0)
        AS total_prescriptions,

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


-- 11. APPOINTMENT CONFLICT DETECTION


SELECT
    a.doctor_id,

    CONCAT(d.first_name, ' ', d.last_name)
        AS doctor_name,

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

-- 12. TEST STORED PROCEDURES

CALL DisplayAllPatients();

CALL DisplayInvoiceSummary();

-- Existing procedures from earlier project work:
CALL GetPatientMedicalHistory(2);

CALL GetPatientInvoices(4);


SELECT COUNT(*) AS total_tables

FROM information_schema.tables

WHERE table_schema = 'hospital_2'
  AND table_type = 'BASE TABLE';


-- .finAL VERIFICATION: FOREIGN KEYS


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

-- 15. FINAL VERIFICATION: VIEWS

SHOW FULL TABLES
WHERE Table_type = 'VIEW';


-- 16. FINAL VERIFICATION: STORED PROCEDURES


SHOW PROCEDURE STATUS
WHERE Db = 'hospital_2';



SHOW TRIGGERS FROM hospital_2;


SHOW INDEX FROM payment;



SELECT 'patient' AS table_name, COUNT(*) AS total_rows
FROM patient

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

SHOW FULL TABLES IN hospital_2;
SHOW PROCEDURE STATUS
WHERE Db = 'hospital_2';

SHOW TRIGGERS FROM hospital_2;
SHOW INDEX FROM payment;
EXPLAIN
SELECT *
FROM payment
WHERE payment_status = 'Completed'
AND payment_date >= '2026-10-01';

SHOW PROCEDURE STATUS
WHERE Db = 'hospital_2'
  AND Name = 'DisplayAllPatients';
  
  DECLARE invoice_cursor CURSOR FOR
    SELECT invoice_id, total_amount
    FROM invoice
    ORDER BY invoice_id;
    SHOW CREATE PROCEDURE DisplayInvoiceSummary;
    USE hospital_2;

DESCRIBE medicine;

SELECT
    medicine_id,
    medicine_name,
    stock_quantity,
    reorder_level,
    CASE
        WHEN stock_quantity <= reorder_level THEN 'LOW STOCK'
        ELSE 'AVAILABLE'
    END AS stock_status
FROM medicine
ORDER BY medicine_id;
SELECT
    medicine_id,
    medicine_name,
    stock_quantity,
    reorder_level,
    GREATEST(reorder_level - stock_quantity, 0)
        AS units_needed,
    CASE
        WHEN stock_quantity <= reorder_level
        THEN 'LOW STOCK'
        ELSE 'AVAILABLE'
    END AS stock_status
FROM medicine
ORDER BY stock_status, medicine_name;

CALL GetPatientMedicalHistory(2);

USE hospital_2;

DROP PROCEDURE IF EXISTS DisplayAllPatients;

DELIMITER //

CREATE PROCEDURE DisplayAllPatients()
BEGIN
    DECLARE finished INT DEFAULT 0;
    DECLARE v_patient_id INT;
    DECLARE v_patient_name VARCHAR(101);

    DECLARE patient_cursor CURSOR FOR
        SELECT patient_id,
               CONCAT(first_name, ' ', last_name)
        FROM patient
        ORDER BY patient_id;

    DECLARE CONTINUE HANDLER FOR NOT FOUND
        SET finished = 1;

    OPEN patient_cursor;

    patient_loop: LOOP

        FETCH patient_cursor
        INTO v_patient_id, v_patient_name;

        IF finished = 1 THEN
            LEAVE patient_loop;
        END IF;

        SELECT
            v_patient_id AS patient_id,
            v_patient_name AS patient_name;

    END LOOP;

    CLOSE patient_cursor;
END //

DELIMITER ;
USE hospital_2;

CALL DisplayAllPatients();
SELECT COUNT(*) AS total_invoices
FROM invoice
WHERE patient_id = 4;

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
JOIN patient p ON i.patient_id = p.patient_id
LEFT JOIN payment pay ON i.invoice_id = pay.invoice_id
WHERE i.patient_id = 4
GROUP BY
    i.invoice_id, p.first_name, p.last_name,
    i.total_amount, i.invoice_status
ORDER BY i.invoice_id;

-- left join 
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
    i.total_amount,
    i.invoice_status
ORDER BY i.invoice_id;



-- with clause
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

-- derived table 
SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    patient_invoice_totals.total_invoiced
FROM patient p
JOIN (
    SELECT
        patient_id,
        SUM(total_amount) AS total_invoiced
    FROM invoice
    GROUP BY patient_id
) AS patient_invoice_totals
    ON p.patient_id = patient_invoice_totals.patient_id
WHERE patient_invoice_totals.total_invoiced > 300
ORDER BY patient_invoice_totals.total_invoiced DESC;


SELECT
    p.patient_id,
    CONCAT(p.first_name, ' ', p.last_name) AS patient_name,
    patient_invoice_totals.total_invoiced
FROM patient p
JOIN (
    SELECT
        patient_id,
        SUM(total_amount) AS total_invoiced
    FROM invoice
    GROUP BY patient_id
) AS patient_invoice_totals
    ON p.patient_id = patient_invoice_totals.patient_id
WHERE patient_invoice_totals.total_invoiced > 300
ORDER BY patient_invoice_totals.total_invoiced DESC;


SHOW TABLES;
SELECT
    COUNT(*) AS total_tables
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'hospital_2'
AND TABLE_TYPE = 'BASE TABLE';

SELECT VERSION() AS mysql_version;

SELECT
    k.TABLE_NAME,
    k.COLUMN_NAME,
    k.CONSTRAINT_NAME,
    k.REFERENCED_TABLE_NAME,
    k.REFERENCED_COLUMN_NAME,
    r.UPDATE_RULE,
    r.DELETE_RULE
FROM INFORMATION_SCHEMA.KEY_COLUMN_USAGE k
JOIN INFORMATION_SCHEMA.REFERENTIAL_CONSTRAINTS r
    ON k.CONSTRAINT_NAME = r.CONSTRAINT_NAME
    AND k.CONSTRAINT_SCHEMA = r.CONSTRAINT_SCHEMA
WHERE k.TABLE_SCHEMA = 'hospital_2'
    AND k.REFERENCED_TABLE_NAME IS NOT NULL
ORDER BY k.TABLE_NAME, k.COLUMN_NAME;

SELECT
    d.doctor_id,
    CONCAT(d.first_name, ' ', d.last_name) AS doctor_name,
    COUNT(a.appointment_id) AS total_appointments,
    RANK() OVER (
        ORDER BY COUNT(a.appointment_id) DESC
    ) AS workload_rank
FROM doctor d
LEFT JOIN appointment a
    ON d.doctor_id = a.doctor_id
GROUP BY
    d.doctor_id,
    d.first_name,
    d.last_name
ORDER BY workload_rank;
-- rank 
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

USE hospital_2;

SELECT
    TABLE_NAME,
    ENGINE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'hospital_2'
AND TABLE_NAME IN ('invoice', 'payment');

SELECT
    i.invoice_id,
    i.total_amount,
    COALESCE(SUM(
        CASE
            WHEN p.payment_status = 'Completed'
            THEN p.amount
            ELSE 0
        END
    ), 0) AS total_paid,
    i.invoice_status
FROM invoice i
LEFT JOIN payment p
    ON i.invoice_id = p.invoice_id
WHERE i.invoice_id = 4
GROUP BY
    i.invoice_id,
    i.total_amount,
    i.invoice_status;
    
    SELECT
    TABLE_NAME,
    ENGINE
FROM INFORMATION_SCHEMA.TABLES
WHERE TABLE_SCHEMA = 'hospital_2'
AND TABLE_NAME IN ('invoice', 'payment');

USE hospital_2;

START TRANSACTION;

INSERT INTO payment (
    invoice_id,
    payment_date,
    amount,
    payment_method,
    payment_status,
    transaction_reference
)
VALUES (
    4,
    NOW(),
    200.00,
    'Cash',
    'Completed',
    'ROLLBACK-TEST-INV4'
);

SELECT
    invoice_id,
    total_amount,
    total_paid,
    remaining_balance,
    invoice_status
FROM v_invoice_summary
WHERE invoice_id = 4;


START TRANSACTION;

INSERT INTO payment (
    invoice_id,
    payment_date,
    amount,
    payment_method,
    payment_status,
    transaction_reference
)
VALUES (
    4,
    NOW(),
    200.00,
    'Cash',
    'Completed',
    'ROLLBACK-TEST-INV4'
);
SELECT
    invoice_id,
    total_amount,
    total_paid,
    remaining_balance,
    invoice_status
FROM v_invoice_summary
WHERE invoice_id = 4;

SELECT *
FROM payment
WHERE transaction_reference = 'ROLLBACK-TEST-INV4';
SHOW CREATE TABLE payment;
DESCRIBE payment;
SHOW CREATE TRIGGER trg_update_invoice_after_payment;
SELECT ACTION_STATEMENT
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment';
SELECT
    SUBSTRING(ACTION_STATEMENT, 1, 500) AS trigger_part_1,
    SUBSTRING(ACTION_STATEMENT, 501, 500) AS trigger_part_2,
    SUBSTRING(ACTION_STATEMENT, 1001, 500) AS trigger_part_3,
    CHAR_LENGTH(ACTION_STATEMENT) AS total_characters
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment';

SELECT 1 AS part_number,
       SUBSTRING(ACTION_STATEMENT, 1, 150) AS trigger_code
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment'

UNION ALL

SELECT 2, SUBSTRING(ACTION_STATEMENT, 151, 150)
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment'

UNION ALL

SELECT 3, SUBSTRING(ACTION_STATEMENT, 301, 150)
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment'

UNION ALL

SELECT 4, SUBSTRING(ACTION_STATEMENT, 451, 150)
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment';

SELECT SUBSTRING(ACTION_STATEMENT, 1, 200) AS trigger_code
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment';

SELECT SUBSTRING(ACTION_STATEMENT, 201, 200) AS trigger_code
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment';

SELECT SUBSTRING(ACTION_STATEMENT, 401, 200) AS trigger_code
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment';
SELECT ACTION_STATEMENT
FROM INFORMATION_SCHEMA.TRIGGERS
WHERE TRIGGER_SCHEMA = 'hospital_2'
AND TRIGGER_NAME = 'trg_update_invoice_after_payment';
START TRANSACTION;

INSERT INTO payment (
    invoice_id,
    payment_date,
    amount,
    payment_method,
    payment_status,
    transaction_reference
)
VALUES (
    4,
    NOW(),
    200.00,
    'Cash',
    'Completed',
    'ROLLBACK-TEST-INV4'
);
SELECT
    invoice_id,
    total_amount,
    total_paid,
    remaining_balance,
    invoice_status
FROM v_invoice_summary
WHERE invoice_id = 4;
ROLLBACK;
SELECT *
FROM v_invoice_summary
WHERE invoice_id = 4;

SELECT *
FROM payment
WHERE transaction_reference = 'ROLLBACK-TEST-INV4';
USE hospital_2;

START TRANSACTION;

DELETE FROM payment
WHERE invoice_id = 4
AND transaction_reference = 'ROLLBACK-TEST-INV4';

UPDATE invoice
SET invoice_status = (
    SELECT CASE
        WHEN paid_amount = 0 THEN 'Unpaid'
        WHEN paid_amount >= invoice.total_amount THEN 'Paid'
        ELSE 'Partial'
    END
    FROM (
        SELECT COALESCE(SUM(amount), 0) AS paid_amount
        FROM payment
        WHERE invoice_id = 4
        AND payment_status = 'Completed'
    ) AS payment_totals
)
WHERE invoice_id = 4;

SELECT *
FROM v_invoice_summary
WHERE invoice_id = 4;
SELECT
    payment_id,
    invoice_id,
    amount,
    transaction_reference
FROM payment
WHERE transaction_reference = 'ROLLBACK-TEST-INV4';
START TRANSACTION;

DELETE FROM payment
WHERE invoice_id = 4
AND transaction_reference = 'ROLLBACK-TEST-INV4';
UPDATE invoice
SET invoice_status = (
    SELECT CASE
        WHEN paid_amount = 0 THEN 'Unpaid'
        WHEN paid_amount >= 350 THEN 'Paid'
        ELSE 'Partial'
    END
    FROM (
        SELECT COALESCE(SUM(amount), 0) AS paid_amount
        FROM payment
        WHERE invoice_id = 4
        AND payment_status = 'Completed'
    ) AS payment_totals
)
WHERE invoice_id = 4;
SELECT *
FROM v_invoice_summary
WHERE invoice_id = 4;

SELECT *
FROM payment
WHERE transaction_reference = 'ROLLBACK-TEST-INV4';

DELETE FROM payment
WHERE invoice_id = 4
AND transaction_reference = 'ROLLBACK-TEST-INV4';
UPDATE invoice
SET invoice_status = (
    SELECT CASE
        WHEN paid_amount = 0 THEN 'Unpaid'
        WHEN paid_amount >= invoice.total_amount THEN 'Paid'
        ELSE 'Partial'
    END
    FROM (
        SELECT COALESCE(SUM(amount), 0) AS paid_amount
        FROM payment
        WHERE invoice_id = 4
        AND payment_status = 'Completed'
    ) AS payment_totals
)
WHERE invoice_id = 4;
SELECT *
FROM v_invoice_summary
WHERE invoice_id = 4;

SELECT *
FROM payment
WHERE transaction_reference = 'ROLLBACK-TEST-INV4';
SELECT
    i.invoice_id,
    i.total_amount,
    i.invoice_status,
    COUNT(p.payment_id) AS payment_count
FROM invoice i
LEFT JOIN payment p
    ON i.invoice_id = p.invoice_id
GROUP BY
    i.invoice_id,
    i.total_amount,
    i.invoice_status
HAVING COUNT(p.payment_id) = 0;
SELECT *
FROM v_invoice_summary
WHERE invoice_id = 6;
USE hospital_2;

START TRANSACTION;

INSERT INTO payment (
    invoice_id,
    payment_date,
    amount,
    payment_method,
    payment_status,
    transaction_reference
)
SELECT
    6,
    NOW(),
    150.00,
    'Cash',
    'Completed',
    'TXN-ROLLBACK-INV6-TEST'
WHERE NOT EXISTS (
    SELECT 1
    FROM payment
    WHERE transaction_reference = 'TXN-ROLLBACK-INV6-TEST'
);

SELECT *
FROM v_invoice_summary
WHERE invoice_id = 6;
USE hospital_2;

START TRANSACTION;

INSERT INTO payment (
    invoice_id,
    payment_date,
    amount,
    payment_method,
    payment_status,
    transaction_reference
)
SELECT
    6,
    NOW(),
    150.00,
    'Cash',
    'Completed',
    'TXN-ROLLBACK-INV6-TEST'
WHERE NOT EXISTS (
    SELECT 1
    FROM payment
    WHERE transaction_reference = 'TXN-ROLLBACK-INV6-TEST'
);

SELECT *
FROM v_invoice_summary
WHERE invoice_id = 6;
