# Employee Performance Evaluation System (EPES)

> **College Project | Group: The Office**  
> A Java Swing desktop application for managing employees and tracking performance evaluations.

---

## 1. Project Overview

The **Employee Performance Evaluation System (EPES)** is a desktop Human Resource Management and appraisal tool engineered with **Java 17+**, **Java Swing (FlatLaf Dark Theme)**, and **MySQL 8.0**.  
Developed by group **The Office**, EPES provides role-based access for system administrators and managers to manage company personnel records, administer quantitative performance appraisals across five core dimensions, and inspect appraisal histories with advanced filtering.

---

## 2. Problem Statement

Traditional employee evaluations are frequently conducted using ad-hoc spreadsheets, paper appraisals, or disconnected files. This legacy approach leads to:
- Inconsistent scoring metrics across departments.
- Security vulnerabilities due to plain-text storage of personnel and rating data.
- High risk of data loss, human calculation errors, and duplicate employee codes.
- Sluggish or frozen user interfaces when interacting directly with enterprise databases.
- Lack of centralized historical analysis and filtering by date range or grade.

---

## 3. Project Objectives

1. **Secure Access Control**: Authenticate users securely with BCrypt salted hashing and enforce role permissions (`ADMIN` vs `MANAGER`).
2. **Modular Architecture**: Strictly adhere to Object-Oriented Programming (OOP) principles—encapsulation in models, polymorphism in DAOs, and service-layer separation.
3. **Responsive Multithreaded GUI**: Utilize `SwingWorker` for all database calls to ensure the Swing UI remains responsive without freezing.
4. **Reliable Relational Persistence**: Maintain transactional integrity and safe SQL operations with `PreparedStatement` and `try-with-resources` against MySQL 8.0.
5. **Standardized 5-Dimension Appraisals**: Evaluate staff objectively on Quality of Work, Productivity, Communication, Teamwork, and Punctuality with automated score and grade derivation.

---

## 4. Key Features

| Module | Features & Capabilities |
|--------|-------------------------|
| **Authentication** | Secure login, BCrypt password hashing, session tracking, role enforcement (`ADMIN` / `MANAGER`), logout. |
| **Dashboard** | Dynamic real-time KPI cards (Total Employees, Total Evaluations, Overall Avg Score), quick actions, recent activity table. |
| **Employee Management** | Full CRUD: add employee, edit details, delete (restricted to Admin), live search by name or code, department selection, input validation. |
| **Performance Evaluation** | 5 quantitative dimensions (0–100), bi-directional sliders and numeric spinners, live average score computation, dynamic grade preview, remarks, transactional saving. |
| **Evaluation History** | Search by keyword (name, code, department), filter by start and end dates, color-coded grade badges, detailed evaluation inspector. |

---

## 5. Technology Stack

| Layer | Technology | Details |
|-------|------------|---------|
| Language | Java 17+ | Core Java, Collections, Generics, Concurrency (Tested on Java 21 LTS) |
| GUI Framework | Java Swing | FlatLaf 3.4.1 (Modern Dark Look and Feel) |
| Database | MySQL 8.0 | Relational database with Foreign Keys and Indexes |
| Connectivity | JDBC | MySQL Connector/J 8.3.0 (`PreparedStatement`, Transactions) |
| Security | BCrypt | `at.favre.lib:bcrypt` 0.10.2 (Cost factor 12) |
| Testing | JUnit 5 | `junit-jupiter` 5.10.2 (Unit and Integration testing) |
| Build Tool | Apache Maven 3.9 | Maven Wrapper (`mvnw.cmd`) and Maven Shade Plugin |

---

## 6. Application Architecture

EPES follows an N-Tier layered architectural pattern ensuring separation of concerns:

```
src/main/java/com/theoffice/epes/
├── Main.java                        # Bootstrap & Application Launcher
├── model/                           # Pure POJO Domain Entities (Encapsulation)
│   ├── User.java
│   ├── Department.java
│   ├── Employee.java
│   └── Evaluation.java
├── database/                        # Database Infrastructure & Connection Manager
│   └── DBConnection.java            # Thread-safe Singleton (Double-Checked Locking)
├── dao/                             # Data Access Object Interfaces & JDBC Impls
│   ├── UserDAO.java / UserDAOImpl.java
│   ├── EmployeeDAO.java / EmployeeDAOImpl.java
│   └── EvaluationDAO.java / EvaluationDAOImpl.java
├── service/                         # Business Logic, Rules, and BCrypt Authentication
│   ├── AuthService.java
│   ├── EmployeeService.java
│   └── EvaluationService.java
├── gui/                             # Swing Frames & Panels (View Layer)
│   ├── LoginFrame.java
│   ├── DashboardFrame.java
│   ├── DashboardPanel.java
│   ├── EmployeePanel.java
│   ├── EvaluationPanel.java
│   ├── HistoryPanel.java
│   └── components/
│       └── StyledButton.java        # Custom Swing Component (Inheritance & Polymorphism)
├── util/                            # Shared Utilities & Design System
│   ├── UIUtils.java
│   └── ValidationUtils.java
└── exception/                       # Custom Typed Application Exceptions
    ├── DatabaseException.java
    ├── ValidationException.java
    └── AuthenticationException.java
```

---

## 7. Database Schema Overview

Database Name: `epes_db`

### Tables & Relationships

1. **`departments`**:
   - `id` (INT PK AUTO_INCREMENT)
   - `name` (VARCHAR(100) UNIQUE NOT NULL)
   - `description` (VARCHAR(255))
   - `created_at` (TIMESTAMP)

2. **`users`**:
   - `id` (INT PK AUTO_INCREMENT)
   - `username` (VARCHAR(50) UNIQUE NOT NULL)
   - `password_hash` (VARCHAR(255) NOT NULL)
   - `full_name` (VARCHAR(100) NOT NULL)
   - `role` (ENUM('ADMIN', 'MANAGER') NOT NULL)
   - `created_at` (TIMESTAMP)

3. **`employees`**:
   - `id` (INT PK AUTO_INCREMENT)
   - `employee_code` (VARCHAR(20) UNIQUE NOT NULL)
   - `first_name` (VARCHAR(50) NOT NULL)
   - `last_name` (VARCHAR(50) NOT NULL)
   - `email` (VARCHAR(100) UNIQUE NOT NULL)
   - `phone` (VARCHAR(20))
   - `department_id` (INT FK -> `departments.id` ON DELETE RESTRICT)
   - `position` (VARCHAR(100) NOT NULL)
   - `salary` (DECIMAL(10,2) NOT NULL)
   - `hire_date` (DATE NOT NULL)
   - `created_at` (TIMESTAMP)

4. **`evaluations`**:
   - `id` (INT PK AUTO_INCREMENT)
   - `employee_id` (INT FK -> `employees.id` ON DELETE CASCADE)
   - `evaluator_id` (INT NULL FK -> `users.id` ON DELETE SET NULL)
   - `quality_of_work` (DECIMAL(5,2) NOT NULL, 0-100)
   - `productivity` (DECIMAL(5,2) NOT NULL, 0-100)
   - `communication` (DECIMAL(5,2) NOT NULL, 0-100)
   - `teamwork` (DECIMAL(5,2) NOT NULL, 0-100)
   - `punctuality` (DECIMAL(5,2) NOT NULL, 0-100)
   - `average_score` (DECIMAL(5,2) NOT NULL)
   - `grade` (VARCHAR(5) NOT NULL: A+, A, B, C, D, F)
   - `remarks` (TEXT)
   - `evaluation_date` (DATE NOT NULL)
   - `created_at` (TIMESTAMP)

---

## 8. Prerequisites

| Component | Minimum Version | Download Link |
|-----------|-----------------|---------------|
| Java JDK | 17 or higher (Java 21 LTS recommended) | https://www.oracle.com/java/technologies/downloads/ |
| MySQL Server | 8.0 or higher | https://dev.mysql.com/downloads/mysql/ |
| Git | Any (Optional) | https://git-scm.com/ |

> **Maven is NOT required to be installed manually**: The included `mvnw.cmd` wrapper downloads and runs Apache Maven 3.9 automatically.

---

## 9. Database Setup Instructions

1. Start your local MySQL service.
2. Open MySQL Workbench or MySQL Command Line Client.
3. Execute the schema script:
   ```sql
   SOURCE database/schema.sql;
   ```
4. Execute the seed data script:
   ```sql
   SOURCE database/sample_data.sql;
   ```
5. Confirm tables and records exist:
   ```sql
   USE epes_db;
   SHOW TABLES;
   SELECT COUNT(*) FROM employees;
   ```

---

## 10. Configuration Instructions

1. Copy the template configuration file:
   ```powershell
   Copy-Item config.properties.example src\main\resources\config.properties
   ```
2. Open `src/main/resources/config.properties` and verify your credentials:
   ```properties
   db.url=jdbc:mysql://localhost:3306/epes_db?useSSL=false&serverTimezone=UTC&allowPublicKeyRetrieval=true
   db.username=root
   db.password=YOUR_MYSQL_PASSWORD
   db.driver=com.mysql.cj.jdbc.Driver

   db.pool.maxSize=10
   db.pool.minIdle=2
   db.pool.connectionTimeout=30000
   ```
> ⚠️ **Note**: `config.properties` is registered in `.gitignore` to prevent committing live credentials.

---

## 11. Build and Run Commands

### Run Directly with Maven Wrapper
```powershell
# Compile and run
.\mvnw.cmd compile
.\mvnw.cmd exec:java -Dexec.mainClass="com.theoffice.epes.Main"
```

### Run Automated Tests
```powershell
.\mvnw.cmd test
```

### Package into Standalone Executable Uber-JAR
```powershell
.\mvnw.cmd clean package
```

### Launch the Executable JAR
```powershell
java -jar target\employee-performance-evaluation-system-1.0.0-executable.jar
```

---

## 12. Demo Credentials

After running `database/sample_data.sql`, the following accounts are available:

| Username | Password | Role | Full Name | Permissions |
|----------|----------|------|-----------|-------------|
| `admin` | `Admin@123` | `ADMIN` | Michael Scott | Full access (Add, Edit, Delete employees, Appraise, View History) |
| `manager1` | `Admin@123` | `MANAGER` | Jim Halpert | Appraisal, Viewing, Add/Edit Employees (Delete disabled) |
| `manager2` | `Admin@123` | `MANAGER` | Dwight Schrute | Appraisal, Viewing, Add/Edit Employees (Delete disabled) |

---

## 13. Screenshots Section

*(Place screenshots of your application demonstration in this section when preparing project reports)*

- **Login Screen**: FlatLaf Dark styled credentials screen with BCrypt verification.
- **Dashboard Overview**: 3 KPI summary cards, quick navigation, and recent evaluation log.
- **Employee Management**: Filterable JTable with modal Add/Edit dialog and delete validation.
- **Evaluation Form**: 5-dimension sliders and spinners with real-time average score and grade calculation.
- **Evaluation History**: Date-range filtered evaluation list with colored badges and details inspector.

---

## 14. Testing Instructions

The test suite contains both pure unit tests (requiring no database) and integration tests (testing live MySQL queries).

### Test Classes
- `ValidationUtilsTest`: Validates email patterns, phone formats, employee codes, salary constraints, rating bounds (0-100), and date ranges.
- `EvaluationServiceTest`: Parameterized tests for score calculation (`Sum / 5`) and grade boundaries (`A+`, `A`, `B`, `C`, `D`, `F`).
- `AuthServiceTest`: Tests BCrypt hash generation, salt handling, and credential verification.
- `DatabaseIntegrationTest`: Verifies live MySQL connection, table queries, and transaction commits.

Execute with:
```powershell
.\mvnw.cmd test
```

---

## 15. Troubleshooting

| Issue | Cause | Solution |
|-------|-------|----------|
| `CommunicationsException: Communications link failure` | MySQL service is not running or port 3306 is blocked | Start the MySQL service (`Start-Service MySQL80`) or verify port 3306 in `my.ini`. |
| `Access denied for user 'root'@'localhost'` | Incorrect MySQL password in `config.properties` | Update `db.password` in `src/main/resources/config.properties`. |
| `Table 'epes_db.users' doesn't exist` | Database schema has not been imported | Run `database/schema.sql` and `database/sample_data.sql` in MySQL. |
| `SecurityException: Invalid signature file digest` | Shaded JAR copied third-party signatures | Already resolved in `pom.xml` using `<excludes>` filter for `META-INF/*.SF`. |
| GUI fonts appear pixelated on high-DPI screens | Windows DPI scaling | Java 17+ and FlatLaf automatically handle HiDPI scaling on Windows 10/11. |

---

## 16. Team Name

**Group Name**: The Office  
**Project**: Employee Performance Evaluation System (EPES)
