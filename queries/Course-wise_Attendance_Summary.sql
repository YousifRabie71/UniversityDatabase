SELECT
    course.CourseName,
    [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )],
    Count([ScheduleStudent (Attendance)].AttendanceID) AS CountOfAttendanceID
FROM
    student
    INNER JOIN (
        (
            course
            INNER JOIN Schedule_Table_TheMainTable ON course.CourseID = Schedule_Table_TheMainTable.CourseID
        )
        INNER JOIN [ScheduleStudent (Attendance)] ON Schedule_Table_TheMainTable.ScheduleID = [ScheduleStudent (Attendance)].ScheduleID
    ) ON student.StudentID = [ScheduleStudent (Attendance)].StudentID
GROUP BY
    course.CourseName,
    [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )];