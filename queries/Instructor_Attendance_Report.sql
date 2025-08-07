SELECT
    teacher.TeacherID,
    DateTable.DateID,
    DateTable.TheDate,
    Count(Schedule_Table_TheMainTable.TeacherID) AS CountOfTeacherID
FROM
    DateTable
    INNER JOIN (
        teacher
        INNER JOIN Schedule_Table_TheMainTable ON teacher.TeacherID = Schedule_Table_TheMainTable.TeacherID
    ) ON DateTable.DateID = Schedule_Table_TheMainTable.DateID
GROUP BY
    teacher.TeacherID,
    DateTable.DateID,
    DateTable.TheDate;