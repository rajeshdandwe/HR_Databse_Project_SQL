# 📊 HR Database Management System (SQL Server)

![SQL Server](https://img.shields.io/badge/Database-Microsoft%20SQL%20Server-CC2927?style=for-the-badge&logo=microsoftsqlserver&logoColor=white)
![T-SQL](https://img.shields.io/badge/Language-T--SQL-0078D4?style=for-the-badge)
![Status](https://img.shields.io/badge/Status-Completed-success?style=for-the-badge)

## 📌 Project Overview
The **HR Database Management System** is a relational database project designed to organize, manage, and analyze Human Resources data using **Microsoft SQL Server (T-SQL)**. The database models real-world organizational structures by connecting employees with their job roles, departments, reporting managers, dependents, office locations, countries, and geographical regions.

Alongside database schema design and data population, this repository contains a complete set of SQL queries progressing from basic data retrieval (`SELECT`, `WHERE`, `ORDER BY`) to advanced analytical operations (`JOIN`s, `GROUP BY`, `HAVING`, Set Operators, `CASE` expressions, Subqueries, and Window Functions).

---

## 🗂️ Repository Structure

```text
├── Project_1_HR_DATABSAE_TASK.sql          # Complete T-SQL script covering Tasks 1 to 5 & Final Advanced Queries
├── Project-1(HR DATABASE MANAGEMENT SYSTEM).pdf  # Project guide, ER diagrams, schema DDL/DML, and problem statements
├── HR_Database_Management_System_Report.pdf      # Technical analysis report, data quality review, and recommendations
└── README.md                               # Project documentation
```

---

## 🏗️ Database Schema & Architecture

The core HR database consists of **7 interconnected tables** totaling **136 sample records**:

| Table Name | Description | Sample Records |
| :--- | :--- | :---: |
| **`regions`** | Broad geographical regions (Europe, Americas, Asia, Middle East & Africa) | 4 |
| **`countries`** | Countries where the organization operates, mapped to regions | 25 |
| **`locations`** | Physical office addresses, postal codes, cities, and states | 7 |
| **`departments`** | Organizational departments mapped to office locations | 11 |
| **`jobs`** | Job titles along with minimum and maximum salary boundaries | 19* |
| **`employees`** | Core employee directory, contact info, hire dates, salaries, and reporting hierarchy | 40 |
| **`dependents`** | Employee dependents (children/family members) linked to employees | 30 |

*\*Note: The SQL script populates 19 distinct job roles (whereas the introductory guide table lists 11).*

### 🔗 Entity Relationships
* **`regions` $\rightarrow$ `countries`**: One-to-Many (`region_id`)
* **`countries` $\rightarrow$ `locations`**: One-to-Many (`country_id`)
* **`locations` $\rightarrow$ `departments`**: One-to-Many (`location_id`)
* **`jobs` $\rightarrow$ `employees`**: One-to-Many (`job_id`)
* **`departments` $\rightarrow$ `employees`**: One-to-Many (`department_id`)
* **`employees` $\rightarrow$ `employees`**: Self-referencing hierarchy (`manager_id` $\rightarrow$ `employee_id`)
* **`employees` $\rightarrow$ `dependents`**: One-to-Many (`employee_id`)

---

## 🧠 SQL Concepts & Tasks Covered

The query script (`Project_1_HR_DATABSAE_TASK.sql`) is organized into structured modules:

### **Task 1: Core SQL & DDL/DML Foundations**
* **Data Retrieval & Sorting**: `SELECT`, column aliases, arithmetic expressions, `ORDER BY` (multi-column & directional sorting), and `DISTINCT`.
* **Pagination & Top-N**: `TOP(N)`, `OFFSET ... FETCH NEXT`, and finding the $2^{\text{nd}}$ highest salary using nested subqueries.
* **Filtering & Comparison**: `WHERE`, comparison operators (`=`, `<>`, `<`, `>`, `<=`, `>=`), `IS NULL`, and date filtering (`YEAR()`, `BETWEEN`).
* **Schema Modification & Constraints**: `CREATE TABLE`, `ALTER TABLE` (`ADD`, `ALTER COLUMN`, `DROP COLUMN`), and `FOREIGN KEY` constraints (`projects` & `project_milestones`).

### **Task 2: Logical & Special Operators**
* Boolean logic (`AND`, `OR`, `NOT`) and range/list operators (`BETWEEN`, `IN`, `NOT IN`).
* Pattern matching using wildcards (`LIKE 'Jo%'`, `'_h%'`, `'%an%'`).
* Identifying employees without dependents or missing contact details (`IS NULL` / `IS NOT NULL`).

### **Task 3: Joins & Multi-Table Relationships**
* **`INNER JOIN`**: Combining `employees`, `departments`, `jobs`, `countries`, and `locations`.
* **`LEFT JOIN`**: Identifying countries with no office locations and employees without dependents.
* **Self-Join**: Mapping the employee-to-manager reporting hierarchy (including handling the company President where `manager_id IS NULL`).
* **`FULL OUTER JOIN` & `CROSS JOIN`**: Demonstrated via supplementary datasets (`fruits`/`baskets` and `sales_organization`/`sales_channel`).

### **Task 4: Data Aggregation & Grouping**
* Summary metrics (`COUNT`, `MIN`, `MAX`, `AVG`, `SUM`) grouped by `department_id`, `job_id`, and `manager_id`.
* Filtering aggregated groups using `HAVING` (e.g., departments with headcount $> 5$, managers with $\ge 5$ direct reports, and departmental salary budgets).

### **Task 5: Set Operations, Conditional Logic & Updates**
* **Set Operators**: `UNION` and `INTERSECT` across `employees` and `dependents`.
* **Existence Checks**: `EXISTS` and `NOT EXISTS` subqueries.
* **Conditional Logic**: Simple and searched `CASE` expressions for calculating employee work anniversaries and categorizing salary tiers (`Low`, `Average`, `High`).
* **Data Manipulation**: Updating employee records (`UPDATE ... SET ... WHERE`).

### **Final Task: Advanced Subqueries & Window Functions**
* Single-row, multi-row (`IN`, `NOT IN`), and correlated subqueries.
* Quantified comparisons using `> ALL` and `>= ALL` against department minimum and maximum salaries.
* **Window Functions**: Calculating company-wide average salary and individual salary variance using `AVG(salary) OVER ()`.

---

## 🔍 Key Analytical Insights & Data Observations
1. **Executive Hierarchy**: Employee `100` (Steven King, President) has a `NULL` `manager_id`, requiring a `LEFT JOIN` rather than an `INNER JOIN` when generating a complete organizational reporting chart.
2. **Missing Contact Records**: Several sales representatives have `NULL` values in `phone_number`, demonstrating real-world data completeness checks.
3. **Salary Benchmarking**: Storing `min_salary` and `max_salary` in the `jobs` table alongside actual `salary` in `employees` enables compensation band compliance audits.
4. **Data Integrity**: Referential integrity is enforced via `ON DELETE CASCADE` and `ON UPDATE CASCADE` across core organizational tables.

---

## 🚀 How to Run This Project

1. **Prerequisites**: Install **Microsoft SQL Server** and **SQL Server Management Studio (SSMS)** (or Azure Data Studio).
2. **Create the Database**:
   ```sql
   CREATE DATABASE HR_DATABASE_MANAGEMENT_SYSTEM;
   GO
   USE HR_DATABASE_MANAGEMENT_SYSTEM;
   GO
   ```
3. **Build Schema & Seed Data**:
   * Extract and execute the `CREATE TABLE` and `INSERT INTO` statements from `Project-1(HR DATABASE MANAGEMENT SYSTEM).pdf` in dependency order:
     1. `regions` $\rightarrow$ `countries` $\rightarrow$ `locations`
     2. `jobs` $\rightarrow$ `departments`
     3. `employees` $\rightarrow$ `dependents`
4. **Execute Analytical Queries**:
   * Open `Project_1_HR_DATABSAE_TASK.sql` in SSMS and run the queries section by section to explore the outputs.

---

## 🛠️ Technologies Used
* **Database Engine**: Microsoft SQL Server
* **Query Language**: T-SQL (Transact-SQL)
* **Tools**: SQL Server Management Studio (SSMS)