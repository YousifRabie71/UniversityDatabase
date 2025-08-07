SELECT
    teacher.TeacherFirstName,
    teacher.TeacherLastName,
    teacher.Email,
    course.CourseName,
    course.CourseCode
FROM
    course
    INNER JOIN (
        teacher
        INNER JOIN Schedule_Table_TheMainTable ON teacher.TeacherID = Schedule_Table_TheMainTable.TeacherID
    ) ON course.CourseID = Schedule_Table_TheMainTable.CourseID;