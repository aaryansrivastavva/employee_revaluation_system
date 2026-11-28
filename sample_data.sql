-- ============================================================
-- Employee Performance Evaluation System (EPES)
-- Seed Sample Data Script
-- Group: The Office
-- ============================================================

USE epes_db;

-- ------------------------------------------------------------
-- 1. Seed Departments
-- ------------------------------------------------------------
INSERT INTO departments (id, name, description) VALUES
(1, 'Management', 'Executive direction and regional leadership'),
(2, 'Sales', 'Direct business-to-business client sales'),
(3, 'Accounting', 'Financial audit, payroll, and bookkeeping'),
(4, 'Human Resources', 'Staff welfare, compliance, and dispute resolution'),
(5, 'Customer Support', 'Client communications and issue escalation'),
(6, 'Quality Assurance', 'Product testing and standards assurance'),
(7, 'IT & Systems', 'Infrastructure, network, and software systems')
ON DUPLICATE KEY UPDATE name=VALUES(name), description=VALUES(description);

-- ------------------------------------------------------------
-- 2. Seed Users (Demo Credentials: password is 'Admin@123' for all)
-- BCrypt Hash: $2a$12$ov2TuqOemty05111bnTvzu8f3YG7CeeTMUzwB.L/oLHoRaYu8wUpi
-- ------------------------------------------------------------
INSERT INTO users (id, username, password_hash, full_name, role) VALUES
(1, 'admin', '$2a$12$ov2TuqOemty05111bnTvzu8f3YG7CeeTMUzwB.L/oLHoRaYu8wUpi', 'Michael Scott', 'ADMIN'),
(2, 'manager1', '$2a$12$ov2TuqOemty05111bnTvzu8f3YG7CeeTMUzwB.L/oLHoRaYu8wUpi', 'Jim Halpert', 'MANAGER'),
(3, 'manager2', '$2a$12$ov2TuqOemty05111bnTvzu8f3YG7CeeTMUzwB.L/oLHoRaYu8wUpi', 'Dwight Schrute', 'MANAGER')
ON DUPLICATE KEY UPDATE password_hash=VALUES(password_hash), full_name=VALUES(full_name), role=VALUES(role);

-- ------------------------------------------------------------
-- 3. Seed Employees
-- ------------------------------------------------------------
INSERT INTO employees (id, employee_code, first_name, last_name, email, phone, department_id, position, salary, hire_date) VALUES
(1, 'EMP001', 'Michael', 'Scott', 'michael.scott@dundermifflin.com', '570-555-0100', 1, 'Regional Manager', 85000.00, '2018-03-01'),
(2, 'EMP002', 'Jim', 'Halpert', 'jim.halpert@dundermifflin.com', '570-555-0101', 2, 'Senior Sales Representative', 68000.00, '2019-06-15'),
(3, 'EMP003', 'Pam', 'Beesly', 'pam.beesly@dundermifflin.com', '570-555-0102', 2, 'Office Administrator & Sales', 52000.00, '2019-08-20'),
(4, 'EMP004', 'Dwight', 'Schrute', 'dwight.schrute@dundermifflin.com', '570-555-0103', 2, 'Assistant to the Regional Manager', 72000.00, '2018-04-10'),
(5, 'EMP005', 'Angela', 'Martin', 'angela.martin@dundermifflin.com', '570-555-0104', 3, 'Head of Accounting', 64000.00, '2018-09-01'),
(6, 'EMP006', 'Kevin', 'Malone', 'kevin.malone@dundermifflin.com', '570-555-0105', 3, 'Accountant', 48000.00, '2020-02-15'),
(7, 'EMP007', 'Oscar', 'Martinez', 'oscar.martinez@dundermifflin.com', '570-555-0106', 3, 'Senior Accountant', 62000.00, '2018-07-10'),
(8, 'EMP008', 'Toby', 'Flenderson', 'toby.flenderson@dundermifflin.com', '570-555-0107', 4, 'HR Representative', 58000.00, '2017-11-01'),
(9, 'EMP009', 'Stanley', 'Hudson', 'stanley.hudson@dundermifflin.com', '570-555-0108', 2, 'Senior Sales Associate', 66000.00, '2017-05-12'),
(10, 'EMP010', 'Kelly', 'Kapoor', 'kelly.kapoor@dundermifflin.com', '570-555-0109', 5, 'Customer Service Specialist', 46000.00, '2021-01-10')
ON DUPLICATE KEY UPDATE first_name=VALUES(first_name), last_name=VALUES(last_name),
                        email=VALUES(email), position=VALUES(position), salary=VALUES(salary);

-- ------------------------------------------------------------
-- 4. Seed Evaluations (Five Performance Dimensions)
-- ------------------------------------------------------------
INSERT INTO evaluations (id, employee_id, evaluator_id, quality_of_work, productivity, communication, teamwork, punctuality, average_score, grade, remarks, evaluation_date) VALUES
(1, 2, 1, 92.00, 90.00, 95.00, 96.00, 88.00, 92.20, 'A+', 'Consistently closes major enterprise accounts with exemplary interpersonal skills.', '2024-01-15'),
(2, 4, 1, 96.00, 98.00, 82.00, 78.00, 98.00, 90.40, 'A+', 'Top paper salesman; exceptional productivity and unwavering company loyalty.', '2024-01-18'),
(3, 3, 2, 84.00, 82.00, 90.00, 92.00, 88.00, 87.20, 'A', 'Outstanding cross-departmental coordination and steady sales improvement.', '2024-02-10'),
(4, 5, 1, 95.00, 92.00, 70.00, 68.00, 95.00, 84.00, 'A', 'Flawless ledger precision; could enhance interpersonal warmth with peers.', '2024-02-14'),
(5, 9, 2, 82.00, 80.00, 75.00, 72.00, 82.00, 78.20, 'B', 'Reliable performer meeting quotas; focus required during afternoon meetings.', '2024-03-01'),
(6, 6, 1, 62.00, 58.00, 75.00, 80.00, 70.00, 69.00, 'C', 'Enthusiastic team player; calculation accuracy in financial reports needs attention.', '2024-03-12'),
(7, 10, 2, 72.00, 68.00, 92.00, 80.00, 65.00, 75.40, 'B', 'High customer satisfaction rating; improve punctuality during morning shifts.', '2024-03-20')
ON DUPLICATE KEY UPDATE average_score=VALUES(average_score), grade=VALUES(grade), remarks=VALUES(remarks);
