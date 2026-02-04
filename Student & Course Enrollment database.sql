create database Student_Course_Enrollements;
use Student_Course_Enrollements;
create table students(student_id int primary key,name varchar(30) not null,city varchar (30));
create table courses(course_id int primary key,course_name varchar(30) default "basic");
create table enrollements(Enroll_id int primary key,student_id int,course_id int,Enrollement_date date,foreign key(student_id)references students(student_id),foreign key (course_id)references courses(course_id));
insert into students values (111,'pranay','yavatmal'),(112,'rahul','mumbai'),(113,'rajesh','pune'),(114,'ram','delhi'),(115,'keshav','hydrabad');
insert into courses values (9876,'java'),(8765,'python'),(7654,'react.Js'),(6543,'mearn Stack'),(54321,'MongoDb');
insert into  enrollements values (123,111,6543,'2026-01-26'),(234,114,6543,'2024-12-26'),(345,115,9876,'2023-05-12'),(456,111,7654,'2025-12-06'),(567,113,7654,'2026-02-03');

-- Write a query to show: Student name + course name
select s.name as student,
c.course_name
from students s 
join enrollements e on s.student_id=e.student_id
join courses c on e.course_id =c.course_id;

-- query to Find students not enrolled in any course.
select s.name 
from students s 
left join enrollements e on s.student_id=e.student_id
where e.enroll_id is null;