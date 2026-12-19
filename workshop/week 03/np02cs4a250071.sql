-- phpMyAdmin SQL Dump
-- version 5.2.3deb1
-- https://www.phpmyadmin.net/
--
-- Host: localhost:3306
-- Generation Time: Dec 19, 2026 at 05:45 AM
-- Server version: 11.8.6-MariaDB-5ubuntu0.1 from Ubuntu
-- PHP Version: 8.5.4

SET SQL_MODE = "NO_AUTO_VALUE_ON_ZERO";
START TRANSACTION;
SET time_zone = "+00:00";


/*!40101 SET @OLD_CHARACTER_SET_CLIENT=@@CHARACTER_SET_CLIENT */;
/*!40101 SET @OLD_CHARACTER_SET_RESULTS=@@CHARACTER_SET_RESULTS */;
/*!40101 SET @OLD_COLLATION_CONNECTION=@@COLLATION_CONNECTION */;
/*!40101 SET NAMES utf8mb4 */;

--
-- Database: `np02cs4a250071`
--

-- --------------------------------------------------------

--
-- Table structure for table `announcements`
--

CREATE TABLE `announcements` (
  `announcement_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `body` text NOT NULL,
  `posted_date` date NOT NULL,
  `course_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `announcements`
--

INSERT INTO `announcements` (`announcement_id`, `title`, `body`, `posted_date`, `course_id`) VALUES
(1, 'Week 1 Lab', 'Submit responsive HTML/CSS build after local testing.', '2026-12-01', 1),
(2, 'Office Hours', 'Thursdays, 3:00 PM - 5:00 PM in Lab 2B.', '2026-12-02', 2);

-- --------------------------------------------------------

--
-- Table structure for table `courses`
--

CREATE TABLE `courses` (
  `course_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `description` text NOT NULL,
  `image` varchar(255) DEFAULT NULL,
  `alt_text` varchar(255) DEFAULT NULL,
  `length_weeks` int(11) NOT NULL,
  `link` varchar(100) DEFAULT NULL,
  `link_text` varchar(50) DEFAULT NULL,
  `level_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `courses`
--

INSERT INTO `courses` (`course_id`, `title`, `description`, `image`, `alt_text`, `length_weeks`, `link`, `link_text`, `level_id`) VALUES
(1, 'Web Fundamentals', 'Semantic document structure, accessibility landmarks, and responsive layout patterns.', 'assets/images/web-fundamentals.jpg', 'Laptop displaying semantic HTML structure and layout wireframes on a desk', 6, '#media-lab', 'Open Module', 1),
(2, 'Data Structures', 'Complexity cheat sheets, recursion walkthroughs, and weekly practice problem sets.', 'assets/images/data-structures.jpg', 'Notebook with tree and graph diagrams beside a mechanical keyboard', 8, '#resources', 'View Sheets', 2),
(3, 'Exam Prep Packs', 'Condensed formula summaries, past-paper topic maps, and revision checklists.', 'assets/images/exam-prep.jpg', 'Highlighters, index cards, and a study planner on a wooden table', 5, '#announcements', 'See Updates', 1),
(4, 'Intro to PHP', 'Server-side basics: variables, arrays, functions and forms.', NULL, NULL, 4, '#', 'Coming Soon', 1);

-- --------------------------------------------------------

--
-- Stand-in structure for view `course_resources`
-- (See below for the actual view)
--
CREATE TABLE `course_resources` (
`course` varchar(100)
,`level_name` varchar(30)
,`length_weeks` int(11)
,`resource` varchar(100)
,`resource_type` varchar(30)
);

-- --------------------------------------------------------

--
-- Table structure for table `levels`
--

CREATE TABLE `levels` (
  `level_id` int(11) NOT NULL,
  `level_name` varchar(30) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `levels`
--

INSERT INTO `levels` (`level_id`, `level_name`) VALUES
(3, 'Advanced'),
(1, 'Beginner'),
(2, 'Intermediate');

-- --------------------------------------------------------

--
-- Table structure for table `resources`
--

CREATE TABLE `resources` (
  `resource_id` int(11) NOT NULL,
  `title` varchar(100) NOT NULL,
  `resource_type` varchar(30) NOT NULL,
  `file_path` varchar(255) DEFAULT NULL,
  `course_id` int(11) NOT NULL
) ENGINE=InnoDB DEFAULT CHARSET=utf8mb4 COLLATE=utf8mb4_uca1400_ai_ci;

--
-- Dumping data for table `resources`
--

INSERT INTO `resources` (`resource_id`, `title`, `resource_type`, `file_path`, `course_id`) VALUES
(1, 'CSS Grid & Flexbox Walkthrough', 'Video', 'assets/video/layout-walkthrough.mp4', 1),
(2, 'Weekly Concept Recap', 'Audio', 'assets/audio/weekly-recap.mp3', 1),
(3, 'Responsive Breakpoints Diagram', 'Image', 'assets/images/responsive-breakpoints.jpg', 1),
(4, 'Complexity Cheat Sheet', 'PDF', 'assets/docs/complexity.pdf', 2),
(5, 'Recursion Walkthrough', 'Video', 'assets/video/recursion.mp4', 2),
(6, 'Formula Summary', 'PDF', 'assets/docs/formulas.pdf', 3);

--
-- Indexes for dumped tables
--

--
-- Indexes for table `announcements`
--
ALTER TABLE `announcements`
  ADD PRIMARY KEY (`announcement_id`),
  ADD KEY `course_id` (`course_id`);

--
-- Indexes for table `courses`
--
ALTER TABLE `courses`
  ADD PRIMARY KEY (`course_id`),
  ADD KEY `level_id` (`level_id`);

--
-- Indexes for table `levels`
--
ALTER TABLE `levels`
  ADD PRIMARY KEY (`level_id`),
  ADD UNIQUE KEY `level_name` (`level_name`);

--
-- Indexes for table `resources`
--
ALTER TABLE `resources`
  ADD PRIMARY KEY (`resource_id`),
  ADD KEY `course_id` (`course_id`);

--
-- AUTO_INCREMENT for dumped tables
--

--
-- AUTO_INCREMENT for table `announcements`
--
ALTER TABLE `announcements`
  MODIFY `announcement_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=3;

--
-- AUTO_INCREMENT for table `courses`
--
ALTER TABLE `courses`
  MODIFY `course_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=5;

--
-- AUTO_INCREMENT for table `levels`
--
ALTER TABLE `levels`
  MODIFY `level_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=4;

--
-- AUTO_INCREMENT for table `resources`
--
ALTER TABLE `resources`
  MODIFY `resource_id` int(11) NOT NULL AUTO_INCREMENT, AUTO_INCREMENT=7;

-- --------------------------------------------------------

--
-- Structure for view `course_resources`
--
DROP TABLE IF EXISTS `course_resources`;

CREATE ALGORITHM=UNDEFINED DEFINER=`np02cs4a250071`@`localhost` SQL SECURITY DEFINER VIEW `course_resources`  AS SELECT `c`.`title` AS `course`, `l`.`level_name` AS `level_name`, `c`.`length_weeks` AS `length_weeks`, `r`.`title` AS `resource`, `r`.`resource_type` AS `resource_type` FROM ((`courses` `c` join `levels` `l` on(`c`.`level_id` = `l`.`level_id`)) join `resources` `r` on(`r`.`course_id` = `c`.`course_id`)) ;

--
-- Constraints for dumped tables
--

--
-- Constraints for table `announcements`
--
ALTER TABLE `announcements`
  ADD CONSTRAINT `announcements_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`);

--
-- Constraints for table `courses`
--
ALTER TABLE `courses`
  ADD CONSTRAINT `courses_ibfk_1` FOREIGN KEY (`level_id`) REFERENCES `levels` (`level_id`);

--
-- Constraints for table `resources`
--
ALTER TABLE `resources`
  ADD CONSTRAINT `resources_ibfk_1` FOREIGN KEY (`course_id`) REFERENCES `courses` (`course_id`);
COMMIT;

/*!40101 SET CHARACTER_SET_CLIENT=@OLD_CHARACTER_SET_CLIENT */;
/*!40101 SET CHARACTER_SET_RESULTS=@OLD_CHARACTER_SET_RESULTS */;
/*!40101 SET COLLATION_CONNECTION=@OLD_COLLATION_CONNECTION */;
