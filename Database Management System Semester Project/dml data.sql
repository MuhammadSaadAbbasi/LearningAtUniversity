-- Insert data into Departments
INSERT ALL
    INTO Departments VALUES (1, 'Software Engineering', 'Building A')  -- SE Department
    INTO Departments VALUES (2, 'Computer System Engineering', 'Building B')  -- CSE Department
    INTO Departments VALUES (3, 'Electronics Engineering', 'Building C')  -- EE Department
SELECT * FROM dual;

-- Insert data into Faculty
INSERT ALL
    INTO Faculty VALUES (1, 'Mohsin Memon', 'mohsin.memon@university.edu', 1, TO_DATE('2020-01-15','YYYY-MM-DD'))
    INTO Faculty VALUES (2, 'Din Muhammad', 'din.muhammad@university.edu', 1, TO_DATE('2020-03-20','YYYY-MM-DD'))
    INTO Faculty VALUES (3, 'Naveen Kumar', 'naveen.kumar@university.edu', 1, TO_DATE('2021-07-10','YYYY-MM-DD'))
    INTO Faculty VALUES (4, 'Junaid Baloch', 'junaid.baloch@university.edu', 2, TO_DATE('2021-07-10','YYYY-MM-DD'))
    INTO Faculty VALUES (5, 'Umar Shaikh', 'umar@university.edu', 2, TO_DATE('2022-05-05','YYYY-MM-DD'))
    INTO Faculty VALUES (6, 'Sara Iqbal', 'sara.iqbal@university.edu', 3, TO_DATE('2023-08-01','YYYY-MM-DD'))
SELECT * FROM dual;
-- Insert data into Students
INSERT ALL
    INTO Students VALUES (1, 'Muhammad Saad', '24SW031@students.muet.edu.pk', 1)
    INTO Students VALUES (2, 'Abdul Razzaque', '24SW143@students.muet.edu.pk', 1)
    INTO Students VALUES (3, 'Muhammad Ali', '24SW110@students.muet.edu.pk', 1)
    INTO Students VALUES (4, 'Syed Sayeel Abbas', '24CYS116@students.muet.edu.pk', 2)
    INTO Students VALUES (5, 'Aarish Ali', '24CYS58@students.muet.edu.pk', 2)
    INTO Students VALUES (6, 'Muhammad Shahryar', '24EL028@students.muet.edu.pk', 3)
SELECT * FROM dual;

-- Insert data into Courses
INSERT ALL
    INTO Courses VALUES (1, 'Data Structures and Algorithms', 3, 1)
    INTO Courses VALUES (2, 'Database Systems', 3, 1)
    INTO Courses VALUES (3, 'Software Requirement Engineering', 3, 1)
    INTO Courses VALUES (4, 'Logic and Design', 3, 2)
    INTO Courses VALUES (5, 'Computer Networks', 2, 2)
    INTO Courses VALUES (6, 'Digital Logic Design', 3, 3)
SELECT * FROM dual;

-- Insert data into Sections
INSERT ALL
    INTO Sections VALUES (1, 1, 1, 'Fall 2025')
    INTO Sections VALUES (2, 2, 2, 'Fall 2025')
    INTO Sections VALUES (3, 3, 3, 'Fall 2025')
    INTO Sections VALUES (4, 4, 4, 'Fall 2025')
    INTO Sections VALUES (5, 5, 5, 'Fall 2025')
    INTO Sections VALUES (6, 6, 6, 'Fall 2025')
SELECT * FROM dual;

-- Update Sections semester
UPDATE Sections
SET Semester = '3rd Semester';

UPDATE Sections
SET Semester = '2nd Semester'
WHERE SectionID IN (4, 5);

-- Commit changes
COMMIT;

-- Insert data into Enrollment
INSERT ALL
    INTO Enrollment VALUES (1, 1, 1, 'A+')
    INTO Enrollment VALUES (2, 2, 2, 'A')
    INTO Enrollment VALUES (3, 3, 3, 'B+')
    INTO Enrollment VALUES (4, 4, 4, 'A')
    INTO Enrollment VALUES (5, 5, 5, 'B')
    INTO Enrollment VALUES (6, 6, 6, 'A+')
SELECT * FROM dual;

-- Insert data into ResearchProjects
INSERT ALL
    INTO ResearchProjects VALUES (1, 'Digital Twin Emulation', TO_DATE('2025-01-01','YYYY-MM-DD'), TO_DATE('2025-06-30','YYYY-MM-DD'), 1)
    INTO ResearchProjects VALUES (2, 'Cloud Computing Optimization', TO_DATE('2025-02-01','YYYY-MM-DD'), TO_DATE('2025-07-31','YYYY-MM-DD'), 2)
    INTO ResearchProjects VALUES (3, 'Embedded Systems Development', TO_DATE('2025-03-01','YYYY-MM-DD'), TO_DATE('2025-08-31','YYYY-MM-DD'), 3)
SELECT * FROM dual;

-- Insert data into Publications
INSERT ALL
    INTO Publications VALUES (1, 1, 'Digital Twin for Manufacturing', 2025, 'Journal')
    INTO Publications VALUES (2, 2, 'Efficient Cloud Resource Allocation', 2025, 'Journal')
    INTO Publications VALUES (3, 2, 'Network Bottleneck Detection Techniques', 2025, 'Conference')
    INTO Publications VALUES (4, 3, 'Securing Embedded IoT Devices', 2025, 'Journal')
    INTO Publications VALUES (5, 3, 'Optimizing Energy Flow in Smart Grids', 2025, 'Conference')
SELECT * FROM dual;

-- Insert data into ProjectMembers 
INSERT ALL
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (1, 'Faculty', 1, NULL)
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (1, 'Student', NULL, 1)
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (1, 'Student', NULL, 2)
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (1, 'Student', NULL, 3)
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (2, 'Faculty', 4, NULL)
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (2, 'Student', NULL, 4)
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (2, 'Student', NULL, 5)
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (3, 'Faculty', 6, NULL)
    INTO ProjectMembers (ProjectID, MemberType, FacultyID, StudentID) VALUES (3, 'Student', NULL, 6)
SELECT * FROM dual;
