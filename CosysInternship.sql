USE CosysDB;

DROP TABLE IF EXISTS Employee;
DROP TABLE IF EXISTS Department;

CREATE TABLE Department (
    DepartmentId INT PRIMARY KEY,
    DepartmentName VARCHAR(50) NOT NULL
);

CREATE TABLE Employee(
    Id INT PRIMARY KEY,
    FirstName VARCHAR(50) NOT NULL,
    MiddleName VARCHAR(50),
    LastName VARCHAR(50) NOT NULL,
    Age INT,
    Gender VARCHAR(10),
    Salary DECIMAL(10,2),
    IsActive BIT,
    DepartmentId INT,
    FOREIGN KEY (DepartmentId)
        REFERENCES Department(DepartmentId)
);

INSERT INTO Department (DepartmentId, DepartmentName)
VALUES
(1,'HR'),
(2,'Web Development'),
(3,'Data Migration'),
(4,'Marketing'),
(5,'Sales'),
(6,'QA'),
(7,'Finance');

INSERT INTO Employee
(Id, FirstName, MiddleName, LastName, Age, Gender, Salary, IsActive, DepartmentId)
VALUES
(1,'Krisha','Bhattarai','Sharma',20,'Female',30000.00,1,2),
(2,'Rabina',NULL,'Khatri',22,'Female',32000.00,1,1),
(3,'Ishika',NULL,'Bhattarai',21,'Female',25000.00,1,2),
(4,'Minakshi',NULL,'Jha',24,'Female',100000.00,0,3),
(5,'Sahara',NULL,'Sharma',29,'Male',155000.00,1,5),
(6,'Priya','Kumari','Gurung',21,'Female',30000.00,1,4),
(7,'Suman','Bahadur','Adhikari',26,'Male',50000.00,0,6),
(8,'Nisha','Laxmi','Bhandari',23,'Female',38000.00,1,7),
(9,'Roshan','Kumar','KC',29,'Male',65000.00,1,2),
(10,'Pooja','Rani','Lama',22,'Female',34000.00,1,4),
(11,'Kiran','Man','Basnet',28,'Male',60000.00,0,3),
(12,'Sneha','Shree','Joshi',24,'Female',42000.00,1,6),
(13,'Ashish','Raj','Pandey',30,'Male',70000.00,1,2),
(14,'Ritika',NULL,'Chaudhary',25,'Female',46000.00,1,5),
(15,'Manish','Kumar','Dahal',27,'Male',52000.00,0,7);

SELECT * FROM Department;
SELECT * FROM Employee;
SELECT FirstName
FROM Employee;
SELECT SALARY 
FROM Employee;
SELECT FirstName, LastName
FROM Employee;
SELECT Salary AS MonthlySalary
FROM Employee;
SELECT DepartmentID AS Department
FROM Employee;
SELECT DISTINCT DepartmentID 
FROM Employee;
SELECT DISTINCT age 
FROM Employee;
SELECT * FROM Employee
ORDER BY Salary Desc;
SELECT * FROM Employee
ORDER BY Lastname Asc;
SELECT TOP 5 *
FROM employee;
SELECT * FROM Employee
ORDER BY DepartmentId ASC, Salary ASC;
SELECT TOP 7 *
FROM Employee
ORDER BY Salary DESC;
SELECT FirstName
FROM Employee
ORDER BY FirstName ASC;
SELECT id
FROM Employee
ORDER BY id DESC;
SELECT * FROM Employee
ORDER BY Age ASC;
SELECT *
FROM Employee
WHERE Salary BETWEEN 45000 AND 70000
AND DepartmentId <> 2;
SELECT *
FROM Employee
WHERE FirstName LIKE '%a'
AND IsActive = 1;
ALTER TABLE Employee
ADD JoiningDate DATE;
