
-- 1. CURSOR: DISPLAY ALL PATIENTS
DROP PROCEDURE IF EXISTS DisplayAllPatients;

DELIMITER //

CREATE PROCEDURE DisplayAllPatients()
BEGIN
    DECLARE finished INT DEFAULT 0;
    DECLARE v_patient_id INT;
    DECLARE v_patient_name VARCHAR(101);

    DECLARE patient_cursor CURSOR FOR
        SELECT
            patient_id,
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

-- 2. USE THE CURSOR


CALL DisplayAllPatients();

-- 3. PRACTICAL QUERIES FOR COMPARISON


SELECT
    patient_id,
    CONCAT(first_name, ' ', last_name) AS patient_name
FROM patient
ORDER BY patient_id;

-- Count the total number of patients
SELECT COUNT(*) AS total_patients
FROM patient;

-- Display patients registered in the database
SELECT
    patient_id,
    first_name,
    last_name,
    phone,
    email
FROM patient
ORDER BY patient_id;
