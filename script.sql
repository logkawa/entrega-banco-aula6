--q1
GRANT SELECT (ID, name, dept_name)
ON INSTRUCTOR
TO User_B;

GRANT SELECT (ID, course_id, sec_id, semester, year)
ON TAKES
TO User_B;
--q2
GRANT SELECT (course_id, sec_id, semester, year),
      UPDATE (course_id, sec_id, semester, year)
ON SECTION
TO User_C;
--q3
GRANT SELECT
ON INSTRUCTOR
TO User_D;

GRANT SELECT
ON STUDENT
TO User_D;

GRANT SELECT
ON grade_points
TO User_D;

--q4
CREATE VIEW student_civil AS
SELECT *
FROM STUDENT
WHERE dept_name = 'Civil Eng.';

GRANT SELECT
ON student_civil
TO User_E;

--q5
REVOKE ALL PRIVILEGES
ON student_civil
FROM User_E;

--q6
EXEC sp_helprotect NULL, 'User_A';
EXEC sp_helprotect NULL, 'User_B';
EXEC sp_helprotect NULL, 'User_C';
EXEC sp_helprotect NULL, 'User_D';
EXEC sp_helprotect NULL, 'User_E';

