# Library Management Database

Relational database design and implementation project for a library and mobile library (Bibliobus) management system.

## Overview

This project was developed as part of a Database Systems course and covers the complete database development lifecycle:

- Requirements analysis
- Relational database design
- Entity-Relationship modeling
- SQL implementation
- Integrity constraints definition
- Data migration from legacy databases
- Error analysis during data loading

The system is designed to manage libraries, mobile libraries, users, books, loans, reservations and comments while maintaining data consistency through primary keys, foreign keys and business rules.

---

## Main Features

### Library Management

- Library registration
- Municipality association
- Library contact information

### Mobile Library (Bibliobus)

- Route management
- Municipality visits
- Driver management
- Vehicle status tracking

### Book Management

- Books
- Editions
- Physical copies
- Book metadata
- Authors and secondary authors

### User Management

- User registration
- Contact information
- Municipality information
- User identification system

### Loan and Reservation System

- Book loans
- Loan return tracking
- Reservation management
- User sanctions

### Community Features

- Book comments
- Likes and dislikes

---

## Database Design

The project includes:

- Conceptual Design
- Relational Design
- Database Implementation
- Data Migration Scripts

The relational schema contains entities such as:

- Library
- Bibliobus
- User
- Book
- Edition
- Copy
- Loan
- Reservation
- Municipality
- Visit
- Comments

---

## Technologies Used

- SQL
- Oracle Database
- Relational Database Design

---

## Project Structure

library-management-database/

├── README.md
│
├── docs/
│   ├── project_report.pdf
│   └── relational_schema.pdf
│
├── sql/
│   ├── schema.sql
│   └── data_migration.sql

---

## Database Concepts Applied

This project demonstrates knowledge of:

- Relational Modeling
- Entity-Relationship Design
- Primary Keys
- Foreign Keys
- Integrity Constraints
- CHECK Constraints
- Data Migration
- Data Validation
- SQL DDL
- SQL DML

---

## Challenges Faced

During the migration process several issues were identified:

- Data type incompatibilities
- Missing values
- Duplicate records
- Violations of primary key constraints
- Violations of foreign key constraints

Different strategies were proposed and implemented to allow the migration process to continue while preserving data consistency.

---

## Learning Outcomes

Through this project I gained practical experience in:

- Database Design
- SQL Development
- Data Modeling
- Data Quality Analysis
- Database Migration
- Referential Integrity Management

