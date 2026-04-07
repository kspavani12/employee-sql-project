create database employee_db;
use employee_db;
create table departments(
dept_id int primary key,
dept_name varchar(50)
);
create table employees(
emp_id int primary key,
emp_name varchar(50),
age int,
gender varchar(10),
dept_id int,
salary decimal(10,2),
joining_date date,
foreign key(dept_id) references departments(dept_id)
);
insert into departments values
(1,'HR'),
(2,'IT'),
(3,'Sales'),
(4,'Finance');

insert into employees values
(101,'amit',28,'Male',2,50000,'2022-01-15'),
(102,'priya',26,'Female',1,40000,'2021-03-10'),
(103,'rahul',30,'Male',3,45000,'2020-07-22'),
(104,'sneha',27,'Female',2,55000,'2023-02-01'),
(105,'kiran',35,'Male',4,60000,'2019-11-11'),
(106,'anjali',29,'Female',3,48000,'2022-05-19');

select* from employees;

select emp_name,salary
from employees
where salary>=50000;

select* from employees
where dept_id=2;

select e.emp_name,d.dept_name,e.salary
from employees e
join departments d
on e.dept_id=d.dept_id;

select avg(salary) as avg_salary
from employees;

select d.dept_name, avg(e.salary) as avg_salary
from employees e
join departments d
on e.dept_id=d.dept_id
group by d.dept_name;

select max(salary) 
from employees;

select emp_name,salary
from employees
order by salary desc
limit 3;

select d.dept_name,count(*) as total_employees
from employees e
join departments d
on e.dept_id=d.dept_id
group by d.dept_name;

select emp_name,joining_date
from employees
where joining_date>'2022-01-01';



