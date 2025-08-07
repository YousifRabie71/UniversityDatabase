SELECT
    Faculty.FacultyName,
    student.StudentID,
    student.StudentFirstName,
    student.StudentLastName,
    course.CourseName,
    DateTable.TheDate,
    Time_table.TimeSlot,
    [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
FROM
    Time_table
    INNER JOIN (
        Faculty
        INNER JOIN (
            course
            INNER JOIN (
                student
                INNER JOIN (
                    DateTable
                    INNER JOIN (
                        Schedule_Table_TheMainTable
                        INNER JOIN [ScheduleStudent (Attendance)] ON Schedule_Table_TheMainTable.ScheduleID = [ScheduleStudent (Attendance)].ScheduleID
                    ) ON DateTable.DateID = Schedule_Table_TheMainTable.DateID
                ) ON student.StudentID = [ScheduleStudent (Attendance)].StudentID
            ) ON course.CourseID = Schedule_Table_TheMainTable.CourseID
        ) ON (Faculty.FacultyID = student.FacultyID)
        AND (Faculty.FacultyID = course.FacultyID)
    ) ON Time_table.TimeID = Schedule_Table_TheMainTable.TimeID
WHERE
    (
        ((student.StudentID) = 8)
        AND (
            (
                [ScheduleStudent (Attendance)].[status ( Present - Absent - Excused )]
            ) = "Y"
        )
    );