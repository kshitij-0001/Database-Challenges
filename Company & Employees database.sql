-- Challenge 2: Company & Employees database

create database Company_And_Employee;
use Company_And_Employee;
create table company(company_Id int primary key,company_name varchar (50) not null);
create table employee (emp_id int primary key,emp_name varchar(30),salary double default 10000.00,company_Id int ,foreign key (company_Id) references company (company_Id) );
insert into company values (123,'HCL'),(134,'enfosys'),(833,'google'),(186,'TCS'),(965,'microsoft');
insert into employee values (5236,'kshitij',90000.00,833),(4566,'rahul',50000.00,833),(7845,'Roshan',80000.00,965),(2345,'abhijit',70000.00,134),(9462,'nayan',70000.00,186),(1256,'nayan',50000.00,186);

-- List employees working in each company
select e.emp_name,c.company_name
from employee e
join company c  on e.company_id=c.company_id;

-- Find companies with no employees
select c.company_name
from company c 
right join employee e on c.company_id=e.company_id;

-- Show company name + total salary paid
select c.company_name,sum(e.salary) as total_salary
from company c 
inner join employee e on c.company_id=e.company_id
group by c.company_name;