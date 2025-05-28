-- Create the database
DROP DATABASE IF EXISTS college_data;
CREATE DATABASE college_data;
DROP TABLE IF EXISTS students;

CREATE TABLE students (
  student_id INT AUTO_INCREMENT PRIMARY KEY,
  name VARCHAR(100),
  branch VARCHAR(50),
  joining_year YEAR,
  is_placed BOOLEAN,
  ms_plan BOOLEAN,
  startup_plan BOOLEAN,
  startup_type ENUM('IT', 'Hotel', 'Other') DEFAULT NULL,
  graduation_year YEAR
);

select * from students;
select count(*) from students;

-- 1. Basic Queries --
-- Get all students
SELECT * FROM students;

-- Get names and branches
SELECT name, branch FROM students;

-- Get students from a specific branch
SELECT * FROM students WHERE branch = 'CSE';

-- 2. Filtering & Sorting --
-- Students who joined in 2022
SELECT * FROM students WHERE joining_year = 2022;

-- Students planning for MS
SELECT * FROM students WHERE ms_plan = TRUE;

-- Sort students by graduation year
SELECT * FROM students ORDER BY graduation_year DESC;

-- 3. Window Functions --
-- Rank students by graduation year within each branch
SELECT name, branch, graduation_year,
       RANK() OVER (PARTITION BY branch ORDER BY graduation_year asc) AS grad_rank
FROM students;

-- Count of total students per branch (with each row)
SELECT name, branch,
       COUNT(*) OVER (PARTITION BY branch) AS total_in_branch
FROM students;

-- Running total of students placed, ordered by year
SELECT name, graduation_year,
       SUM(is_placed) OVER (ORDER BY graduation_year) AS running_placed_total
FROM students;

-- 5. Subqueries & CTEs --
-- Students from branches with more than 50 students
SELECT * FROM students
WHERE branch IN (
  SELECT branch FROM students
  GROUP BY branch
  HAVING COUNT(*) > 20
);

-- Use CTE to find placement rate per branch
WITH branch_stats AS (
  SELECT branch,
         COUNT(*) AS total,
         SUM(CASE WHEN is_placed THEN 1 ELSE 0 END) AS placed
  FROM students
  GROUP BY branch
)
SELECT branch, total, placed, (placed / total) * 100 AS placement_rate
FROM branch_stats;

-- 6. CASE Statements --
-- Categorize students based on plans
SELECT name, 
       CASE
         WHEN is_placed THEN 'Placed'
         WHEN ms_plan THEN 'MS Aspirant'
         WHEN startup_plan THEN 'Startup Plan'
         ELSE 'No Future Plan'
       END AS future_plan_category
FROM students;


-- 7. GROUP BY Queries (with Aggregates)
-- Count of students in each branch --
SELECT branch, COUNT(*) AS total_students
FROM students
GROUP BY branch;

-- Count of placed students by graduation year --
SELECT graduation_year, COUNT(*) AS placed_students
FROM students
WHERE is_placed = TRUE
GROUP BY graduation_year;

-- Startup plan count by startup type --
SELECT startup_type, COUNT(*) AS num_startup_plans
FROM students
WHERE startup_plan = TRUE
GROUP BY startup_type;

-- Count of MS aspirants by joining year --
SELECT joining_year, COUNT(*) AS ms_aspirants
FROM students
WHERE ms_plan = TRUE
GROUP BY joining_year;

-- Branch-wise stats with multiple aggregates --
SELECT 
  branch,
  COUNT(*) AS total_students,
  SUM(CASE WHEN is_placed THEN 1 ELSE 0 END) AS placed_students,
  SUM(CASE WHEN ms_plan THEN 1 ELSE 0 END) AS ms_plans,
  SUM(CASE WHEN startup_plan THEN 1 ELSE 0 END) AS startup_plans
FROM students
GROUP BY branch;

-- JOINS --
-- Step 1: Create branches table --
Drop table branches;
CREATE TABLE branches (
  branch_code VARCHAR(50) PRIMARY KEY,
  branch_name VARCHAR(100),
  hod_name VARCHAR(100)
);

-- Step 2: Insert sample data --
INSERT INTO branches (branch_code, branch_name, hod_name) VALUES
('CSE', 'Computer Science', 'Dr. Sharma'),
('ECE', 'Electronics', 'Dr. Reddy'),
('ME', 'Mechanical', 'Dr. Kumar'),
('CE', 'CIVIL', 'Dr.Sunil Perisetti'),
('IT', 'Information Technology', 'Dr.Murari');

select * from branches;

-- Run JOIN queries --
-- 1. INNER JOIN: Students with their branch details --
SELECT s.name, s.branch, b.branch_name, b.hod_name
FROM students s
JOIN branches b ON s.branch = b.branch_code;

-- 2. LEFT JOIN: All students, even if branch data is missing --
SELECT s.name, s.branch, b.branch_name, b.hod_name
FROM students s
LEFT JOIN branches b ON s.branch = b.branch_code;

-- 3. RIGHT JOIN: All branches, even if no students enrolled --
SELECT s.name, s.branch, b.branch_name, b.hod_name
FROM students s
RIGHT JOIN branches b ON s.branch = b.branch_code;

-- 9. Case statements --
-- Categorize students based on plans
SELECT name, 
       CASE
         WHEN is_placed THEN 'Placed'
         WHEN ms_plan THEN 'MS Aspirant'
         WHEN startup_plan THEN 'Startup Plan'
         ELSE 'No Future Plan'
       END AS future_plan_category
FROM students;