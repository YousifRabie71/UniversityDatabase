SELECT
    Faculty.FacultyName,
    course.CourseName,
    teacher.TeacherFirstName,
    teacher.TeacherLastName,
    Schedule_Table_TheMainTable.TeacherID,
    teacher.Email,
    Schedule_Table_TheMainTable.HallID,
    DateTable.TheDate,
    Time_table.TimeSlot
FROM
    Time_table
    INNER JOIN (
        teacher
        INNER JOIN (
            DateTable
            INNER JOIN (
                Faculty
                INNER JOIN (
                    course
                    INNER JOIN Schedule_Table_TheMainTable ON course.CourseID = Schedule_Table_TheMainTable.CourseID
                ) ON Faculty.FacultyID = course.FacultyID
            ) ON DateTable.DateID = Schedule_Table_TheMainTable.DateID
        ) ON teacher.TeacherID = Schedule_Table_TheMainTable.TeacherID
    ) ON Time_table.TimeID = Schedule_Table_TheMainTable.TimeID;