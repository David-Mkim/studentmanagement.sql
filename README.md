 Student Management System
Description
This project is a simple relational database for a Student Management System built using SQL.  
It includes the following entities:
- Students
- Instructors
- Courses
- Enrollments
Relationships are established through foreign keys, and the schema supports inserting and managing enrollment records.
 How to Run / Setup
1. Install a database system like MySQL, PostgreSQL, or SQLite.
2. Open a SQL client (e.g., MySQL Workbench, DBeaver, pgAdmin).
3. Create a new database (e.g., `studentmanagement`).
4. Import or execute the `studentmanagement.sql` script.
5. The script will:
   - Create all necessary tables
   - Add sample data
   - Define primary and foreign key constraints

Files Included

- `student_management.sql` – Main SQL file containing schema + sample data
- `README.md` – Documentation with project overview and instructions
- `erd.png` – (Optional) ERD diagram image

 Notes

- This database uses simple `INT` as primary keys.
- You can easily extend the project by adding tables like `Departments`, `Grades`, or `Attendance`.
- All constraints (e.g., `UNIQUE`, `FOREIGN KEY`) are included to enforce data integrity.

---
 For learning purposes, this is a great example of applying relational database concepts such as:
- Normalization
- Foreign key constraints
- Many-to-many relationships
