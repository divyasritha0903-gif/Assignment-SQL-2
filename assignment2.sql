--ASSIGMENT 2: STUDENT MANAGEMENT DATABASE
--1. CREATING TABLE
create table student(
studentid int identity(1,1) primary key ,
firstname varchar(50) not null,
lastname varchar(50) not null,
dob date not null,
gender char(1) check(gender in('m','f')),
marks int check(marks between 0 and 100),
admissiondate datetime default getdate()
)

--2. INSERTING 7 RECORDS
insert into student
(Firstname,Lastname,dob,gender,marks,admissiondate)
Values( 'Majnu','wilson','2001-03-02','F',45,'2025-09-03 14:30:00'),
('William','rox','2002-02-02','m',67,default),
('Patrick','max','2007-06-06','m',89,'2023-12-03 14:30:34'),
('Watson','matrix','2004-03-12','m',40,'2024-09-03 14:50:00'), 
('Charles','edward','2017-05-08','f',56,default), 
('Melina','glandi','2003-01-05','f',26,'2023-09-03 14:30:29'),
('Gloria','ariana','2000-04-07','f',99,default)

select * from student

--3. CREATING BACKUP TABLE
select * into backup_student from student
select *from backup_student

--4. APPLY DATE FUNCTION 
--i) DISPLAY STU AGE
select *from student where year(dob)<=2006

--ii) EXTRACT YEAR AND MONTH FROM ADMISSION DATE
select year(admissiondate),
month(admissiondate) from student

--iii)DISPLAY STU. ADMITTED IN LAST 30 DAYS
SELECT *FROM student WHERE admissiondate >= GETDATE() - 30

--5.  APPLY AGGREGATE FUNCTIONS 
--i) FINDING MAX,MIN AND AVG MARKS
SELECT MAX(marks) AS maxmark FROM student
SELECT MIN(marks) AS Minmark FROM student
SELECT AVG(marks) FROM student

--ii)COUNT THE NO. OF M'S AND F'S
SELECT count(gender) AS female FROM student where gender='f'
SELECT count(gender) AS male FROM student where gender='m'

--iii)FINDING THE NUMBER OF STU BORN AFTER 2000'S
SELECT count(dob) FROM student where dob>='2000'
