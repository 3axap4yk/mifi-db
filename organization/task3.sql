-- Задание 3
WITH RECURSIVE AllSubs AS (
    -- Базовый случай: все сотрудники с менеджером
    SELECT EmployeeID, ManagerID 
    FROM Employees 
    WHERE ManagerID IS NOT NULL
    
    UNION ALL
    
    -- Рекурсивный случай: находим менеджеров для каждого уровня
    SELECT s.EmployeeID, e.ManagerID 
    FROM Employees e 
    JOIN AllSubs s ON e.EmployeeID = s.ManagerID
    WHERE e.ManagerID IS NOT NULL
),
RecursiveSubCount AS (
    -- Считаем всех подчиненных для каждого менеджера
    SELECT ManagerID, COUNT(EmployeeID) AS total_recursive_subs
    FROM AllSubs 
    GROUP BY ManagerID
)
SELECT e.EmployeeID, e.Name AS EmployeeName, e.ManagerID,
       d.DepartmentName, r.RoleName,
       GROUP_CONCAT(DISTINCT p.ProjectName ORDER BY p.ProjectName SEPARATOR ', ') AS ProjectNames,
       GROUP_CONCAT(DISTINCT t.TaskName ORDER BY t.TaskName SEPARATOR ', ') AS TaskNames,
       rsc.total_recursive_subs AS TotalSubordinates
FROM Employees e
LEFT JOIN Departments d ON e.DepartmentID = d.DepartmentID
LEFT JOIN Roles r ON e.RoleID = r.RoleID
LEFT JOIN Tasks t ON t.AssignedTo = e.EmployeeID
LEFT JOIN Projects p ON t.ProjectID = p.ProjectID
LEFT JOIN RecursiveSubCount rsc ON e.EmployeeID = rsc.ManagerID
WHERE r.RoleName = 'Менеджер' AND rsc.total_recursive_subs > 0
GROUP BY e.EmployeeID, e.Name, e.ManagerID, d.DepartmentName, r.RoleName, rsc.total_recursive_subs
ORDER BY e.Name;