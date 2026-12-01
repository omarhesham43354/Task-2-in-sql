create database companyDB
use companyDB
go
create schema sales

create table sales.employees
(
	employees_id int identity primary key,
	first_name varchar(20),
	last_name varchar(20),
	salary decimal,
)
Alter table sales.employees
add hire_date date


-- 1
select *
from [sales].[employees]

-- 2
select first_name , last_name
from [sales].[employees]

-- 3
select first_name +' '+ last_name fullname
from [sales].[employees]

-- 4
select salary,
	Avg(salary)
from [sales].[employees]
group by

-- 5
select *
from [sales].[employees]
where salary > 50000

-- 6
select *
from [sales].[employees]
where hire_date like '2020%'

--7
select *
from [sales].[employees]
where last_name like 'S%'

--8
select Top 10 * 
from [sales].[employees]

-- 9
select *
from [sales].[employees]
where salary between 50000  and 60000

-- 10
select *
from [sales].[employees]
where first_name like '%man%' OR last_name like '%man%'

-- 11
select *
from [sales].[employees]
where hire_date is NULL


-- 12
select *
from [sales].[employees]
where salary in (40000 , 45000 , 50000)

-- 13
select *
from [sales].[employees]
where hire_date between '2020-1-1' AND '2021-1-1'

-- 14
select *
from [sales].[employees]
order by salary desc

-- 15
select Top 5 *
from [sales].[employees]
order by last_name

-- 16
select *
from [sales].[employees]
where salary > 55000 AND hire_date like '2020%'

-- 17
select *
from [sales].[employees]
where first_name = 'jane' OR first_name = 'john'

-- 18
select *
from [sales].[employees]
where salary <= 55000 AND hire_date = '2022-1-1'

-- 19
select *
from [sales].[employees]
where salary > (select Avg(salary) From Sales.employees)

-- 20
select * 
from Sales.employees
order by salary desc
OFFSET 2 rows 
fetch next 5 rows only

-- 21
select * 
from Sales.employees
where hire_date > '2021-01-01'
order by  first_name , last_name 

-- 22

select * 
from Sales.employees
where salary > 50000 AND last_name NOT LIKE 'A%';

-- 23
select * 
from Sales.employees
where salary is NOT NULL;

--24
select * 
from Sales.employees
where (first_name like '%e%' OR first_name like '%i%' 
       OR last_name like '%e%' OR last_name like '%i%')
  AND salary > 45000

  -- 25
  create table Sales.departments
  (
    department_id int primary key,
    department_name varchar(100),
    manager_id int,
    foreign key (manager_id) references Sales.employees(employees_id)
 )

 --26
alter table Sales.employees
add department_id int

alter table Sales.employees
add constraint fk_emp_dept
foreign key (department_id) references Sales.departments(department_id);

-- 27
select e.*, d.department_name
from Sales.employees e
join Sales.departments d
on e.department_id = d.department_id;

-- 28
select e.*
from Sales.employees e
left join Sales.departments d
on e.department_id = d.department_id
where e.department_id is null;

-- 29
select d.department_name,
count(e.employees_id)  employee_count
from Sales.departments d
left join Sales.employees e
on d.department_id = e.department_id
group by d.department_name;

-- 30
select d.department_name, e.first_name, e.last_name, e.salary
from Sales.employees e
join Sales.departments d
on e.department_id = d.department_id
where e.salary = 
(
    select max(e2.salary)
    from Sales.employees e2
    where e2.department_id = e.department_id
)
---------------------------------------------------

create table Employees (
    Id int primary key identity(1,1),
    first_name varchar(50),
    last_name varchar(50),
    salary decimal(10, 2)
)

create procedure Get_All_Employees
as begin
    select * from Employees;
end

create procedure GetHighSalaryEmployees
    @MinSalary decimal(10, 2)
as
begin
    select * from Employees
    where Salary > @MinSalary;
end

create procedure AddEmployee
    @FirstName varchar(50),
    @LastName varchar(50),
    @Salary decimal(10, 2)
as begin
    insert into Employees (FirstName, LastName, Salary)
    values (@FirstName, @LastName, @Salary);
end

create table EmployeeLog (
    Id int primary key identity(1,1),
    EmployeeId int,
    Action varchar(50),
    ActionDate datetime
)

create trigger trg_AfterInsertEmployee
on Employees
after insert
as
begin
    insert into EmployeeLog (EmployeeId, Action, ActionDate)
    select Id, 'insert', getdate()
    from inserted;
end;
