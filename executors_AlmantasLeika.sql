-- 1. Add a new column named "FirstName" to the "executors" table and populate it with data.

/*ALTER TABLE executors ADD COLUMN FirstName VARCHAR(40);

UPDATE executors SET FirstName = 'Jonas'   WHERE executor_id = 1;
UPDATE executors SET FirstName = 'Petras'  WHERE executor_id = 2; 
UPDATE executors SET FirstName = 'Gabija'  WHERE executor_id = 3; 
UPDATE executors SET FirstName = 'Ona'     WHERE executor_id = 4; 
UPDATE executors SET FirstName = 'Antanas' WHERE executor_id = 5; */

-- 2. Retrieve the executors' last names, qualifications, and the roles they hold in projects.

/*SELECT
	projects.project_name ProjectName,
    project_executions.role Role,
	executors.last_name LastName,
    executors.qualification Qual   
FROM executors
JOIN project_executions
ON executors.executor_id = project_executions.executor_id
JOIN projects
ON project_executions.project_id = projects.project_id;*/
    
-- 3. Retrieve the executors' first names and last names along with the name of the project they work on.

/*SELECT
	executors.FirstName,
	executors.last_name LastName,
    projects.project_name ProjectName
FROM executors
JOIN project_executions
ON executors.executor_id = project_executions.executor_id
JOIN projects
ON project_executions.project_id = projects.project_id;*/

-- 4. Retrieve the first and last names of executors working on the 'Financial Accounting' project along with the project name.

/*SELECT
	executors.FirstName FirstName,
	executors.last_name LastName,
    projects.project_name ProjectName
FROM executors
JOIN project_executions
ON executors.executor_id = project_executions.executor_id
JOIN projects
ON project_executions.project_id = projects.project_id
WHERE projects.project_name = 'Financial Accounting';*/

-- 5. Retrieve all executors from the 'Student Accounting' project who have a qualification of 'Computer Scientist'.

/*SELECT
	executors.FirstName FirstName,
	executors.last_name LastName,
    executors.qualification Qual,
    projects.project_name ProjectName
FROM executors
JOIN project_executions
ON executors.executor_id = project_executions.executor_id
JOIN projects
ON project_executions.project_id = projects.project_id
WHERE projects.project_name = 'Student Accounting'
AND executors.qualification = 'Computer Scientist';*/

-- 6. Retrieve all female executors with the role of 'Manager' and display their first names, last names, and the project name.
--    (Assumes that gender identification is inferred from naming conventions.)

/*SELECT
	executors.FirstName FirstName,
	executors.last_name LastName,
    project_executions.role Role,
    projects.project_name ProjectName
FROM executors
JOIN project_executions
ON executors.executor_id = project_executions.executor_id
JOIN projects
ON project_executions.project_id = projects.project_id
WHERE executors.last_name LIKE '%ė'
AND project_executions.role = 'Manager';*/

-- 7. Retrieve project names, importance, and the total hours dedicated to each project.

/*SELECT
    projects.project_name ProjectName,
    projects.importance Importance,
    SUM(project_executions.hours) TotalHours
FROM projects
JOIN project_executions
ON project_executions.project_id = projects.project_id
GROUP BY 
	projects.project_id,
	projects.project_name,
    projects.importance;*/

-- 8. Retrieve project names along with the count of employees working on each project.

/*SELECT
	projects.project_name ProjectName,
    COUNT(project_executions.executor_id) NoEmployees
FROM projects
JOIN project_executions
ON projects.project_id = project_executions.project_id
GROUP BY projects.project_name;*/

-- 9. Limit the results from query #8 to include only projects with no more than 3 employees.

/*SELECT
	projects.project_name ProjectName,
    COUNT(project_executions.executor_id) NoEmployees
FROM projects
JOIN project_executions
ON projects.project_id = project_executions.project_id
GROUP BY projects.project_name
HAVING NoEmployees > 3;*/

-- 10. Retrieve executors' first and last names along with the names of the projects they work on, excluding those who hold a 'Manager' role.

/*SELECT
	executors.FirstName FirstName,
    executors.last_name LastName,
    -- project_executions.role Role,
    projects.project_name ProjectName
FROM executors
JOIN project_executions
ON executors.executor_id = project_executions.executor_id
JOIN projects
ON project_executions.project_id = projects.project_id
WHERE project_executions.role != 'Manager'
ORDER BY ProjectName;*/

-- 11. Create a new record in the "executors" table with:
--     executor_id: 6, FirstName: 'Pranas', last_name: 'Logis', qualification: NULL, category: NULL, and education: NULL.

/*INSERT INTO executors (
	executor_id,
    FirstName,
    last_name
    )
VALUES (
	6,
    'Pranas',
    'Logis'
    );*/

-- 12. Retrieve executors' first names and last names along with project names, including those executors who are not associated with any project.

/*SELECT
	executors.FirstName FirstName,
    executors.last_name LastName,
    -- project_executions.role Role,
    projects.project_name ProjectName
FROM executors
LEFT JOIN project_executions
ON executors.executor_id = project_executions.executor_id
LEFT JOIN projects
ON project_executions.project_id = projects.project_id
ORDER BY LastName;*/

-- 13. Retrieve executors' first names, last names, and project names for those with roles 'Programmer' or 'Analyst', who have logged at least 250 hours,
--     and where the project's duration is at least 10 weeks.

/*SELECT
	executors.FirstName FirstName,
    executors.last_name LastName,
    project_executions.role Role,
	projects.project_name ProjectName,
    project_executions.hours Hours
FROM executors
JOIN project_executions
ON executors.executor_id = project_executions.executor_id
JOIN projects
ON project_executions.project_id = projects.project_id
WHERE role IN ('Programmer', 'Analyst')
	AND project_executions.hours >= 250
    AND projects.duration >= 10;*/
    
