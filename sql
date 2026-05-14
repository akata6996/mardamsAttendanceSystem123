-- 1. Create the database
CREATE DATABASE IF NOT EXISTS attendance_system;
USE attendance_system;

-- 2. Employees table
CREATE TABLE IF NOT EXISTS employees (
    employee_id   INT AUTO_INCREMENT PRIMARY KEY,
    employee_code VARCHAR(20)  NOT NULL UNIQUE,
    first_name    VARCHAR(50)  NOT NULL,
    last_name     VARCHAR(50)  NOT NULL
);

-- 3. Users table (login credentials)
CREATE TABLE IF NOT EXISTS users (
    user_id      INT AUTO_INCREMENT PRIMARY KEY,
    username     VARCHAR(50)  NOT NULL UNIQUE,
    password     VARCHAR(255) NOT NULL,
    role         ENUM('admin', 'employee') NOT NULL DEFAULT 'employee',
    employee_id  INT,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- 4. Attendance table
CREATE TABLE IF NOT EXISTS attendance (
    attendance_id INT AUTO_INCREMENT PRIMARY KEY,
    employee_id   INT          NOT NULL,
    date          DATE         NOT NULL,
    time_in       DATETIME,
    time_out      DATETIME,
    FOREIGN KEY (employee_id) REFERENCES employees(employee_id)
);

-- 5. Login logs table
CREATE TABLE IF NOT EXISTS login_logs (
    log_id      INT AUTO_INCREMENT PRIMARY KEY,
    username    VARCHAR(50)  NOT NULL,
    login_time  DATETIME     NOT NULL
);

-- 6. Seed admin account (no employee record needed)
INSERT INTO users (username, password, role, employee_id)
VALUES ('admin', 'admin123', 'admin', NULL);
