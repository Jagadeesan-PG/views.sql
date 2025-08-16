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
