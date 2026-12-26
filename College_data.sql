-- Create the database
DROP DATABASE IF EXISTS college_data;
CREATE DATABASE college_data;
USE college_data;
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

-- Sample data (made up)
INSERT INTO students (name, branch, joining_year, is_placed, ms_plan, startup_plan, startup_type, graduation_year) VALUES
('Student 001', 'CSE', 2021, FALSE, FALSE, TRUE, 'Other', 2025),
('Student 002', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 003', 'CSE', 2020, FALSE, TRUE, FALSE, NULL, 2024),
('Student 004', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 005', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 006', 'CSE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 007', 'CSE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 008', 'CSE', 2020, FALSE, FALSE, TRUE, 'Other', 2024),
('Student 009', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 010', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 011', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 012', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 013', 'CSE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 014', 'CSE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 015', 'CSE', 2022, FALSE, TRUE, FALSE, NULL, 2026),
('Student 016', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 017', 'CSE', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 018', 'CSE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 019', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 020', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 021', 'CSE', 2020, FALSE, FALSE, TRUE, 'Other', 2024),
('Student 022', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 023', 'CSE', 2021, FALSE, TRUE, FALSE, NULL, 2025),
('Student 024', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 025', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 026', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 027', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 028', 'CSE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 029', 'CSE', 2022, FALSE, FALSE, TRUE, 'Other', 2026),
('Student 030', 'CSE', 2021, FALSE, FALSE, FALSE, NULL, 2025),
('Student 031', 'CSE', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 032', 'CSE', 2020, FALSE, TRUE, FALSE, NULL, 2024),
('Student 033', 'CSE', 2022, FALSE, FALSE, TRUE, 'Hotel', 2026),
('Student 034', 'CSE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 035', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 036', 'CSE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 037', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 038', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 039', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 040', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 041', 'CSE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 042', 'CSE', 2021, FALSE, FALSE, FALSE, NULL, 2025),
('Student 043', 'CSE', 2021, FALSE, FALSE, FALSE, NULL, 2025),
('Student 044', 'CSE', 2021, FALSE, TRUE, FALSE, NULL, 2025),
('Student 045', 'CSE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 046', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 047', 'ECE', 2021, FALSE, TRUE, FALSE, NULL, 2025),
('Student 048', 'ECE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 049', 'ECE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 050', 'ECE', 2022, FALSE, FALSE, FALSE, NULL, 2026),
('Student 051', 'ECE', 2022, FALSE, FALSE, FALSE, NULL, 2026),
('Student 052', 'ECE', 2021, FALSE, FALSE, FALSE, NULL, 2025),
('Student 053', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 054', 'ECE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 055', 'ECE', 2021, FALSE, TRUE, FALSE, NULL, 2025),
('Student 056', 'ECE', 2020, FALSE, FALSE, TRUE, 'Other', 2024),
('Student 057', 'ECE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 058', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 059', 'ECE', 2020, FALSE, FALSE, TRUE, 'IT', 2024),
('Student 060', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 061', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 062', 'ECE', 2021, FALSE, FALSE, TRUE, 'Hotel', 2025),
('Student 063', 'ECE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 064', 'ECE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 065', 'ECE', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 066', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 067', 'ECE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 068', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 069', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 070', 'ECE', 2020, FALSE, TRUE, FALSE, NULL, 2024),
('Student 071', 'ECE', 2022, FALSE, FALSE, TRUE, 'Hotel', 2026),
('Student 072', 'ECE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 073', 'ECE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 074', 'ECE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 075', 'ECE', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 076', 'ECE', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 077', 'ECE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 078', 'ECE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 079', 'ECE', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 080', 'ECE', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 081', 'IT', 2022, FALSE, FALSE, FALSE, NULL, 2026),
('Student 082', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 083', 'IT', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 084', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 085', 'IT', 2022, FALSE, FALSE, FALSE, NULL, 2026),
('Student 086', 'IT', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 087', 'IT', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 088', 'IT', 2021, FALSE, FALSE, FALSE, NULL, 2025),
('Student 089', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 090', 'IT', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 091', 'IT', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 092', 'IT', 2021, FALSE, TRUE, FALSE, NULL, 2025),
('Student 093', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 094', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 095', 'IT', 2022, FALSE, FALSE, TRUE, 'Other', 2026),
('Student 096', 'IT', 2021, FALSE, FALSE, FALSE, NULL, 2025),
('Student 097', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 098', 'IT', 2022, FALSE, FALSE, FALSE, NULL, 2026),
('Student 099', 'IT', 2021, FALSE, TRUE, FALSE, NULL, 2025),
('Student 100', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 101', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 102', 'IT', 2020, FALSE, TRUE, FALSE, NULL, 2024),
('Student 103', 'IT', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 104', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 105', 'IT', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 106', 'IT', 2021, FALSE, FALSE, FALSE, NULL, 2025),
('Student 107', 'IT', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 108', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 109', 'IT', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 110', 'IT', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 111', 'ME', 2021, FALSE, TRUE, FALSE, NULL, 2025),
('Student 112', 'ME', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 113', 'ME', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 114', 'ME', 2021, FALSE, TRUE, FALSE, NULL, 2025),
('Student 115', 'ME', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 116', 'ME', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 117', 'ME', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 118', 'ME', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 119', 'ME', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 120', 'ME', 2022, FALSE, FALSE, TRUE, 'Hotel', 2026),
('Student 121', 'ME', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 122', 'ME', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 123', 'ME', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 124', 'ME', 2021, FALSE, FALSE, TRUE, 'Hotel', 2025),
('Student 125', 'ME', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 126', 'ME', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 127', 'ME', 2020, FALSE, FALSE, TRUE, 'Hotel', 2024),
('Student 128', 'ME', 2020, FALSE, TRUE, FALSE, NULL, 2024),
('Student 129', 'ME', 2022, FALSE, FALSE, TRUE, 'IT', 2026),
('Student 130', 'ME', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 131', 'ME', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 132', 'ME', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 133', 'CE', 2022, FALSE, TRUE, FALSE, NULL, 2026),
('Student 134', 'CE', 2021, FALSE, FALSE, FALSE, NULL, 2025),
('Student 135', 'CE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 136', 'CE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 137', 'CE', 2021, FALSE, FALSE, TRUE, 'Hotel', 2025),
('Student 138', 'CE', 2022, FALSE, FALSE, TRUE, 'IT', 2026),
('Student 139', 'CE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 140', 'CE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 141', 'CE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 142', 'CE', 2020, FALSE, FALSE, FALSE, NULL, 2024),
('Student 143', 'CE', 2021, TRUE, FALSE, FALSE, NULL, 2025),
('Student 144', 'CE', 2022, FALSE, FALSE, FALSE, NULL, 2026),
('Student 145', 'CE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 146', 'CE', 2022, TRUE, FALSE, FALSE, NULL, 2026),
('Student 147', 'CE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 148', 'CE', 2020, FALSE, FALSE, TRUE, 'IT', 2024),
('Student 149', 'CE', 2020, TRUE, FALSE, FALSE, NULL, 2024),
('Student 150', 'CE', 2020, TRUE, FALSE, FALSE, NULL, 2024);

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
-- Students from branches with more than 20 students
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
DROP TABLE IF EXISTS branches;
CREATE TABLE branches (
  branch_code VARCHAR(50) PRIMARY KEY,
  branch_name VARCHAR(100),
  hod_name VARCHAR(100)
);

-- Step 2: Insert sample data --
INSERT INTO branches (branch_code, branch_name, hod_name) VALUES
('CSE', 'Computer Science', 'HOD CSE'),
('ECE', 'Electronics', 'HOD ECE'),
('ME', 'Mechanical', 'HOD ME'),
('CE', 'CIVIL', 'HOD CE'),
('IT', 'Information Technology', 'HOD IT');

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
