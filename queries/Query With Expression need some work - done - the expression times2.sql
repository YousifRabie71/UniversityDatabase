SELECT
    student.StudentID,
    course.CourseID,
    Count([ScheduleStudent (Attendance)].AttendanceID) AS CountOfAttendanceID,
    Count(
        IIf(
            [status ( Present - Absent - Excused )] = 'Y',
            1,
            NULL
        )
    ) AS PresentCount,
    Round(
        Count(
            IIf(
                [status ( Present - Absent - Excused )] = 'Y',
                1,
                NULL
            )
        ) * 100 / Count([AttendanceID]),
        2
    ) AS AttendancePercentage
FROM
    Time_table
    INNER JOIN (
        halls
        INNER JOIN (
            course
            INNER JOIN (
                student
                INNER JOIN (
                    Schedule_Table_TheMainTable
                    INNER JOIN [ScheduleStudent (Attendance)] ON Schedule_Table_TheMainTable.ScheduleID = [ScheduleStudent (Attendance)].ScheduleID
                ) ON student.StudentID = [ScheduleStudent (Attendance)].StudentID
            ) ON course.CourseID = Schedule_Table_TheMainTable.CourseID
        ) ON halls.HallID = Schedule_Table_TheMainTable.HallID
    ) ON Time_table.TimeID = Schedule_Table_TheMainTable.TimeID
GROUP BY
    student.StudentID,
    course.CourseID;