# 🎓 University Research & Course Management System (URCMS) Database

## Project Overview

The University Research & Course Management System (URCMS) is a comprehensive relational database designed to manage the core academic and research entities of a university. Developed as a semester project, the system is built on **Oracle SQL** and adheres strictly to best practices in database normalization, integrity, and procedural automation.

**Team:** Muhammad Saad (24SW031), Muhammad Ali (24SW110), and Abdul Razzaque (24SW143)

**Course:** CEP Database Structure and Normalization

## 🧠 Database Architecture & Schema Design

The URCMS schema is fully normalized to **Third Normal Form (3NF)** and consists of 9 core tables designed to minimize redundancy and prevent data anomalies.

### Key Entities:

| **Entity** | **Purpose** | **Relationships** | 
| :--- | :--- | :--- |
| **Department** | Highest academic unit. | 1:M with Faculty, Student, Course | 
| **Faculty** | Stores instructor data. | M:1 with Department; 1:M with Section | 
| **Student** | Stores student data. | M:1 with Department; M:M with Section (via Enrollment) | 
| **Course** | Defines academic offerings. | M:1 with Department; 1:M with Section | 
| **Section** | Specific offering of a Course (Semester, Faculty). | M:1 with Course; M:1 with Faculty | 
| **Enrollment** | Bridge table for Student $\leftrightarrow$ Section relationship. | Stores student grades for sections. | 
| **ResearchProject** | Stores details of academic research. | 1:M with Publication; 1:M with ProjectMembers | 
| **Publication** | Stores output related to Research Projects. | M:1 with ResearchProject | 
| **ProjectMembers** | Models the M:M relationship for project teams. | Handles both student and faculty members. | 

## 💻 Technical Features & Implementation

This project goes beyond basic CRUD operations by implementing advanced SQL and PL/SQL features to ensure robustness and data control.

### 1. Data Integrity and Constraints

* **Normalization:** The entire schema satisfies **1NF, 2NF, and 3NF**.

* **Check Constraints:** Enforced rules like `Batch BETWEEN 2000 AND 2030` for students and restricting `Grade` inputs to valid values (e.g., 'A', 'B+', 'C', etc.) in the `Enrollment` table.

* **Unique Constraints:** Applied to `Email` fields in both `Faculty` and `Student` tables to guarantee unique records.

* **Referential Integrity (`ON DELETE` Behaviors):**

  * `ON DELETE CASCADE` for the `Enrollment` table to ensure automatic cleanup when a student or section is removed.

  * `ON DELETE SET NULL` for certain `Faculty` assignments to preserve academic history when an instructor leaves.

### 2. Transaction Control (ACID Compliance)

Proper transaction management is implemented using the following commands to ensure data reliability:

* `COMMIT`

* `SAVEPOINT`

* `ROLLBACK`

### 3. PL/SQL Automation & Auditing

* **Stored Procedure (`add_student`):** A procedure was developed to safely automate the insertion of new student records, reducing developer effort and ensuring consistent data entry.

* **Auditing Mechanism (Trigger):** An `AFTER INSERT OR UPDATE OR DELETE` trigger was implemented on the `Students` table. This trigger automatically logs every modification (insertion, update, deletion) into a separate **Audit Log table**, creating a historical trail for accountability and transparency.

* **Capacity Control Trigger:** A trigger was implemented on the `Enrollment` table to check the current capacity of a section before allowing a new enrollment, preventing sections from being over capacity.

### 4. Advanced Data Modeling

The most challenging aspect was modeling the **Research Projects** relationship. The `ProjectMembers` table was designed with a smart constraint system to ensure that each record contains only **one valid member type** (Faculty *or* Student), preventing illogical entries and supporting flexible team structures.

## 🛠️ Getting Started (Setup)

To run this database, you will need access to an Oracle environment (e.g., Oracle Database Express Edition, Oracle Cloud).

1. **Schema Creation:** Run the DDL script (`DDL_Schema.sql` - *Placeholder: This file should contain all your CREATE TABLE statements*).

2. **Constraint Application:** Run the constraints script (`Constraints.sql` - *Placeholder: This file should contain all your ALTER TABLE statements for FKs, UNIQUE, and CHECK constraints*).

3. **Procedural Objects:** Run the script containing the Stored Procedures and Triggers (`PLSQL_Procedures.sql` - *Placeholder: This file should contain your stored procedures and triggers*).

4. **Data Insertion:** Populate the tables using the provided DML script (`DML_InitialData.sql` - *Placeholder: This file should contain your INSERT statements*).

## Contributors

| **Role** | **Name** | **ID** | 
| :--- | :--- | :--- |
| Team Member | Muhammad Saad | 24SW031 | 
| Team Member | Muhammad Ali | 24SW110 | 
| Team Member | Abdul Razzaque | 24SW143 | 
| **Instructor** | Sir. Din Muhammad | N/A |
