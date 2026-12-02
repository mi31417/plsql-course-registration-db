# University Course Registration Database (Oracle PL/SQL)

A relational database that manages departments, students, courses, enrollments and grades for a university, with the business logic built into **PL/SQL stored procedures and functions** instead of ad-hoc SQL.

*IS 620 Advanced Database Projects, UMBC.*

---

## Schema

| Table | Key columns | Relationships |
|---|---|---|
| `departments` | departmentID, departmentName | |
| `students` | studentID, first/last name, email | belongs to a department |
| `courses` | courseID, courseName, credits | offered by a department |
| `enrollments` | enrollmentID, grade | links a student to a course |

Primary and foreign keys enforce data integrity, and **sequences** generate IDs automatically (students from 1, courses from 601, enrollments from 1001, departments from 101).

## Stored procedures

| Procedure | What it does |
|---|---|
| `Add_Student` | Adds a student to a department by name, looking up the department ID and raising an error if it doesn't exist |
| `Enroll_Student` | Enrolls a student in a course after validating both IDs |
| `Assign_Grade` | Records a student's grade for a course |
| `Students_In_Course` | Lists every student enrolled in a course, using a cursor |

## Helper functions

| Function | Returns |
|---|---|
| `find_department_id` | Department ID from a department name |
| `find_course_id` | Course ID from a course name and department |
| `find_student_id` | Student ID from an email address |
| `course_average` | Average grade for a course |

## Techniques used

- **Parameterized cursors** to loop over results, for example enrolling a student in every course in a department
- **Exception handling** with built-in exceptions (`NO_DATA_FOUND`, `OTHERS`) and custom ones (such as `No_Course` and `No_department`), so invalid input produces clear messages instead of crashes
- **Anchored types** (`%TYPE`) so procedures stay correct if column definitions change
- **Reusable helper functions** called inside `INSERT` statements and procedures
- **Aggregate reporting** with cursors, such as student counts per department

## Example

```sql
BEGIN
  Add_Student('Mary', 'Myrtle', 'myrtle@gmail.com', 'MATH');
  Enroll_Student(find_student_id('myrtle@gmail.com'),
                 find_course_id('MATH 151', 'MATH'));
END;
/
```
## Screenshots

**Adding students with `Add_Student`**
![Add_Student output](screenshots/01_add_student_output.png)

**Enrolling students with `Enroll_Student`**
![Enroll_Student output](screenshots/03_enroll_student_output.png)

**Course averages with `course_average`**
![Course average output](screenshots/08_course_average_output.png)
## Files

- `course_registration.sql`: full script (tables, sequences, sample data, functions, procedures and test blocks)
- `screenshots/`: execution output showing each procedure working, with tables before and after

## Run it

1. Open Oracle SQL Developer (or Oracle Live SQL)
2. Run `SET SERVEROUTPUT ON;`
3. Run `course_registration.sql` from top to bottom

## Tech

Oracle Database, SQL, PL/SQL, Oracle SQL Developer
