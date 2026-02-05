Create Database Omart_Fashion;
Use Omart_Fashion;

Create Table departments (
department_id int auto_increment primary key,
department_name varchar (50),
Location varchar (50));

Create table employees (
employee_id int auto_increment primary key,
employee_name varchar(50),
department_id int,
foreign key (department_id) references departments (department_id),
Salary int,
hire_date date);

create table projects (
Project_id int primary key auto_increment,
project_name varchar (50),
department_id int,
foreign key (department_id) references departments (department_id),
budget int not null);


INSERT INTO Departments (Department_Name, Location) 
VALUES
('HR', 'New York'),
('IT', 'San Francisco'),
('Sales', 'Chicago'),
('Finance', 'Boston');


INSERT INTO Employees (Employee_Name, Department_ID, Salary, Hire_Date) 
VALUES
('Alice', 1, 55000, '2016-06-12'),
('Bob', 2, 80000, '2018-03-18'),
('Charlie', 3, 95000, '2017-11-02'),
('Diana', 3, 60000, '2019-09-25'),
('Ethan', 2, 72000, '2020-01-10'),
('Fiona', 4, 88000, '2015-12-01'),
('George', 1, 50000, '2021-05-14'),
('Hannah', 4, 99000, '2019-07-21');


INSERT INTO Projects (Project_Name, Department_ID, Budget) 
VALUES
('Payroll System', 1, 200000),
('Cloud Migration', 2, 500000),
('Sales Dashboard', 3, 150000),
('Tax Automation', 4, 300000),
('AI Chatbot', 2, 350000);


insert into employees (employee_name,department_id,salary,hire_date)
values
('john','2',65000,'2022-10-10');

select*from employees;

update  employees
set salary = salary * 1.10
where department_id = 2;

delete from employees
where hire_date < '2016-01-01';

select d.department_name, min(salary) as MinSal, max(salary) as MaxSal, Avg(salary) as AvgSal
from employees e
join departments d on d.department_id = e.department_id
group by d.department_name;

select d.department_name, salary  
from employees e
join departments d on d.department_id = e.department_id 
having salary > 75000; 

select count(employee_id) as'no of employees',department_name
from employees e
join departments d on d.department_id = e.department_Id
group by department_name;

select employee_name as employee, salary
from employees
order by salary desc
limit 5;

select e.employee_name, d.department_name
from employees e
join departments d on d.department_id = e.department_id;

select e.employee_name, d.department_name
from employees e
left join departments d on d.department_id = e.department_id;

select e.employee_name, d.department_name
from employees e
left join departments d on d.department_id = e.department_id
union
select e.employee_name, d.department_name
from employees e
right join departments d on d.department_id = e.department_id;

select employee_name, project_id
from employees
join projects;


select e1.employee_name as employee, e2.employee_name as colleague, d.department_name
from employees e1
join employees e2 on 
e1.department_id = e2.department_id 
and 
e1.employee_id < e2.employee_id
join departments d on d.department_id = e1.department_id;