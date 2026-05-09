-- =====================================================
-- PLACEMENT ANALYTICS AND INTELLIGENCE SYSTEM
-- PostgreSQL Project
-- =====================================================

-- =========================
-- 1. CREATE DATABASE
-- =========================

CREATE DATABASE placement_db;

-- =====================================================
-- CONNECT TO placement_db BEFORE RUNNING BELOW COMMANDS
-- =====================================================


-- =========================
-- 2. STUDENTS TABLE
-- =========================

CREATE TABLE students (
    student_id SERIAL PRIMARY KEY,
    name VARCHAR(100),
    branch VARCHAR(50),
    cgpa NUMERIC(3,2)
);

INSERT INTO students (name, branch, cgpa) VALUES
('Shubham', 'CSE', 8.5),
('Rahul', 'CSE', 7.8),
('Amit', 'IT', 8.9),
('Neha', 'CSE', 9.1),
('Priya', 'IT', 8.2),
('Arjun', 'CSE', 8.7),
('Sneha', 'IT', 7.9),
('Rohit', 'CSE', 8.3),
('Anjali', 'IT', 9.0),
('Karan', 'CSE', 7.5);

SELECT * FROM students;


-- =========================
-- 3. SKILLS TABLE
-- =========================

CREATE TABLE skills (
    skill_id SERIAL PRIMARY KEY,
    skill_name VARCHAR(100) UNIQUE
);

INSERT INTO skills (skill_name) VALUES
('Python'),
('SQL'),
('Java'),
('Machine Learning'),
('Data Structures'),
('Web Development');

SELECT * FROM skills;


-- =========================
-- 4. STUDENT_SKILLS TABLE
-- =========================

CREATE TABLE student_skills (
    student_id INT,
    skill_id INT,
    PRIMARY KEY (student_id, skill_id),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id)
);

INSERT INTO student_skills VALUES
(1,1),(1,2),
(2,2),(2,3),
(3,1),(3,5),
(4,1),(4,2),(4,4),
(5,3),(5,6),
(6,1),(6,2),
(7,2),(7,3),
(8,1),(8,5),
(9,4),(9,2),
(10,3),(10,6);

SELECT * FROM student_skills;


-- =========================
-- 5. COMPANIES TABLE
-- =========================

CREATE TABLE companies (
    company_id SERIAL PRIMARY KEY,
    company_name VARCHAR(100) UNIQUE
);

INSERT INTO companies (company_name) VALUES
('Google'),
('Amazon'),
('TCS'),
('Infosys'),
('Microsoft');

SELECT * FROM companies;


-- =========================
-- 6. JOBS TABLE
-- =========================

CREATE TABLE jobs (
    job_id SERIAL PRIMARY KEY,
    company_id INT,
    role VARCHAR(100),
    min_cgpa NUMERIC(3,2),
    FOREIGN KEY (company_id) REFERENCES companies(company_id)
);

INSERT INTO jobs (company_id, role, min_cgpa) VALUES
(1, 'Software Engineer', 8.5),
(2, 'Data Analyst', 8.0),
(3, 'System Engineer', 7.0),
(4, 'Backend Developer', 7.5),
(5, 'AI Engineer', 8.8),
(1, 'Data Scientist', 8.7),
(2, 'Cloud Engineer', 8.2);

SELECT * FROM jobs;


-- =========================
-- 7. APPLICATIONS TABLE
-- =========================

CREATE TABLE applications (
    application_id SERIAL PRIMARY KEY,
    student_id INT,
    job_id INT,
    status VARCHAR(20),
    FOREIGN KEY (student_id) REFERENCES students(student_id),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id)
);

INSERT INTO applications (student_id, job_id, status) VALUES
(1,1,'Selected'),
(1,2,'Rejected'),
(2,3,'Selected'),
(3,1,'Rejected'),
(4,5,'Selected'),
(5,4,'Pending'),
(6,1,'Selected'),
(7,2,'Rejected'),
(8,3,'Selected'),
(9,5,'Selected'),
(10,4,'Rejected');

SELECT * FROM applications;


-- =========================
-- 8. JOB_SKILLS TABLE
-- =========================

CREATE TABLE job_skills (
    job_id INT,
    skill_id INT,
    PRIMARY KEY (job_id, skill_id),
    FOREIGN KEY (job_id) REFERENCES jobs(job_id),
    FOREIGN KEY (skill_id) REFERENCES skills(skill_id)
);

INSERT INTO job_skills VALUES
(1,1),
(1,2),
(2,2),
(2,4),
(3,5),
(4,3),
(5,4),
(6,1),
(6,4),
(7,2);

SELECT * FROM job_skills;


-- =====================================================
-- ADVANCED SQL QUERIES
-- =====================================================


-- =========================================
-- QUERY 1: Students with their Skills
-- =========================================

SELECT s.name, sk.skill_name
FROM students s
JOIN student_skills ss ON s.student_id = ss.student_id
JOIN skills sk ON ss.skill_id = sk.skill_id;


-- =========================================
-- QUERY 2: Students eligible based on CGPA
-- =========================================

SELECT s.name, j.role
FROM students s
JOIN jobs j ON s.cgpa >= j.min_cgpa;


-- =========================================
-- QUERY 3: Selected Students and Companies
-- =========================================

SELECT s.name, c.company_name
FROM applications a
JOIN students s ON a.student_id = s.student_id
JOIN jobs j ON a.job_id = j.job_id
JOIN companies c ON j.company_id = c.company_id
WHERE a.status = 'Selected';


-- =========================================
-- QUERY 4: Company with Maximum Selections
-- =========================================

SELECT c.company_name, COUNT(*) AS total_selected
FROM applications a
JOIN jobs j ON a.job_id = j.job_id
JOIN companies c ON j.company_id = c.company_id
WHERE a.status = 'Selected'
GROUP BY c.company_name
ORDER BY total_selected DESC;


-- =========================================
-- QUERY 5: Eligible Students based on
-- Skills + CGPA
-- =========================================

SELECT DISTINCT s.name, j.role
FROM students s
JOIN student_skills ss ON s.student_id = ss.student_id
JOIN job_skills js ON ss.skill_id = js.skill_id
JOIN jobs j ON js.job_id = j.job_id
WHERE s.cgpa >= j.min_cgpa;


-- =====================================================
-- END OF PROJECT
-- =====================================================
