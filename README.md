# MySQL_Practice

## Overview

This project simulates a real-world company database system designed for SQL practice.

I designed and built the database from scratch, populated it with realistic test data, and performed analytical SQL queries to simulate reporting scenarios.


---

## What I Built

- Designed a relational database schema for a company system
- Created and configured multiple related tables:
  - Employees
  - Departments
  - Positions
  - Projects
  - Clients
  - Bugs
  - EmployeeProjects (many-to-many relationship)
  - SalariesHistory

- Defined primary keys, foreign keys, and constraints
- Established relationships between entities

---

## Data Population

- Inserted realistic test data into all tables
- Simulated real business scenarios:
  - Employees with different roles and salaries
  - Clients from multiple countries
  - Projects with budgets and creation dates
  - Bugs with different severity levels and statuses
  - Salary history tracking over time

---

## SQL Operations Performed

### Basic Queries
- SELECT operations
- Filtering using WHERE, IN, BETWEEN, LIKE
- Sorting and limiting results (ORDER BY, LIMIT)

### Aggregations
- COUNT, SUM, AVG, MIN, MAX

### Data Grouping
- GROUP BY
- HAVING filters for aggregated data

### Joins
- INNER JOIN across multiple tables
- Multi-table relationships (Employees, Bugs, Projects)

### Advanced Reporting
- Bug severity analysis
- Project defect distribution
- Employee workload analysis

---

## Purpose of the Project

The goal of this project is to demonstrate:

- Understanding of relational database design
- Ability to work with realistic test data
- SQL querying skills

---

## Tech Stack

- MySQL
- SQL (DDL + DML)