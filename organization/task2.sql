-- Задание 2
WITH RECURSIVE EmpTree AS (
    SELECT EmployeeID, Name, ManagerID, DepartmentID, RoleID
    FROM Employees WHERE EmployeeID = 1
    UNION ALL
    SELECT e.EmployeeID, e.Name, e.ManagerID, e.DepartmentID, e.RoleID
    FROM Employees e
    INNER JOIN EmpTree et ON e.ManagerID = et.EmployeeID
),
SubCount AS (
    SELECT ManagerID, COUNT(*) AS direct_subs
    FROM Employees
    WHERE ManagerID IS NOT NULL
    GROUP BY ManagerID
),
TaskCount AS (
    SELECT AssignedTo, COUNT(*) AS total_tasks
    FROM Tasks
    GROUP BY AssignedTo
)
SELECT et.EmployeeID, et.Name AS EmployeeName, et.ManagerID,
       d.DepartmentName, r.RoleName,
       GROUP_CONCAT(DISTINCT p.ProjectName ORDER BY p.ProjectName SEPARATOR ', ') AS ProjectNames,
       GROUP_CONCAT(DISTINCT t.TaskName ORDER BY t.TaskName SEPARATOR ', ') AS TaskNames,
       COALESCE(tc.total_tasks, 0) AS TotalTasks,
       COALESCE(sc.direct_subs, 0) AS TotalSubordinates
FROM EmpTree et
LEFT JOIN Departments d ON et.DepartmentID = d.DepartmentID
LEFT JOIN Roles r ON et.RoleID = r.RoleID
LEFT JOIN Projects p ON et.DepartmentID = p.DepartmentID
LEFT JOIN Tasks t ON t.AssignedTo = et.EmployeeID
LEFT JOIN SubCount sc ON et.EmployeeID = sc.ManagerID
LEFT JOIN TaskCount tc ON et.EmployeeID = tc.AssignedTo
GROUP BY et.EmployeeID, et.Name, et.ManagerID, d.DepartmentName, r.RoleName, tc.total_tasks, sc.direct_subs
ORDER BY et.Name;