-- 1_Data_base_and_table_creation
Create database Employee;

use employee;

create table Departments (
department_id int primary key,
department_name varchar(30)
);

create table location(
location_id int primary key,
location_name varchar(50)
);

create table employees(
employee_id int primary key,
employee_name varchar(30),
gender enum('M','F'),
age int,
hire_date date,
designation varchar(100),
salary decimal(10,2),
department_id int,
location_id int,
foreign key (department_id) references Departments(department_id),
foreign key (location_id) references location (location_id)
);



-- 2_table_alteration
alter table employees
add column email varchar(100);

alter table employees
modify column designation varchar (200);

alter table employees
drop column age;

alter table employees
rename column hire_date to date_of_joining;

-- 3_table_renaming 
rename table departments to departments_info;

rename table location to locations;



-- 4_table_truncation 
truncate table employees;



-- 5_Data_base_and_table_droping
drop table employees;

drop database employee;



-- constrants
-- 1_table_recreation
-- 2_departments_table
alter table departments_info
modify department_name varchar(30) not null;



-- 3_location_table
alter table locations
add constraint inc_location primary key auto_increment (loaction_id);

alter table locations
modify	location_name varchar(50) not null unique;

-- 4_employees_table
alter table employees
modify employee_name varchar(30) not null;

alter table employees
add constraint only_m_f check (gender = "m" or "f");

alter table employees
add constraint age_bar check (age>=18);

ALTER TABLE employees.employee
ALTER COLUMN date_of_joining SET DEFAULT (CURRENT_DATE);
