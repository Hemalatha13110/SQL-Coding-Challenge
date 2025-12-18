create database university;
Use university;

create table departments(
department_id int primary key,
department_name varchar(50)
);

create table courses(
course_id int primary key,
course_name varchar(50),
department_id int,
foreign key (department_id) references departments(department_id)
);

create table students(
student_id int primary key,
student_name varchar(50),
email varchar(100),
course_id int,
gpa decimal(3,2),
status varchar(20),
foreign key (course_id) references courses(course_id)
);

create table grades(
student_id int,
course_id int,
grade char(2),
Primary key (student_id, course_id),
foreign key (student_id) references students(student_id),
foreign key (course_id) references courses(course_id)
);

insert into departments values
(1, 'Computer Science'),
(2, 'Mathematics'),
(3, 'Economics'),
(4, 'Econometrics');

insert into courses values
(101, 'Data Structures', 1),
(102, 'Algorithms', 1),
(103, 'Microeconomics', 3),
(104, 'Calculus I', 2),
(105, 'Econometrics I', 4);

insert into students values
(1, 'Aarav', 'aarav@email.com', 101, 3.5, 'Active'),
(2, 'Riya', 'riya@email.com', 102, 2.8, 'Active'),
(3, 'Karthik', 'karthik@email.com', 101, 3.9, 'Inactive'),
(4, 'Sneha', 'sneha@email.com', 103, 2.5, 'Active'),
(5, 'Ananya', 'ananya@email.com', 104, 4.0, 'Active'),
(6, 'Vikram', 'vikram@email.com', 105, 3.2, 'Active'),
(7, 'Meera', 'meera@email.com', 103, 3.7, 'Inactive'),
(8, 'Ishaan', 'ishaan@email.com', 104, 3.8, 'Active'),
(9, 'Diya', 'diya@email.com', 102, 2.9, 'Active'),
(10, 'Arjun', 'arjun@email.com', 105, 3.0, 'Active');

insert into grades values
(1, 101, 'A'),
(2, 102, 'B'),
(3, 101, 'A+'),
(4, 103, 'C'),
(5, 104, 'A'),
(6, 105, 'B+'),
(7, 103, 'A-'),
(8, 104, 'A'),
(9, 102, 'C+'),
(10, 105, 'B');

select distinct department_name
from departments;

select *
from students
where email is null;

select *
from students
where email is not null;

select *
from students
where course_id in (101, 103, 105);

select *
from students
where gpa between 3.0 and 4.0;

select *
from students
where gpa not between 2.5 and 3.5;