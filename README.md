🏥 Hospital Database Analysis

📊 A SQL-based relational database project that models a hospital management system and performs data analysis using SQL queries.

This project is designed to help you learn SQL database design, write analytical queries, and gain insights from hospital data such as patients, doctors, appointments, bills, and more.

📁 Repository Contents                   File	Description
hospital_rdbms.sql	                      Database schema + data insertions (tables, relationships, sample data)
hospital_rdbms_analysis.sql              	Analytical SQL queries to extract insights from the database

🧠 Project Overview

This project demonstrates how to:

Design a relational database for a hospital using normalized tables

Populate the database with sample data

Run useful SQL queries to analyze operations such as:

Patients per doctor

Billing & revenue analysis

Appointment statistics

Department-wise insights
(example query categories — you can list specifics from your analysis file here)

The goal is both learning and showcasing SQL skills for real-world-style database modeling and analysis.

🗂️ Database Design

The database includes multiple related entities typically found in a hospital environment:

✔️ Patients
✔️ Doctors
✔️ Appointments
✔️ Departments
✔️ Billing
✔️ Medical Records (if applicable)
✔️ …and other supporting tables

These are connected via foreign keys to maintain data integrity and represent real hospital workflows.

🚀 How to Use
1. Clone the repository
git clone https://github.com/Abhishek-ml23/Hospital-database-Analysis.git
cd Hospital-database-Analysis

2. Import into your SQL Database

Use a SQL database engine like:

MySQL

MariaDB

PostgreSQL (with minor syntax adjustments)

SQL Server (if adapted)

Then run:

-- Step 1: Create schema & tables
SOURCE hospital_rdbms.sql;

-- Step 2: Run analysis queries
SOURCE hospital_rdbms_analysis.sql;

📌 Example Queries (from your analysis)

You can include some high-value queries here like:

-- Example: Count total patients per doctor
SELECT doctor_id, COUNT(*) AS patient_count
FROM appointments
GROUP BY doctor_id;

-- Example: Total billing per department
SELECT department, SUM(bill_amount) AS total_revenue
FROM billing
GROUP BY department;


(Replace with real queries from your hospital_rdbms_analysis.sql file)

📚 Learning Outcomes

By working through this project you will learn:

✔️ SQL table creation and relationships
✔️ Data insertion and manipulation (DML)
✔️ Complex queries with JOIN, GROUP BY, HAVING
✔️ Analytical insights useful for reporting
✔️ How to model real-world systems using relational design

🧑‍💻 Technologies Used

SQL (MySQL/MariaDB or compatible)

Relational Database Concepts

Normalization & ER Modeling

Data Analysis using SQL Queries

📌 Future Improvements

You could extend this project by:

Adding stored procedures, views, or triggers

Visualizing results with Power BI / Tableau

Building a web front-end (PHP, Python, Node.js)

Adding test automation for query validation

📞 About the Author

Abhishek — SQL enthusiast and database developer.
Created as a learning and portfolio project to showcase SQL data modeling and analytical skills.

⭐ Contributions & Feedback

Feel free to ⭐ star the repo, fork it, or open an issue / pull request with improvements!
