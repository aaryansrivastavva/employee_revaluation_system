-- ============================================================
-- Employee Performance Evaluation System (EPES)
-- Database Schema Definition
-- Group: The Office
-- ============================================================

CREATE DATABASE IF NOT EXISTS epes_db
    CHARACTER SET utf8mb4
    COLLATE utf8mb4_unicode_ci;

USE epes_db;

-- ------------------------------------------------------------
-- 1. Departments Table
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS departments (
    id INT AUTO_INCREMENT PRIMARY KEY,
    name VARCHAR(100) NOT NULL UNIQUE,
    description VARCHAR(255) NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 2. Users Table (Authentication & Access Control)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS users (
    id INT AUTO_INCREMENT PRIMARY KEY,
    username VARCHAR(50) NOT NULL UNIQUE,
    password_hash VARCHAR(255) NOT NULL,
    full_name VARCHAR(100) NOT NULL,
    role ENUM('ADMIN', 'MANAGER') NOT NULL DEFAULT 'MANAGER',
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    INDEX idx_user_username (username)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 3. Employees Table
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS employees (
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_code VARCHAR(20) NOT NULL UNIQUE,
    first_name VARCHAR(50) NOT NULL,
    last_name VARCHAR(50) NOT NULL,
    email VARCHAR(100) NOT NULL UNIQUE,
    phone VARCHAR(20) NULL,
    department_id INT NOT NULL,
    position VARCHAR(100) NOT NULL,
    salary DECIMAL(10,2) NOT NULL,
    hire_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_employee_department
        FOREIGN KEY (department_id) REFERENCES departments(id)
        ON UPDATE CASCADE ON DELETE RESTRICT,
    INDEX idx_emp_code (employee_code),
    INDEX idx_emp_name (first_name, last_name),
    INDEX idx_emp_email (email),
    INDEX idx_emp_dept (department_id)
) ENGINE=InnoDB;

-- ------------------------------------------------------------
-- 4. Evaluations Table (5 Core Dimensions + Composite Metrics)
-- ------------------------------------------------------------
CREATE TABLE IF NOT EXISTS evaluations (
    id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id INT NOT NULL,
    evaluator_id INT NULL,
    quality_of_work DECIMAL(5,2) NOT NULL,
    productivity DECIMAL(5,2) NOT NULL,
    communication DECIMAL(5,2) NOT NULL,
    teamwork DECIMAL(5,2) NOT NULL,
    punctuality DECIMAL(5,2) NOT NULL,
    average_score DECIMAL(5,2) NOT NULL,
    grade VARCHAR(5) NOT NULL,
    remarks TEXT NULL,
    evaluation_date DATE NOT NULL,
    created_at TIMESTAMP DEFAULT CURRENT_TIMESTAMP,
    CONSTRAINT fk_evaluation_employee
        FOREIGN KEY (employee_id) REFERENCES employees(id)
        ON UPDATE CASCADE ON DELETE CASCADE,
    CONSTRAINT fk_evaluation_evaluator
        FOREIGN KEY (evaluator_id) REFERENCES users(id)
        ON UPDATE CASCADE ON DELETE SET NULL,
    INDEX idx_eval_date (evaluation_date),
    INDEX idx_eval_emp (employee_id),
    INDEX idx_eval_grade (grade)
) ENGINE=InnoDB;
