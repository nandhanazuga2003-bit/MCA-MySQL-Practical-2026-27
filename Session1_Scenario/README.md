
# CityCare Hospital – Database Design and Implementation

## 1. Project Title
**Database Design for CityCare Hospital**

## 2. Description
CityCare Hospital is a medium-sized private hospital that requires a database management system to maintain its hospital records. This project focuses on designing and implementing a relational database using MySQL to manage departments, doctors, patients, and appointments.

The database helps organize hospital information, reduce record-keeping problems, and manage appointment details efficiently.

## 3. Technologies Used
- Database: MySQL
- Tool: MySQL Workbench
- Language: SQL

## 4. Database Name
`citycare_db`

## 5. Tables Created

The database consists of four main tables:

1. **Department:** Stores department ID, department name, and floor number.
2. **Doctor:** Stores doctor ID, registration number, doctor name, specialization, email, and department ID.
3. **Patient:** Stores patient ID, patient name, date of birth, phone number, and blood group.
4. **Appointment:** Stores appointment ID, appointment date, appointment time, doctor ID, patient ID, and appointment status.

## 6. Constraints Used
- **PRIMARY KEY:** Uniquely identifies each record.
- **AUTO_INCREMENT:** Automatically generates ID values.
- **NOT NULL:** Prevents mandatory fields from being empty.
- **UNIQUE:** Prevents duplicate department names, registration numbers, emails, and phone numbers.
- **FOREIGN KEY:** Establishes relationships between tables.
- **CHECK:** Restricts blood groups and appointment statuses to allowed values.
- **DEFAULT:** Sets the appointment status to 'Scheduled' automatically.

## 7. Implementation Steps
1. Created the database named `citycare_db`.
2. Identified the four main entities and designed the tables.
3. Created all four tables using CREATE TABLE statements.
4. Verified the database structure using SHOW TABLES and DESCRIBE commands.
5. Inserted sample records into all four tables.
6. Tested foreign key, CHECK, UNIQUE, and NOT NULL constraints.

## 8. Testing
The following constraint tests were performed:

- Foreign Key: Tried inserting a doctor with a non-existing department ID.
- CHECK: Tried inserting a patient with an invalid blood group (C+).
- UNIQUE: Tried inserting two patients with the same phone number.
- NOT NULL: Tried inserting a doctor without providing a name.

The expected errors were observed during constraint testing.
