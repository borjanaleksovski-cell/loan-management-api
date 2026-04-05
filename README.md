# Loan Management API

This Loan Management API is an implementation of a RESTful application written in PHP, using an Oracle DBMS as its data source. This project was created as a technical evaluation. Payment schedules can be generated automatically using PL/SQL stored procedures and overdue payments may be tracked using analytical queries.

  Project Architecture
-This project has been developed using **basic PHP** with no frameworks.
-The project has been structured into multiple folders to promote separation of the database logic and the routing of the API, demonstrating separation of concerns.
-Security is accomplished using `Prepared Statements` with bind variables to help prevent SQL Injection vulnerabilities.

 The SQL schema, stored procedure, and analytical queries were developed and fully tested on an Oracle Autonomous Database environment.
All necessary database files (schema.sql, procedures.sql, and queries.sql) are included directly in this repository. Reviewers can easily execute these scripts in their own Oracle environment to recreate the tables, compile the procedure, and test the analytical query.

 Local Setup

To run this API on your local machine:
1. Clone this repository
2. In your local php.ini file, ensure that you have the `oci8` extension enabled.
3. Open a terminal from the root directory of the project and change to the `api` folder.
4. Start the built-in PHP Development Server by executing the command below:
   ```bash
   php -S localhost:8000 index.php