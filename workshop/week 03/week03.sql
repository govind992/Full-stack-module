-- =====================================================
-- Week 3 Workshop: Student Learning Resource Platform
-- Database design, JOINs, View, GROUP BY, CTE
-- =====================================================

-- (Optional) Uncomment to re-run from scratch:
-- DROP VIEW IF EXISTS course_resources;
-- DROP TABLE IF EXISTS announcements;
-- DROP TABLE IF EXISTS resources;
-- DROP TABLE IF EXISTS courses;
-- DROP TABLE IF EXISTS levels;

-- =====================================================
-- 3. CREATE TABLES
-- Normalization notes:
--  1NF: length_weeks is a number (6), not text ("6 weeks")
--  2NF: all tables use a single-column primary key
--  3NF: level names are stored in their own table (levels)
-- =====================================================

CREATE TABLE levels (
  level_id   INT AUTO_INCREMENT PRIMARY KEY,
  level_name VARCHAR(30) NOT NULL UNIQUE
);

CREATE TABLE courses (
  course_id    INT AUTO_INCREMENT PRIMARY KEY,
  title        VARCHAR(100) NOT NULL,
  description  TEXT NOT NULL,
  image        VARCHAR(255),
  alt_text     VARCHAR(255),
  length_weeks INT NOT NULL,
  link         VARCHAR(100),
  link_text    VARCHAR(50),
  level_id     INT NOT NULL,
  FOREIGN KEY (level_id) REFERENCES levels(level_id)
);

CREATE TABLE resources (
  resource_id   INT AUTO_INCREMENT PRIMARY KEY,
  title         VARCHAR(100) NOT NULL,
  resource_type VARCHAR(30) NOT NULL,
  file_path     VARCHAR(255),
  course_id     INT NOT NULL,
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

CREATE TABLE announcements (
  announcement_id INT AUTO_INCREMENT PRIMARY KEY,
  title           VARCHAR(100) NOT NULL,
  body            TEXT NOT NULL,
  posted_date     DATE NOT NULL,
  course_id       INT NOT NULL,
  FOREIGN KEY (course_id) REFERENCES courses(course_id)
);

-- =====================================================
-- 4. INSERT SAMPLE DATA
-- Course 4 (Intro to PHP) has no resources/announcements
-- on purpose, to demonstrate INNER JOIN vs LEFT JOIN.
-- =====================================================

INSERT INTO levels (level_id, level_name) VALUES
(1, 'Beginner'),
(2, 'Intermediate'),
(3, 'Advanced');

INSERT INTO courses (course_id, title, description, image, alt_text, length_weeks, link, link_text, level_id) VALUES
(1, 'Web Fundamentals', 'Semantic document structure, accessibility landmarks, and responsive layout patterns.', 'assets/images/web-fundamentals.jpg', 'Laptop displaying semantic HTML structure and layout wireframes on a desk', 6, '#media-lab', 'Open Module', 1),
(2, 'Data Structures', 'Complexity cheat sheets, recursion walkthroughs, and weekly practice problem sets.', 'assets/images/data-structures.jpg', 'Notebook with tree and graph diagrams beside a mechanical keyboard', 8, '#resources', 'View Sheets', 2),
(3, 'Exam Prep Packs', 'Condensed formula summaries, past-paper topic maps, and revision checklists.', 'assets/images/exam-prep.jpg', 'Highlighters, index cards, and a study planner on a wooden table', 5, '#announcements', 'See Updates', 1),
(4, 'Intro to PHP', 'Server-side basics: variables, arrays, functions and forms.', NULL, NULL, 4, '#', 'Coming Soon', 1);

INSERT INTO resources (resource_id, title, resource_type, file_path, course_id) VALUES
(1, 'CSS Grid & Flexbox Walkthrough', 'Video', 'assets/video/layout-walkthrough.mp4', 1),
(2, 'Weekly Concept Recap', 'Audio', 'assets/audio/weekly-recap.mp3', 1),
(3, 'Responsive Breakpoints Diagram', 'Image', 'assets/images/responsive-breakpoints.jpg', 1),
(4, 'Complexity Cheat Sheet', 'PDF', 'assets/docs/complexity.pdf', 2),
(5, 'Recursion Walkthrough', 'Video', 'assets/video/recursion.mp4', 2),
(6, 'Formula Summary', 'PDF', 'assets/docs/formulas.pdf', 3);

INSERT INTO announcements (announcement_id, title, body, posted_date, course_id) VALUES
(1, 'Week 1 Lab', 'Submit responsive HTML/CSS build after local testing.', '2026-12-01', 1),
(2, 'Office Hours', 'Thursdays, 3:00 PM - 5:00 PM in Lab 2B.', '2026-12-02', 2);

-- Quick check of each table
SELECT * FROM levels;
SELECT * FROM courses;
SELECT * FROM resources;
SELECT * FROM announcements;

-- =====================================================
-- 5. JOIN QUERIES
-- =====================================================

-- INNER JOIN: only courses that have resources (6 rows, Intro to PHP missing)
SELECT c.title AS course, r.title AS resource, r.resource_type
FROM courses c
INNER JOIN resources r ON r.course_id = c.course_id;

-- LEFT JOIN: all courses (7 rows, Intro to PHP shows NULL resource)
SELECT c.title AS course, r.title AS resource
FROM courses c
LEFT JOIN resources r ON c.course_id = r.course_id;

-- Three-table INNER JOIN: course + level + resource
SELECT c.title AS course, l.level_name, r.title AS resource
FROM courses c
INNER JOIN levels l ON c.level_id = l.level_id
INNER JOIN resources r ON r.course_id = c.course_id;

-- =====================================================
-- 6. VIEW
-- =====================================================

CREATE VIEW course_resources AS
SELECT c.title AS course, l.level_name, c.length_weeks,
       r.title AS resource, r.resource_type
FROM courses c
INNER JOIN levels l ON c.level_id = l.level_id
INNER JOIN resources r ON r.course_id = c.course_id;

-- Confirm the view works
SELECT * FROM course_resources;

-- =====================================================
-- 7. AGGREGATION + GROUP BY
-- Question: how many resources does each course have?
-- =====================================================

SELECT c.title, COUNT(r.resource_id) AS resource_count
FROM courses c
LEFT JOIN resources r ON c.course_id = r.course_id
GROUP BY c.course_id, c.title;

-- =====================================================
-- 8. CTE
-- Question: which courses have more than 1 resource?
-- (Requires MySQL 8+ or MariaDB 10.2+)
-- =====================================================

WITH ResourceCounts AS (
  SELECT course_id, COUNT(*) AS resource_count
  FROM resources
  GROUP BY course_id
)
SELECT c.title, rc.resource_count
FROM ResourceCounts rc
INNER JOIN courses c ON c.course_id = rc.course_id
WHERE rc.resource_count > 1;
