
USE hospital_2;

CREATE TABLE patient (
    patient_id INT PRIMARY KEY,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    gender VARCHAR(10),
    date_of_birth DATE,
    phone VARCHAR(20),
    email VARCHAR(100),
    blood_type VARCHAR(5)
);

CREATE TABLE department (
    department_id INT PRIMARY KEY,
    department_name VARCHAR(100) NOT NULL,
    location VARCHAR(100),
    CONSTRAINT uq_department_name UNIQUE (department_name)
);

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

CREATE TABLE appointment (
    appointment_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    appointment_date DATE NOT NULL,
    appointment_time TIME NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'Scheduled',
    FOREIGN KEY (patient_id)
        REFERENCES patient(patient_id),
    FOREIGN KEY (doctor_id)
        REFERENCES doctor(doctor_id)
);

CREATE TABLE medical_record (
    record_id INT PRIMARY KEY,
    patient_id INT NOT NULL,
    doctor_id INT NOT NULL,
    visit_date DATE NOT NULL,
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

CREATE TABLE prescription (
    prescription_id INT NOT NULL AUTO_INCREMENT,
    record_id INT NOT NULL,
    prescription_date DATE NOT NULL,
    status VARCHAR(20) NOT NULL DEFAULT 'active',
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    PRIMARY KEY (prescription_id),
    FOREIGN KEY (record_id)
        REFERENCES medical_record(record_id)
);


CREATE TABLE medicine (
    medicine_id INT NOT NULL AUTO_INCREMENT,
    medicine_name VARCHAR(100) NOT NULL,
    generic_name VARCHAR(100) NOT NULL,
    description VARCHAR(500),
    strength VARCHAR(50) NOT NULL,
    dosage_form VARCHAR(50) NOT NULL,
    manufacturer VARCHAR(100),
    unit_price DECIMAL(10,2) NOT NULL,
    reorder_level INT NOT NULL DEFAULT 10,
    is_active BOOLEAN NOT NULL DEFAULT TRUE,
    created_at TIMESTAMP NOT NULL DEFAULT CURRENT_TIMESTAMP,
    stock_quantity INT NOT NULL DEFAULT 0,
    PRIMARY KEY (medicine_id)
);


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
        CHECK (invoice_status IN ('Unpaid', 'Partial', 'Paid', 'Cancelled'))
);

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
        CHECK (payment_method IN ('Cash', 'Card', 'Bank Transfer', 'Online')),
    CONSTRAINT chk_payment_status
        CHECK (payment_status IN ('Completed', 'Pending', 'Failed', 'Refunded'))
);
