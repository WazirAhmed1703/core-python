-- Create a Country Table
CREATE TABLE country(
  countryId int primary key,
  countryName varchar(30),
  continent varchar(20),
  currency decimal
);
-- Department Table 
CREATE TABLE department(
  departmentId int primary key,
  departmentName varchar(20),
  countryId int,
  constraint fk_countrykry foreign key (countryId) references country(countryId)
);
-- Employee Table
CREATE TABLE employee(
  empId int primary key,
  empName varchar(30),
  depId int,
  constraint fk_departmentid foreign key(depId) references department(departmentId)
);
-- Folder table
CREATE TABLE folder(
  folderid int,
  empId int,
  accesstype varchar(20),
  constraint fk_empid foreign key (empId) references employee(empId)
);

-- By mistake currency in country table is int so changing that in varchar

ALTER TABLE country alter column currency type varchar(10);

--Insert data
INSERT INTO country (CountryId, CountryName, Continent, Currency)
VALUES
(1, 'India', 'Asia', 'INR'),
(2, 'USA', 'North America', 'USD'),
(3, 'UK', 'Europe', 'GBP'),
(4, 'Germany', 'Europe', 'EUR'),
(5, 'Japan', 'Asia', 'JPY'),
(6, 'Australia', 'Oceania', 'AUD'),
(7, 'Canada', 'North America', 'CAD'),
(8, 'France', 'Europe', 'EUR'),
(9, 'Brazil', 'South America', 'BRL'),
(10, 'UAE', 'Asia', 'AED');

INSERT INTO department (DepartmentId, departmentName, CountryId)
VALUES
(101, 'IT', 1),
(102, 'HR', 1),
(103, 'Finance', 2),
(104, 'Marketing', 3),
(105, 'Sales', 4),
(106, 'Operations', 5),
(107, 'Support', 2),
(108, 'Research', 6),
(109, 'Legal', 7),
(110, 'Administration', 1);

INSERT INTO employee (EmpID, EmpName, DepId)
VALUES
(1001, 'Rahul Sharma', 101),
(1002, 'Priya Singh', 101),
(1003, 'Amit Kumar', 102),
(1004, 'John Smith', 103),
(1005, 'Emma Wilson', 104),
(1006, 'Michael Brown', 105),
(1007, 'Yuki Tanaka', 106),
(1008, 'David Miller', 107),
(1009, 'Sophia Lee', 108),
(1010, 'Robert Taylor', 103);

INSERT INTO folder (FolderId, EmpId, AccessType)
VALUES
(201, 1001, 'Read'),
(202, 1001, 'Write'),
(203, 1002, 'Read'),
(204, 1003, 'Admin'),
(205, 1004, 'Write'),
(206, 1005, 'Read'),
(207, 1006, 'Admin'),
(208, 1007, 'Write'),
(209, 1008, 'Read'),
(210, 1004, 'Admin');

--Update Queries:

-- 1.Update all folders having 'Read' access to 'Read-Only'.

UPDATE folder SET accesstype = 'Read-Only' where accesstype = 'Read';

-- 2.Change the department of all employees working in the Finance department to the HR department.

UPDATE employee
SET depId = (
    SELECT departmentId
    FROM department
    WHERE departmentName = 'HR'
)
WHERE depId = (
    SELECT departmentId
    FROM department
    WHERE departmentName = 'Finance'
);

-- 3.Update all folders to 'Restricted' for employees working in departments located in Asia.

UPDATE folder 
SET accesstype = 'Restricted' 
WHERE  empid IN (
  SELECT empId FROM employee WHERE depId IN (
    SELECT depId FROM department WHERE countryId IN (
      SELECT CountryId FROM country WHERE continent = 'Asia')));

-- 4.Update employee names by appending '_India' if their department belongs to India.

UPDATE employee e
SET empName = e.empName || '_India'
FROM department d
JOIN country c ON d.countryId = c.countryId
WHERE e.depId = d.departmentId
AND c.countryName = 'India';

-- 5. Update folder AccessType based on employee department: IT → Admin, HR → Write, Finance → Read.
UPDATE folder f
SET accesstype =
  CASE
    WHEN departmentName = 'HR' THEN 'Write'
    WHEN departmentName = 'IT' THEN 'Admin'
    WHEN departmentName = 'Finance' THEN 'Read'
    ELSE accesstype
  END
FROM department d join employee e on d.departmentid = e.depid
WHERE f.empid = e.empid;