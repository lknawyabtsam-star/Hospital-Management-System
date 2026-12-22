
USE hospital_2;

-- 1. GET PATIENT MEDICAL HISTORY

DROP PROCEDURE IF EXISTS GetPatientMedicalHistory;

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

-- 2. GET PATIENT INVOICES AND PAYMENT DETAILS

DROP PROCEDURE IF EXISTS GetPatientInvoices;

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


CALL GetPatientMedicalHistory(2);
CALL GetPatientInvoices(4);


-- 3. CURSOR-BASED PROCEDURE: DISPLAY ALL PATIENTS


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

-- 4. SET-BASED PROCEDURE: DISPLAY INVOICE SUMMARY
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


CALL GetPatientMedicalHistory(2);

CALL GetPatientInvoices(4);

CALL DisplayAllPatients();

CALL DisplayInvoiceSummary();
