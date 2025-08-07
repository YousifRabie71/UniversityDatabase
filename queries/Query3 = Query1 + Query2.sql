SELECT
    [Query1 - count the Y].[CountOfstatus ( Present - Absent - Excused )],
    [Query2 - count the attendance id].CountOfAttendanceID,
    [CountOfstatus ( Present - Absent - Excused )] / [CountOfAttendanceID] * 100 AS Percentage
FROM
    [Query1 - count the Y],
    [Query2 - count the attendance id]
GROUP BY
    [Query1 - count the Y].[CountOfstatus ( Present - Absent - Excused )],
    [Query2 - count the attendance id].CountOfAttendanceID,
    [CountOfstatus ( Present - Absent - Excused )] / [CountOfAttendanceID] * 100;