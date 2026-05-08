
CREATE DATABASE CompanyDB;
USE CompanyDB;
CREATE TABLE Department (
    dept_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    dept_name VARCHAR(100) NOT NULL,
    location VARCHAR(100)
);


CREATE TABLE Employee (
    emp_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    emp_name VARCHAR(100) NOT NULL,
    gender INT DEFAULT 1,
    birth_date DATE,
    salary DECIMAL(10,3),
    dept_id INT,
    FOREIGN KEY (dept_id) REFERENCES Department(dept_id) ON UPDATE CASCADE
);


CREATE TABLE Project (
    project_id INT PRIMARY KEY AUTO_INCREMENT NOT NULL,
    project_name VARCHAR(150) NOT NULL,
    emp_id INT,
    start_date DATE DEFAULT (CURRENT_DATE()),
    end_date DATE,
    FOREIGN KEY (emp_id) REFERENCES Employee(emp_id) 
);

ALTER TABLE Employee
add column Email varchar(100) unique;
ALTER table Project
MODIFY COLUMN project_name VARCHAR(100) NOT NULL;
ALTER TABLE Project
ADD CONSTRAINT checK_end_date CHECK (end_date >= start_date);
INSERT INTO Department (dept_id, dept_name, location) VALUES
(1, 'IT', 'Ha Noi'),
(2, 'HR', 'HCM'),
(3, 'Marketing', 'Da Nang');

INSERT INTO Employee (emp_id, emp_name, gender, birth_date, salary, dept_id, email) VALUES
(1, 'Nguyen Van A', 1, '1990-01-15', 1500, 1, 'a@gmail.com'),
(2, 'Tran Thi B', 0, '1995-05-20', 1200, 1, 'b@gmail.com'),
(3, 'Le Minh C', 1, '1988-10-10', 2000, 2, 'c@gmail.com'),
(4, 'Pham Thi D', 0, '1992-12-05', 1800, 3, 'd@gmail.com');

INSERT INTO Project (project_id, project_name, emp_id, start_date, end_date) VALUES
(101, 'Website Redesign', 1, '2024-01-01', '2024-06-01'),
(102, 'Recruitment System', 3, '2024-02-01', '2024-08-01'),
(103, 'Marketing Campaign', 4, '2024-03-01', NULL);
UPDATE Employee
SET Salary= Salary+200
WHERE dept_id = 1;

UPdate project
set end_date = '2024-21-31'
WHERE end_date is null;
delete from project
where start_date < '2024-12-01';
SELECT
    emp_name,
    email,
    CASE
        WHEN gender = 1 THEN 'Nam'
        WHEN gender = 0 THEN 'Nữ'
        ELSE 'Không xác định'
    END AS gender_name
FROM Employee;

SELECT
    E.emp_name,
    E.salary,
    D.dept_name
FROM Employee AS E
INNER JOIN Department AS D ON E.dept_id = D.dept_id;

SELECT
    emp_name,
    salary,
    dept_id
FROM Employee
ORDER BY salary DESC
LIMIT 2;
SELECT
    D.dept_name,
    COUNT(E.emp_id) AS total_employees
FROM Department AS D
INNER JOIN Employee AS E ON D.dept_id = E.dept_id
GROUP BY D.dept_name
HAVING COUNT(E.emp_id) >= 2;