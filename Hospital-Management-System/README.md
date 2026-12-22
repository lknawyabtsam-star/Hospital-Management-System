# Hospital Management Database System

## Overview

The **Hospital Management Database System** is a relational database project developed for the Database Systems course. It organizes core hospital information and supports data operations involving patients, departments, doctors, appointments, medical records, prescriptions, medicines, invoices, and payments.

The database is implemented in MySQL and is named `hospital_2`. Its design uses relational tables, primary and foreign keys, integrity constraints, views, stored procedures, a cursor, a trigger, transaction control, and SQL query analysis.

## Project Objectives

- Design a relational database for core hospital workflows.
- Define entities, attributes, keys, and relationships.
- Maintain data consistency through constraints and referential integrity.
- Retrieve related information using SQL queries and views.
- Implement stored program logic and automatic invoice-status updates.
- Demonstrate transaction handling and query execution-plan analysis.

## Database Design

The final database contains **10 base tables**:

| Table | Responsibility |
|---|---|
| `patient` | Patient demographic and contact information. |
| `department` | Hospital department information. |
| `doctor` | Doctor information and department assignment. |
| `appointment` | Appointments between patients and doctors. |
| `medical_record` | Patient visit information, symptoms, diagnosis, and treatment. |
| `prescription` | Prescriptions associated with medical records. |
| `medicine` | Medicine details, pricing, and stock information. |
| `prescription_item` | Medicines and dosage instructions within a prescription. |
| `invoice` | Patient billing records and invoice status. |
| `payment` | Payments recorded against invoices. |

### Main Relationships

- One department can be associated with multiple doctors.
- Patients and doctors can each be associated with multiple appointments.
- Patients and doctors can each be associated with multiple medical records.
- A medical record can have multiple prescriptions.
- A prescription can contain multiple prescription items.
- Each prescription item references a medicine.
- A patient can have multiple invoices.
- An invoice can have multiple payments.

### Entity-Relationship Diagram

The ER diagram provides the visual representation of the database entities and their relationships.

![Hospital Management Database ER Diagram](diagrams/ER_Diagram.png)

## Implementation

### Views

Three views are implemented:

- `v_appointment_details` — appointment information with patient, doctor, and department details.
- `v_invoice_summary` — invoice totals, completed payments, and outstanding balances.
- `v_prescription_details` — prescription information joined with related medical record, patient, doctor, and medicine details.

### Stored Procedures and Cursor

The project includes stored procedures for retrieving patient medical history and patient invoice/payment information. It also includes `DisplayAllPatients`, a cursor-based procedure that fetches patient records one at a time.

### Trigger

`trg_update_invoice_after_payment` is an `AFTER INSERT` trigger on the `payment` table. It recalculates completed payments for the affected invoice and updates the invoice status to `Unpaid`, `Partial`, or `Paid`.

### SQL Query Techniques

The SQL scripts demonstrate multi-table joins, filtering, aggregate functions, `GROUP BY`, `HAVING`, subqueries, derived tables, Common Table Expressions (CTEs), and pharmacy/medicine-usage analysis.

### Transactions and Query Analysis

The project includes transaction-control examples using `START TRANSACTION`, `COMMIT`, `ROLLBACK`, and `SAVEPOINT`. It also demonstrates index inspection and query-plan analysis with `EXPLAIN`.

**Transaction test note:** Review the transaction-testing script before execution. It contains test operations, including a final committed sample payment for invoice 4 with transaction reference `COMMIT-TEST-INV4`. Do not run the test section against data you need to preserve without checking its statements first.

## Technologies

- **DBMS:** MySQL
- **Database development environment:** MySQL Workbench 8.0.47 Community Edition (64-bit)
- **Query language:** SQL

The MySQL Server version is not specified here.

## Repository Contents

The repository is organized into the following folders:

```text
Hospital-Management-System/
├── README.md
├── database/
│   ├── 01_create_tables.sql
│   ├── 02_insert_sample_data.sql
│   ├── 03_sql_queries.sql
│   ├── 04_views_and_practical_queries.sql
│   ├── 05_stored_procedures.sql
│   ├── 06_cursors.sql
│   ├── 07_triggers.sql
│   ├── 08_advanced_sql_practice.sql
│   ├── 09_testing_and_verification.sql
│   ├── 10_indexes_and_explain.sql
│   └── Final_10_Tables_Structure.sql
├── development_history/
│   └── Complete_SQL_Development_History.sql
├── diagrams/
│   ├── ER_Diagram.png
│   └── ER_Diagram.mwb
└── Docs/
    └── Hospital_Management_Report.pdf
```

The `database/` folder contains the numbered SQL scripts for creating the tables, inserting sample data, running queries, creating views and stored programs, testing the database, and examining indexes and query plans. `Final_10_Tables_Structure.sql` is an additional structure export; keep it if it contains the final 10 table definitions. If it duplicates `01_create_tables.sql`, the numbered creation script is the main setup file and the extra export can be omitted to avoid confusion.

The `development_history/` folder contains the consolidated SQL development file. It preserves earlier experiments and testing and is provided as a record of the development process. It is **not** the clean setup script and should not be executed from beginning to end on an existing database.

The repository screenshot shows the folder names and base filenames. Windows may hide the `.sql` extensions; make sure each database script is actually saved as a `.sql` file. Confirm that the files in `diagrams/` and `Docs/` use the filenames shown above, or adjust this tree to match their actual names.

## Setup and Execution

1. Install MySQL Server and MySQL Workbench.
2. Open MySQL Workbench and connect to your MySQL Server.
3. Open the final SQL scripts from the `database/` directory.
4. Execute the scripts in their intended order:
   1. Create the database and the 10 final tables.
   2. Insert the sample data.
   3. Create the views.
   4. Create the stored procedures and cursor.
   5. Create the trigger.
   6. Run the query examples and advanced SQL analysis.
   7. Run verification and performance-analysis scripts.
   8. Review transaction-testing statements before executing them.
5. Verify the database objects and query results in MySQL Workbench.

The scripts use the database name `hospital_2`. Some scripts depend on objects created by earlier scripts, so follow the execution order and review test or data-modification statements before running them.

## Academic Project

This repository contains the SQL implementation, database design materials, development history, and final report for the Hospital Management Database System course project.
