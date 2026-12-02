-- drop table commands
set serveroutput on;
DROP TABLE enrollments;
DROP TABLE students;
DROP TABLE courses;
DROP TABLE departments;
-- create tables commands
create table departments(departmentID int primary key, departmentName varchar(30));
create table students(studentID int primary key, FirstName varchar(30), LastName varchar(30),
email varchar(30), departmentID int, foreign key(departmentID) references
departments(departmentID));

create table courses(courseID int primary key, courseName varchar(30), credits int,
departmentID int, foreign key(departmentID) references departments(departmentID));
create table enrollments(enrollmentID int primary key, studentID int, courseID int, grade
varchar(5),foreign key (studentID)references students(studentID),foreign key (courseID)
references courses(courseID));
-- drop sequence commands
drop sequence stu_id;
drop sequence cou_id;
drop sequence enroll_id;
drop sequence dep_id;
-- create sequence commands
create sequence stu_id start with 1;
create sequence cou_id start with 601;
create sequence enroll_id start with 1001;
create sequence dep_id start with 101;
-- inserting data into department table
insert into departments values(dep_id.nextval, 'IS');
insert into departments values(dep_id.nextval, 'CS');
insert into departments values(dep_id.nextval, 'MATH');
insert into departments values(dep_id.nextval, 'BIO');

-- helper function for finding department id
create or replace function find_department_id(dep_name departments.departmentName%type)
return int
as
d_id departments.departmentID%type;
begin
select departmentID into d_id from departments where departmentName=dep_name;
return d_id;
EXCEPTION
WHEN NO_DATA_FOUND THEN
DBMS_OUTPUT.PUT_LINE('No department id found.');
return -1;
WHEN OTHERS THEN
DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
return -1;
end;
-- end of find_department_id function

/
-- helper function for finding course id

create or replace function find_course_id(c_name courses.coursename%type, d_name
departments.departmentname%type)
return int
as
c_id courses.courseid%type;
begin

select courseid into c_id from courses,departments where
courses.departmentid=departments.departmentid and coursename = c_name and
departmentname = d_name;
return c_id;
exception
when No_data_found then
dbms_output.put_line('no course id found');
return -1;
WHEN OTHERS THEN
DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
return -1;
end;
-- end of find_course_id function
/
-- helper function for finding Student id

create or replace function find_student_id(stu_email students.email%type)
return int
as
s_id students.studentID%type;
begin
select studentID into s_id from students where email=stu_email;
return s_id;
Exception
WHEN NO_DATA_FOUND THEN
DBMS_OUTPUT.PUT_LINE('No student id found.');
return -1;
WHEN OTHERS THEN
DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
return -1;
end;

-- end of find_student_id function
/
-- Inserting values into course table

insert into courses values(cou_id.nextval,'IS 410',3,find_department_id('IS'));
insert into courses values(cou_id.nextval,'IS 420',3,find_department_id('IS'));
insert into courses values(cou_id.nextval,'IS 436',3,find_department_id('IS'));
insert into courses values(cou_id.nextval,'CMSC 202',3,find_department_id('CS'));
insert into courses values(cou_id.nextval,'CMSC 461',3,find_department_id('CS'));
insert into courses values(cou_id.nextval,'CMSC 447',3,find_department_id('CS'));
insert into courses values(cou_id.nextval,'MATH 100',3,find_department_id('MATH'));
insert into courses values(cou_id.nextval,'MATH 151',3,find_department_id('MATH'));
insert into courses values(cou_id.nextval,'MATH 300',3,find_department_id('MATH'));
insert into courses values(cou_id.nextval,'IS 610',3,find_department_id('IS'));
insert into courses values(cou_id.nextval,'IS 620',3,find_department_id('IS'));
insert into courses values(cou_id.nextval,'IS 700',2,find_department_id('IS'));
insert into courses values(cou_id.nextval,'CMSC 632',3,find_department_id('CS'));
insert into courses values(cou_id.nextval,'CMSC 620',3,find_department_id('CS'));
insert into courses values(cou_id.nextval,'CMSC 700',2,find_department_id('CS'));
insert into courses values(cou_id.nextval,'BIO 202',2,find_department_id('BIO'));
insert into courses values(cou_id.nextval,'BIO 402',3,find_department_id('BIO'));
insert into courses values(cou_id.nextval,'BIO 602',3,find_department_id('BIO'));
insert into courses values(cou_id.nextval,'BIO 700',2,find_department_id('BIO'));
-- end of inserting values into course table
/
-- beginning for Add_Student stored procedure

create or replace procedure Add_Student(sf_name students.FirstName%type, sl_name
students.LastName%type,s_email students.email%type, d_name
departments.departmentName%type)
is
de_id departments.departmentID%type;
No_department exception;

begin
-- using helper function we are getting the department id
de_id := find_department_id(d_name);
-- inserting students values into student table
if de_id >0 then
insert into students values(stu_id.nextval,sf_name,sl_name,s_email,de_id);
dbms_output.put_line(sf_name || ' ' || sl_name || ' is been added to student table');
else
-- when department id not found
raise No_department;
end if;
EXCEPTION
when No_department then
dbms_output.put_line('Department ID not found');
when others then
dbms_output.put_line('Unexpected error: ' || sqlerrm);
end;
-- end for Add_Student stored procedure
/
-- Beginning of enroll_student stored procedure
create or replace procedure enroll_student( s_id Students.studentID%type, c_id
courses.courseID%type)
is

iexists number;
begin
select count(*) into iexists from enrollments where studentID = s_id and courseID = c_id;
if iexists = 0 then
-- inserting values into enrollments table
insert into enrollments (enrollmentID, studentID, courseID) values (enroll_id.nextval,s_id,c_id);
dbms_output.put_line(s_id || ' this student has been enrolled into ' || c_id || ' this course.');

end if;
EXCEPTION
when others then
dbms_output.put_line('Error enrolling student: ' || sqlerrm);

end;
-- End of enroll_student stored procedure
/
--PL/SQL block for D1- Scenario1 (1-10)
begin
Add_Student('Collin','Cabobs','cabobs@gmail.com','IS');
Add_Student('Isaac','Istiq','istiq@gmail.com','IS');
Add_Student('Abel','Apron','apron@gmail.com','CS');
Add_Student('Ian','Iansson','iansson@gmail.com','CS');
Add_Student('Dick','Disney','Disney@gmail.com','IS');
Add_Student('Mary','Myrtle','myrtle@gmail.com','MATH');
Add_Student('Mary','Molley','molley@gmail.com','MATH');

Add_Student('Mark','Miser','miser@gmail.com','MATH');
Add_Student('Bruce','Benjie','benjie@gmail.com','BIO');
Add_Student('Bandu','Bindu','bindu@gmail.com','BIO');
end;
-- using Add_student stored procedure we have inserted the values into student table
/
-- printing all the student table values to validate the insert operation
-- 11
select * from Students;
/

-- PL/SQL block for D1 - Scenario 1 - (12 - 15)
DECLARE
s_id Students.studentID%TYPE;
c_id Courses.courseID%TYPE;
d_name departments.departmentname%TYPE;
No_Course EXCEPTION;
CURSOR c1(dept_name departments.departmentname%TYPE) IS
SELECT courseID FROM Courses,departments WHERE Courses.departmentid =
departments.departmentid and departments.departmentname=dept_name;
begin
-- 12 inserting enrollment of Mary Myrtle into MATH 100, MATH 151 and MATH 300
select studentID into s_id from Students where FirstName = 'Mary' and LastName = 'Myrtle';
c_id:= find_course_id('MATH 100','MATH');
if c_id > 0 then
enroll_student(s_id,c_id);
else
raise No_Course;
end if;
c_id:= find_course_id('MATH 151','MATH');
if c_id > 0 then

enroll_student(s_id,c_id);
else
raise No_Course;
end if;
c_id:= find_course_id('MATH 300','MATH');
if c_id > 0 then
enroll_student(s_id,c_id);
else
raise No_Course;
end if;
-- 13 inserting enrollment of Mark Miser into all MATH courses using cursor
select studentID into s_id from Students where FirstName = 'Mark' and LastName = 'Miser';
for item in c1('MATH')
loop
enroll_student(s_id,item.courseID);
end loop;
-- 14 inserting enrollment of Collin Cabobs into all IS courses using cursor
select studentID into s_id from Students where FirstName = 'Collin' and LastName = 'Cabobs';
for item in c1('IS')
loop
enroll_student(s_id,item.courseID);
end loop;
-- 15 inserting enrollment of Abel Apron into all CMSC courses using cursor
select studentID into s_id from Students where FirstName = 'Abel' and LastName = 'Apron';
select DISTINCT departmentname into d_name from courses,departments where
courses.departmentid=departments.departmentid and courses.coursename like 'CMSC%';
for item in c1(d_name)
loop
enroll_student(s_id,item.courseID);
end loop;
exception
when No_data_found then

dbms_output.put_line('no student / course found');
when No_Course then
dbms_output.put_line('Course ID not found');
WHEN OTHERS THEN
DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
end;
-- end of PL/SQL block
/

-- end of D1
/

-- start of Assign_grade() procedure
create or replace procedure Assign_Grade(s_id students.studentID%type, c_id
courses.courseID%type, ngrade enrollments.grade%type)
is
enrolid enrollments.enrollmentID%type;
begin
select count(*) into enrolid from enrollments where studentID=s_id and courseID=c_id;
if enrolid > 0 then
update enrollments set grade = ngrade where studentID=s_id and courseID=c_id;
dbms_output.put_line(s_id ||' ' || c_id || ' Grade updated');
else
DBMS_OUTPUT.PUT_LINE(s_id || ' Student is not enrolled in this course.');
end if;
exception
WHEN NO_DATA_FOUND THEN
DBMS_OUTPUT.PUT_LINE(s_id || ' Student is not enrolled in this course.');

WHEN OTHERS THEN
DBMS_OUTPUT.PUT_LINE('An error occurred: ' || SQLERRM);
end;
-- end of Assign_grade() procedure
/
-- anonymous block for questions 16 to 37
declare
stu_id students.studentID%type;
cor_id courses.courseID%type;
d_name departments.departmentname%type;
no_Student exception;
no_course exception;
begin

stu_id := find_student_id('cabobs@gmail.com');
if stu_id>0 then
cor_id := find_course_id('IS 410','IS');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'A');
else
raise no_course;
end if;
cor_id := find_course_id('IS 420','IS');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'A');
else
raise no_course;
end if;
cor_id := find_course_id('IS 436','IS');

if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'B');
else
raise no_course;
end if;
else
raise no_student;
end if;

stu_id := find_student_id('istiq@gmail.com');
if stu_id>0 then
cor_id := find_course_id('IS 410','IS');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'C');
else
raise no_course;
end if;
else
raise no_student;
end if;

stu_id := find_student_id('Disney@gmail.com');
if stu_id > 0 then
cor_id:= find_course_id('MATH 100','MATH');
if cor_id > 0 then
enroll_student(stu_id,cor_id);
else
raise no_course;
end if;
else
raise no_student;
end if;
stu_id := find_student_id('cabobs@gmail.com');

if stu_id > 0 then
cor_id:= find_course_id('MATH 100','MATH');
if cor_id > 0 then
enroll_student(stu_id,cor_id);
else
raise no_course;
end if;
else
raise no_student;
end if;
stu_id := find_student_id('bindu@gmail.com');
if stu_id > 0 then
cor_id:= find_course_id('MATH 100','MATH');
if cor_id > 0 then
enroll_student(stu_id,cor_id);
else
raise no_course;
end if;
else
raise no_student;
end if;

stu_id := find_student_id('apron@gmail.com');
if stu_id > 0 then
cor_id:= find_course_id('MATH 100','MATH');
if cor_id > 0 then
enroll_student(stu_id,cor_id);
else
raise no_course;
end if;
else
raise no_student;
end if;
stu_id := find_student_id('Disney@gmail.com');
if stu_id > 0 then
cor_id:= find_course_id('IS 610','IS');
if cor_id > 0 then
enroll_student(stu_id,cor_id);
else
raise no_course;
end if;

cor_id:= find_course_id('IS 620','IS');
if cor_id > 0 then
enroll_student(stu_id,cor_id);
else
raise no_course;
end if;
cor_id:= find_course_id('IS 700','IS');
if cor_id > 0 then
enroll_student(stu_id,cor_id);
else
raise no_course;
end if;

cor_id := find_course_id('IS 610','IS');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'C');
else
raise no_course;
end if;
cor_id := find_course_id('IS 620','IS');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'B');
else
raise no_course;
end if;
cor_id := find_course_id('IS 700','IS');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'B');
else
raise no_course;

end if;
else
raise no_student;
end if;
select studentID into stu_id from Students where FirstName = 'Collin' and LastName = 'Cabobs';
cor_id:= find_course_id('IS 700','IS');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'C');
else
raise no_course;
end if;
stu_id := find_student_id('bindu@gmail.com');
if stu_id > 0 then
cor_id:= find_course_id('BIO 602','BIO');
if cor_id > 0 then
enroll_student(stu_id,cor_id);
Assign_Grade(stu_id,cor_id,'B');
else
raise no_course;
end if;
else
raise no_student;
end if;
stu_id := find_student_id('cabobs@gmail.com');
if stu_id > 0 then
cor_id:= find_course_id('MATH 100','MATH');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'A');
else
raise no_course;
end if;
else

raise no_student;
end if;
stu_id := find_student_id('bindu@gmail.com');
if stu_id > 0 then
cor_id:= find_course_id('MATH 100','MATH');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'B');
else
raise no_course;
end if;
else
raise no_student;
end if;
stu_id := find_student_id('apron@gmail.com');
if stu_id > 0 then
cor_id:= find_course_id('MATH 100','MATH');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'B');
else
raise no_course;
end if;
select DISTINCT departmentname into d_name from courses,departments where
courses.departmentid=departments.departmentid and courses.coursename like 'CMSC%';
cor_id:= find_course_id('CMSC 202',d_name);
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'A');
else
raise no_course;
end if;
else
raise no_student;
end if;

select studentID into stu_id from Students where FirstName = 'Mary' and LastName = 'Myrtle';
cor_id:= find_course_id('MATH 100','MATH');
if cor_id > 0 then
Assign_Grade(stu_id,cor_id,'A');
else
raise no_course;
end if;
exception
when no_student then
dbms_output.put_line('Student not found.');
when no_course then
dbms_output.put_line('Course not found.');
when others then
dbms_output.put_line('Unexpected error: ' || sqlerrm);

end;
-- end of anonymous block for 16 to 37
/
-- start of students_in_course() procedure
create or replace procedure students_in_course(c_id courses.courseID%type)
is
c_name courses.coursename%type;
credits courses.credits%type;
d_id courses.departmentID%type;
dname departments.departmentname%type;
cursor c1 is select students.firstname, students.lastname, students.email, courses.departmentid
from students,enrollments,courses where students.studentid = enrollments.studentid and
enrollments.courseID = courses.courseID and courses.courseid=c_id;
cursor c2 is select departments.departmentname,count(*) from students, enrollments,
departments where students.studentid=enrollments.studentid and
departments.departmentid=students.departmentid and enrollments.courseid=c_id group by
departments.departmentname;
fname students.firstname%type;
lname students.lastname%type;

email students.email%type;
did students.departmentid%type;
count_st number;
begin
select coursename, credits, departmentid into c_name,credits,d_id from courses where
courseid=c_id;
select departmentname into dname from departments where departmentid=d_id;
dbms_output.put_line(c_name || ' ' || credits || ' ' || d_id || ' ' ||dname);
open c1;
loop
fetch c1 into fname,lname,email,did;
exit when c1%NOTFOUND;
dbms_output.put_line(fname || ' ' || lname || ' ' || email || ' ' ||did);
end loop;
close c1;
open c2;
loop
fetch c2 into dname,count_st;
exit when c2%NOTFOUND;
dbms_output.put_line(dname || ' ' || count_st);
end loop;
close c2;
exception
when no_data_found then
dbms_output.put_line('no students for this course id' || c_id);
when too_many_rows then
dbms_output.put_line('multiple rows found');
when others then
dbms_output.put_line('an unexpected error occurred ' || sqlerrm);
end;
-- end of students_in_course() procedure;
/
-- Anonymous block for calling students_in_course() procedure for question 38
declare
cid courses.courseid%type;

nocourse exception;
begin
cid:= find_course_id('MATH 100','MATH');
if cid>0 then
students_in_course(cid);
else
raise nocourse;
end if;
exception
when nocourse then
dbms_output.put_line('Course not found.');
end;
-- end of anonymous block for question 38
/
-- start of course_average() function which returns average value
create or replace function course_average(c_id courses.courseID%type)
return number
as
final_grade number;
begin
select avg( case grade
when 'A' then 4
when 'B' then 3
when 'C' then 2
when 'D' then 1
when 'F' then 0
else NULL
end) into final_grade from enrollments where courseid =c_id;
return final_grade;
exception
when no_data_found then
dbms_output.put_line('no grades for this course id' || c_id);

return -1;
when too_many_rows then
dbms_output.put_line('multiple rows found');
return -1;
when others then
dbms_output.put_line('Unexpected error ' || sqlerrm);
return -1;
end;
-- end of course_average() function
/
-- Anonymous code block for course_average() function for question 39
declare
avg_grade number;
c_id courses.courseID%type;
nograde exception;
nocourse exception;
begin
c_id := find_course_id('MATH 100','MATH');
if c_id>0 then
avg_grade := course_average(c_id);
if avg_grade > 0 then
dbms_output.put_line('Average grade for MATH 100 is ' || avg_grade);
else
raise nograde;
end if;
else
raise nocourse;
end if;
c_id := find_course_id('IS 610','IS');
if c_id>0 then
avg_grade := course_average(c_id);
if avg_grade > 0 then
dbms_output.put_line('Average grade for IS 610 is ' || avg_grade);
else
raise nograde;
end if;

else
raise nocourse;
end if;
c_id := find_course_id('IS 620','IS');
if c_id>0 then
avg_grade := course_average(c_id);
if avg_grade > 0 then
dbms_output.put_line('Average grade for IS 620 is ' || avg_grade);
else
raise nograde;
end if;
else
raise nocourse;
end if;
c_id := find_course_id('IS 700','IS');
if c_id>0 then
avg_grade := course_average(c_id);
if avg_grade > 0 then
dbms_output.put_line('Average grade for IS 700 is ' || avg_grade);
else
raise nograde;
end if;
else
raise nocourse;
end if;
c_id := find_course_id('BIO 602','BIO');
if c_id>0 then
avg_grade := course_average(c_id);
if avg_grade > 0 then
dbms_output.put_line('Average grade for BIO 602 is ' || avg_grade);
else
raise nograde;
end if;
else
raise nocourse;
end if;
c_id := find_course_id('CMSC 202','CS');
if c_id>0 then
avg_grade := course_average(c_id);
if avg_grade > 0 then

dbms_output.put_line('Average grade for CMSC 202 is ' || avg_grade);
else
raise nograde;
end if;
else
raise nocourse;
end if;
exception
when nocourse then
dbms_output.put_line('No course id found');
when nograde then
dbms_output.put_line('No valid grades found for this course id');
end;
-- end of code block for question 39
-- end of the scenario 2
/
select * from enrollments;
