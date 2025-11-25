-- 1. List all students in DepartmentID = 1, ordered by StudentID
SELECT * 
FROM Students
WHERE DepartmentID = 1
ORDER BY StudentID;


-- 2. List students with their department name and all courses in that department
--    Ordered by StudentID and CourseID
SELECT 
    s.StudentID, 
    s.StudentName, 
    s.Email, 
    d.DepartmentName, 
    c.CourseTitle
FROM Students s
INNER JOIN Departments d ON s.DepartmentID = d.DepartmentID
INNER JOIN Courses c ON c.DepartmentID = d.DepartmentID
ORDER BY s.StudentID, c.CourseID;


-- 3. List all faculty and their sections (if any) using LEFT JOIN
--    Shows faculty even if they have no assigned sections
SELECT 
    f.FacultyName, 
    sec.SectionID
FROM Faculty f
LEFT JOIN Sections sec ON f.FacultyID = sec.FacultyID
ORDER BY f.FacultyID;


-- 4. List sections with student names using RIGHT JOIN
--    Shows all students even if they are not enrolled in a section
SELECT 
    sec.SectionID, 
    s.StudentName
FROM Sections sec
RIGHT JOIN Students s ON sec.SectionID = s.StudentID;


-- 5. List students with their section and semester using FULL OUTER JOIN
--    Shows all students and all sections, even if no matching enrollment exists
SELECT 
    s.StudentName, 
    sec.SectionID, 
    sec.Semester
FROM Students s
FULL OUTER JOIN Enrollment e ON s.StudentID = e.StudentID
FULL OUTER JOIN Sections sec ON e.SectionID = sec.SectionID
ORDER BY sec.SectionID, StudentName;


-- 6. List all pairs of faculty who were hired in the same year
--    Uses self-join to compare HireDate of faculty
SELECT 
    f1.FacultyName AS Faculty1, 
    f2.FacultyName AS Faculty2, 
    EXTRACT(YEAR FROM f1.HireDate) AS HireYear
FROM Faculty f1
JOIN Faculty f2
    ON f1.FacultyID < f2.FacultyID
    AND EXTRACT(YEAR FROM f1.HireDate) = EXTRACT(YEAR FROM f2.HireDate)
ORDER BY HireYear;


-- 7. Count of students for each grade, only for specified grades
SELECT 
    e.Grade, 
    COUNT(*) AS StudentCount
FROM Enrollment e
GROUP BY e.Grade
HAVING e.Grade IN ('A+', 'A', 'B+', 'C+', 'C-');
