-- 1. Insert a new student (Salar)
INSERT INTO Students(StudentID, StudentName, Email, DepartmentID)
VALUES (12, 'Salar', 'salar@students.muet.edu.pk', 1);
-- ✅ 1 row created

-- 2. View current Students table
SELECT * FROM Students;
-- Shows 11 students including Salar

-- 3. Create a savepoint 'a' after inserting Salar
SAVEPOINT a;
-- ✅ Savepoint created

-- 4. Insert another student (Haroon)
INSERT INTO Students(StudentID, StudentName, Email, DepartmentID)
VALUES (13, 'Haroon', 'haroon@students.muet.edu.pk', 2);
-- ✅ 1 row created

-- 5. Create another savepoint 'b' after inserting Haroon
SAVEPOINT b;
-- ✅ Savepoint created

-- 6. View current Students table
SELECT * FROM Students;
-- Shows 12 students including both Salar and Haroon

-- 7. Rollback to savepoint 'a'
ROLLBACK TO a;
-- ✅ This undoes everything after savepoint 'a', so Haroon is removed

-- 8. View Students table after rollback
SELECT * FROM Students;
-- Shows 11 students (Haroon is gone, Salar remains)

-- 9. Commit the current transaction
COMMIT;
-- ✅ Changes are now permanent; Salar stays

-- 10. Attempt a ROLLBACK after commit
ROLLBACK;
-- ✅ Has no effect because the transaction has already been committed
-- All committed changes (Salar insertion) remain permanent
