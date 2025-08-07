SELECT
    student.StudentID,
    course.CourseID,
    [ScheduleStudent (Attendance)].AttendanceID,
    [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )],
    Count(
        [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
    ) AS [CountOfstatus ( Present - Absent - Excused )]
FROM
    student
    INNER JOIN (
        course
        INNER JOIN (
            Schedule_Table_TheMainTable
            INNER JOIN [ScheduleStudent (Attendance)] ON Schedule_Table_TheMainTable.ScheduleID = [ScheduleStudent (Attendance)].ScheduleID
        ) ON course.CourseID = Schedule_Table_TheMainTable.CourseID
    ) ON student.StudentID = [ScheduleStudent (Attendance)].StudentID
GROUP BY
    student.StudentID,
    course.CourseID,
    [ScheduleStudent (Attendance)].AttendanceID,
    [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
HAVING
    (
        (
            (
                [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
            ) = "Y"
        )
    );