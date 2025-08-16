Task 7: Creating Views
 Objective

Learn how to create, use, and manage views in SQL to simplify complex queries and enhance reusability.

 Schema

We’ll continue using the Employees table:

Column	Type	Description
EmpID	INTEGER	Primary Key
FirstName	TEXT	Employee’s first name
LastName	TEXT	Employee’s last name
Department	TEXT	Department name
Salary	INTEGER	Employee salary
JoinDate	DATE	Date of joining

 Sample Data
CREATE TABLE Employees (
    EmpID INTEGER PRIMARY KEY,
    FirstName TEXT,
    LastName TEXT,
    Department TEXT,
    Salary INTEGER,
    JoinDate DATE
);

INSERT INTO Employees (EmpID, FirstName, LastName, Department, Salary, JoinDate) VALUES
(1, 'John', 'Doe', 'HR', 45000, '2022-05-10'),
(2, 'Jane', 'Smith', 'IT', 60000, '2021-03-15'),
(3, 'Robert', 'Brown', 'Finance', 55000, '2020-07-22'),
(4, 'Emily', 'Davis', 'IT', 65000, '2019-11-01'),
(5, 'Michael', 'Wilson', 'HR', 48000, '2023-01-19'),
(6, 'Sophia', 'Taylor', 'Finance', 70000, '2021-06-30'),
(7, 'David', 'Lee', 'Marketing', 52000, '2020-09-05');

 Queries & Outputs
1. Create a Simple View
CREATE VIEW EmployeeInfo AS
SELECT FirstName, LastName, Department
FROM Employees;

SELECT * FROM EmployeeInfo;


Output:

FirstName	LastName	Department
John	Doe	HR
Jane	Smith	IT
Robert	Brown	Finance
Emily	Davis	IT
Michael	Wilson	HR
Sophia	Taylor	Finance
David	Lee	Marketing
2. Create a View with Aggregation
CREATE VIEW DeptAvgSalary AS
SELECT Department, AVG(Salary) AS AvgSalary
FROM Employees
GROUP BY Department;

SELECT * FROM DeptAvgSalary;


Output:

Department	AvgSalary
HR	46500.00
IT	62500.00
Finance	62500.00
Marketing	52000.00
3. Create a Filtered View
CREATE VIEW HighEarners AS
SELECT FirstName, LastName, Department, Salary
FROM Employees
WHERE Salary > 55000;

SELECT * FROM HighEarners;


Output:

FirstName	LastName	Department	Salary
Jane	Smith	IT	60000
Emily	Davis	IT	65000
Sophia	Taylor	Finance	70000
4. Drop a View
DROP VIEW HighEarners;


Output:
The view is deleted. Running SELECT * FROM HighEarners; will throw an error: no such view: HighEarners.

How to Run
 Option 1: DB Browser for SQLite

Open DB Browser for SQLite.

Create a new database.

Execute the script (task7_views.sql) in the Execute SQL tab.

Expand Views in the left panel to see your views.

Option 2: MySQL Workbench

Open MySQL Workbench.

Create a new schema.

Run the script (task7_views.sql).

Check views under Schemas → Views.