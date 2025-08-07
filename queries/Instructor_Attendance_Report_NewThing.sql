SELECT
    teacher.TeacherID,
    teacher.TeacherFirstName,
    teacher.TeacherLastName,
    course.CourseName,
    Count([ScheduleStudent (Attendance)].AttendanceID) AS CountOfAttendanceID
FROM
    teacher
    INNER JOIN (
        (
            course
            INNER JOIN Schedule_Table_TheMainTable ON course.CourseID = Schedule_Table_TheMainTable.CourseID
        )
        INNER JOIN [ScheduleStudent (Attendance)] ON Schedule_Table_TheMainTable.ScheduleID = [ScheduleStudent (Attendance)].ScheduleID
    ) ON teacher.TeacherID = Schedule_Table_TheMainTable.TeacherID
GROUP BY
    teacher.TeacherID,
    teacher.TeacherFirstName,
    teacher.TeacherLastName,
    course.CourseName;