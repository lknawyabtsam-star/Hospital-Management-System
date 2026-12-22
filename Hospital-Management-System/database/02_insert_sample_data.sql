
USE hospital_2;
INSERT INTO department
(department_id, department_name, location)
VALUES
(1, 'Cardiology', 'Building A - Floor 2'),
(2, 'Neurology', 'Building A - Floor 3'),
(3, 'Pediatrics', 'Building B - Floor 1');

INSERT INTO doctor
(doctor_id, first_name, last_name, specialty, department_id, phone, email)
VALUES
(101, 'Ahmed', 'Hassan', 'Cardiology', 1, '13800138001', 'ahmed@hospital.com'),
(102, 'Sara', 'Ali', 'Neurology', 2, '13800138002', 'sara@hospital.com'),
(103, 'John', 'Wang', 'Pediatrics', 3, '13800138003', 'john@hospital.com'),
(104, 'Fatima', 'Rahman', 'Cardiology', 1, '13800138034', 'fatima@hospital.com'),
(105, 'David', 'Miller', 'Neurology', 2, '13800138035', 'david@hospital.com'),
(106, 'Mei', 'Lin', 'Pediatrics', 3, '13800138036', 'mei@hospital.com');

INSERT INTO patient
(patient_id, first_name, last_name, gender, date_of_birth, phone, email, blood_type)
VALUES
(1, 'Sara', 'Benali', 'Female', '2002-05-14', '13800138004', 'sara.benali@email.com', 'A+'),
(2, 'Youssef', 'Alaoui', 'Male', '1998-11-20', '13800138005', 'youssef.alaoui@email.com', 'O+'),
(3, 'Lina', 'Wang', 'Female', '2010-03-08', '13800138006', 'lina.wang@email.com', 'B+'),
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

INSERT INTO appointment
(appointment_id, patient_id, doctor_id, appointment_date, appointment_time, status)
VALUES
(1, 1, 101, '2026-10-05', '10:30:00', 'Scheduled'),
(2, 2, 102, '2026-10-06', '14:00:00', 'Scheduled'),
(3, 1, 101, '2026-10-20', '11:00:00', 'Scheduled'),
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

INSERT INTO medical_record
(record_id, patient_id, doctor_id, visit_date, symptoms, diagnosis, medication, treatment, operation, notes)
VALUES
(1, 1, 101, '2026-10-05', 'Chest pain and shortness of breath', 'Possible mild heart condition', 'Aspirin', 'Rest and follow-up', 'None', 'Patient should return for a follow-up examination'),
(2, 2, 102, '2026-10-06', 'Headache and dizziness', 'Migraine', 'Ibuprofen', 'Rest and hydration', 'None', 'Patient should avoid stress and return if symptoms continue'),
(3, 3, 103, '2026-10-07', 'Fever and cough', 'Common cold', 'Paracetamol', 'Rest and fluids', 'None', 'Monitor temperature for the next few days'),
(4, 3, 103, '2026-10-21', 'Persistent cough and fever', 'Upper respiratory infection', 'Paracetamol', 'Rest and hydration', 'None', 'Follow-up if symptoms persist'),
(5, 4, 104, '2026-10-22', 'Chest discomfort', 'Mild hypertension', 'Losartan', 'Blood pressure monitoring', 'None', 'Regular blood pressure checks'),
(6, 5, 105, '2026-10-23', 'Frequent headaches', 'Migraine', 'Ibuprofen', 'Rest and symptom monitoring', 'None', 'Avoid known headache triggers'),
(7, 6, 106, '2026-10-24', 'Sore throat and fever', 'Pharyngitis', 'Paracetamol', 'Rest and fluids', 'None', 'Monitor temperature'),
(8, 7, 101, '2026-10-25', 'Fatigue and dizziness', 'Anemia suspected', 'None', 'Blood tests recommended', 'None', 'Return with laboratory results'),
(9, 8, 102, '2026-10-26', 'Seasonal sneezing', 'Allergic rhinitis', 'Cetirizine', 'Allergy management', 'None', 'Avoid suspected allergens'),
(10, 9, 103, '2026-10-27', 'Stomach discomfort', 'Gastric irritation', 'Omeprazole', 'Dietary advice', 'None', 'Follow-up if symptoms continue'),
(11, 10, 104, '2026-10-28', 'Joint pain', 'Joint inflammation', 'Ibuprofen', 'Symptom management', 'None', 'Review pain level at follow-up'),
(12, 11, 105, '2026-10-29', 'Nasal congestion', 'Common cold', 'Paracetamol', 'Rest and fluids', 'None', 'Monitor symptoms'),
(13, 12, 106, '2026-10-30', 'Abdominal discomfort', 'Gastric irritation', 'Omeprazole', 'Dietary recommendations', 'None', 'Return if pain worsens'),
(14, 13, 101, '2026-11-01', 'High blood pressure', 'Hypertension', 'Losartan', 'Blood pressure monitoring', 'None', 'Schedule regular checks'),
(15, 14, 102, '2026-11-02', 'Headache and nausea', 'Migraine', 'Ibuprofen', 'Rest and hydration', 'None', 'Monitor headache frequency'),
(16, 15, 103, '2026-11-03', 'Fever and sore throat', 'Upper respiratory infection', 'Paracetamol', 'Rest and fluids', 'None', 'Follow-up if fever persists'),
(17, 16, 104, '2026-11-04', 'Muscle pain', 'Muscle inflammation', 'Diclofenac', 'Rest and symptom management', 'None', 'Avoid strenuous activity'),
(18, 17, 105, '2026-11-05', 'Allergic skin reaction', 'Allergic reaction', 'Cetirizine', 'Allergy management', 'None', 'Monitor skin condition'),
(19, 18, 106, '2026-11-06', 'Persistent cough', 'Respiratory irritation', 'None', 'Clinical observation', 'None', 'Return if symptoms worsen'),
(20, 19, 101, '2026-11-07', 'Fatigue and weakness', 'Possible nutritional deficiency', 'Vitamin C', 'Dietary advice', 'None', 'Further evaluation recommended'),
(21, 20, 102, '2026-11-08', 'Dizziness', 'Migraine', 'Ibuprofen', 'Rest and hydration', 'None', 'Follow-up recommended'),
(22, 21, 103, '2026-11-09', 'Fever and cough', 'Common cold', 'Paracetamol', 'Rest and fluids', 'None', 'Monitor temperature'),
(23, 22, 104, '2026-11-10', 'Joint discomfort', 'Joint inflammation', 'Diclofenac', 'Symptom management', 'None', 'Review at next visit'),
(24, 23, 105, '2026-11-11', 'Stomach acidity', 'Acid reflux symptoms', 'Pantoprazole', 'Dietary recommendations', 'None', 'Follow-up if symptoms persist'),
(25, 24, 106, '2026-11-12', 'Seasonal allergies', 'Allergic rhinitis', 'Loratadine', 'Allergy management', 'None', 'Avoid suspected allergens'),
(26, 25, 101, '2026-11-13', 'Headache', 'Tension headache', 'Paracetamol', 'Rest and hydration', 'None', 'Monitor symptoms'),
(27, 26, 102, '2026-11-14', 'Stomach discomfort', 'Gastric irritation', 'Omeprazole', 'Dietary advice', 'None', 'Follow-up if symptoms continue'),
(28, 27, 103, '2026-11-15', 'Fever', 'Common cold', 'Paracetamol', 'Rest and fluids', 'None', 'Monitor temperature'),
(29, 28, 104, '2026-11-16', 'Muscle and joint pain', 'Muscle inflammation', 'Ibuprofen', 'Rest and symptom management', 'None', 'Follow-up recommended'),
(30, 29, 105, '2026-11-17', 'Skin itching', 'Allergic reaction', 'Cetirizine', 'Allergy management', 'None', 'Monitor skin condition');


INSERT INTO medicine
(medicine_name, generic_name, description, strength, dosage_form,
 manufacturer, unit_price, reorder_level, stock_quantity)
VALUES
('Paracetamol', 'Acetaminophen', 'Pain and fever relief', '500 mg', 'Tablet', 'Pharma A', 2.50, 20, 100),
('Amoxicillin', 'Amoxicillin', 'Antibiotic', '500 mg', 'Capsule', 'Pharma B', 5.00, 15, 8),
('Ibuprofen', 'Ibuprofen', 'Pain and inflammation relief', '200 mg', 'Tablet', 'Pharma C', 3.00, 20, 18),
('Cetirizine', 'Cetirizine', 'Allergy relief', '10 mg', 'Tablet', 'Pharma D', 2.00, 10, 30),
('Omeprazole', 'Omeprazole', 'Reduces stomach acid', '20 mg', 'Capsule', 'Pharma E', 4.50, 10, 6),
('Metformin', 'Metformin', 'Blood glucose management', '500 mg', 'Tablet', 'Pharma F', 3.50, 20, 50),
('Loratadine', 'Loratadine', 'Allergy relief', '10 mg', 'Tablet', 'Pharma G', 2.80, 10, 40),
('Azithromycin', 'Azithromycin', 'Antibiotic', '250 mg', 'Tablet', 'Pharma H', 8.00, 10, 5),
('Vitamin C', 'Ascorbic Acid', 'Vitamin supplement', '500 mg', 'Tablet', 'Pharma I', 1.50, 25, 12),
('Aspirin', 'Acetylsalicylic Acid', 'Pain relief', '100 mg', 'Tablet', 'Pharma J', 2.20, 15, 20),
('Losartan', 'Losartan', 'Blood pressure management', '50 mg', 'Tablet', 'Pharma K', 4.00, 10, 7),
('Salbutamol', 'Albuterol', 'Bronchodilator', '2 mg', 'Tablet', 'Pharma L', 3.80, 10, 25),
('Diclofenac', 'Diclofenac Sodium', 'Anti-inflammatory', '50 mg', 'Tablet', 'Pharma M', 3.20, 15, 15),
('Fluconazole', 'Fluconazole', 'Antifungal medicine', '150 mg', 'Capsule', 'Pharma N', 6.50, 10, 9),
('Pantoprazole', 'Pantoprazole', 'Reduces stomach acid', '40 mg', 'Tablet', 'Pharma O', 5.50, 10, 35);

SELECT
    medicine_id,
    medicine_name,
    generic_name,
    description,
    strength,
    dosage_form,
    manufacturer,
    unit_price,
    reorder_level,
    is_active,
    created_at,
    stock_quantity
FROM medicine
ORDER BY medicine_id;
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

INSERT INTO prescription_item
(prescription_id, medicine_id, dosage, frequency, duration_days, quantity, instructions)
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

INSERT INTO invoice
(patient_id, invoice_date, total_amount, invoice_status)
VALUES
(1, '2026-10-05 11:30:00', 250.00, 'Paid'),
(2, '2026-10-06 15:00:00', 180.00, 'Paid'),
(3, '2026-10-07 10:00:00', 120.00, 'Paid'),
(4, '2026-10-22 11:00:00', 350.00, 'Partial'),
(5, '2026-10-23 12:00:00', 200.00, 'Paid'),
(6, '2026-10-24 15:00:00', 150.00, 'Unpaid'),
(7, '2026-10-25 16:00:00', 300.00, 'Paid'),
(8, '2026-10-26 10:30:00', 220.00, 'Paid'),
(9, '2026-10-27 11:30:00', 175.00, 'Partial'),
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

INSERT INTO payment
(invoice_id, payment_date, amount, payment_method, payment_status, transaction_reference)
VALUES
(1, '2026-10-05 12:00:00', 250.00, 'Cash', 'Completed', 'TXN-1001'),
(2, '2026-10-06 16:00:00', 180.00, 'Card', 'Completed', 'TXN-1002'),
(3, '2026-10-07 11:00:00', 120.00, 'Online', 'Completed', 'TXN-1003'),
(4, '2026-10-22 12:00:00', 150.00, 'Card', 'Completed', 'TXN-1004'),
(5, '2026-10-23 13:00:00', 200.00, 'Cash', 'Completed', 'TXN-1005'),
(7, '2026-10-25 17:00:00', 300.00, 'Online', 'Completed', 'TXN-1007'),
(8, '2026-10-26 11:30:00', 220.00, 'Card', 'Completed', 'TXN-1008'),
(9, '2026-10-27 12:30:00', 75.00, 'Cash', 'Completed', 'TXN-1009'),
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
