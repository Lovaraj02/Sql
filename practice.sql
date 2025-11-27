use SchoolDb;

-- Basic Aggregate Functions

-- Find the total number of students in the students table.
	SELECT COUNT(*) FROM STUDENTS;
-- Find the average age of all students.
	SELECT AVG(AGE) FROM STUDENTS;
-- Find the maximum and minimum age among students.
	SELECT MAX(AGE), MIN(AGE) FROM STUDENTS;
-- Find the total number of teachers in the teachers table.
	SELECT COUNT(*) FROM TEACHERS;
    
    
  --   Aggregate Functions with WHERE

-- Find the average age of students who are in grade 'A'.
	SELECT AVG(AGE) FROM STUDENTS WHERE GRADE = 'A+';
-- Count how many students are older than 15 years.
	SELECT COUNT(*) FROM STUDENTS WHERE AGE > 15;
-- Find how many teachers teach the subject 'Mathematics'.
	SELECT COUNT(*) FROM TEACHERS WHERE SUBJECT = 'Mathematics';
-- Find the total number of students whose names start with the letter 'R'
	SELECT COUNT(*) FROM STUDENTS WHERE NAME LIKE 'R%';




-- Aggregate Functions with GROUP BY

-- Find the number of students in each grade.
	SELECT GRADE, COUNT(*) FROM STUDENTS GROUP BY GRADE;
-- Find the average age of students in each grade.
	SELECT GRADE, AVG(AGE) FROM STUDENTS GROUP BY GRADE; 
-- Find the number of teachers per subject.
	SELECT NAME,SUBJECT, COUNT(*) FROM TEACHERS GROUP BY SUBJECT, NAME;
-- Find the total number of students grouped by grade where grade starts with 'B'.
	SELECT GRADE, COUNT(*) FROM STUDENTS WHERE GRADE LIKE 'B%' group by GRADE;






-- Using HAVING Clause

-- Find grades that have more than 5 students.
	SELECT GRADE, COUNT(*) FROM STUDENTS group by GRADE having COUNT(*)>5;
    
-- Find grades where the average age of students is greater than 16.
	SELECT AVG(AGE) FROM STUDENTS group by GRADE HAVING AVG(AGE)>16;
-- Find subjects that are taught by more than one teacher.
	SELECT SUBJECT, COUNT(*) FROM TEACHERS GROUP BY SUBJECT having COUNT(*)>1;
-- Find grades that have less than 3 students.
SELECT GRADE, COUNT(*) FROM STUDENTS group by GRADE HAVING COUNT(*) < 3;






-- Combined WHERE + GROUP BY + HAVING

-- Find the average age of students in each grade where students are older than 14, and display only those grades where the average age is greater than 16.

-- Find subjects that have more than 2 teachers whose names start with 'S'.

-- Find grades with at least one student younger than 12.

-- Find the number of students per grade where grade is not 'C' and show only grades having more than 4 students.