SELECT
    student.StudentID,
    Count(
        [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
    ) AS [CountOfstatus ( Present - Absent - Excused )1],
    [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
FROM
    student
    INNER JOIN [ScheduleStudent (Attendance)] ON student.StudentID = [ScheduleStudent (Attendance)].StudentID
GROUP BY
    student.StudentID,
    [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
HAVING
    (
        (
            (
                Count(
                    [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
                )
            ) >= 2
        )
        AND (
            (
                [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
            ) = "E"
        )
    );