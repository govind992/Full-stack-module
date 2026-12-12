<?php
require_once 'functions.php';
require_once 'functions.php'; // Task 5 test: loading twice causes no error

$featuredCourses = [
    [
        "title" => "Web Fundamentals",
        "description" => "Semantic document structure, accessibility landmarks, and responsive layout patterns.",
        "image" => "assets/images/web-fundamentals.jpg",
        "alt" => "Laptop displaying semantic HTML structure and layout wireframes on a desk",
        "category" => ["Level" => "Beginner", "Length" => "6 weeks"],
        "link" => "#media-lab",
        "linkText" => "Open Module"
    ],
    [
        "title" => "Data Structures",
        "description" => "Complexity cheat sheets, recursion walkthroughs, and weekly practice problem sets.",
        "image" => "assets/images/data-structures.jpg",
        "alt" => "Notebook with tree and graph diagrams beside a mechanical keyboard",
        "category" => ["Level" => "Intermediate", "Length" => "8 weeks"],
        "link" => "#resources",
        "linkText" => "View Sheets"
    ],
    [
        "title" => "Exam Prep Packs",
        "description" => "Condensed formula summaries, past-paper topic maps, and revision checklists.",
        "image" => "assets/images/exam-prep.jpg",
        "alt" => "Highlighters, index cards, and a study planner on a wooden table",
        "category" => ["Level" => "Beginner", "Length" => "5 weeks"],
        "link" => "#announcements",
        "linkText" => "See Updates"
    ],
];

$beginnerCourses = getCoursesByLevel($featuredCourses, "Beginner");
$courseSummaries = getCourseSummaries($featuredCourses);
$totalWeeks = getTotalWeeks($featuredCourses);
?>
<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8" />
  <meta name="viewport" content="width=device-width, initial-scale=1.0" />
  <title>no cost camp — Student Learning Resource Platform</title>
  <link rel="stylesheet" href="styles.css" />
</head>
<body>
  <header class="site-header">
    <div class="header-inner">
      <div class="brand">
        <a href="#top" class="brand-name">no cost camp</a>
        <p class="brand-tagline">Open notes, lecture media, and study guides</p>
      </div>

      <nav class="main-nav" aria-label="Primary Navigation">
        <ul class="nav-list">
          <li><a href="#courses">Courses</a></li>
          <li><a href="#media-lab">Media Lab</a></li>
          <li><a href="#announcements">Announcements</a></li>
          <li><a href="#resources">Study Lists</a></li>
        </ul>
      </nav>
    </div>
  </header>

  <div class="workspace-grid" id="top">
    <main class="main-content">
      <section id="courses" class="content-section" aria-labelledby="courses-heading">
        <div class="section-header">
          <h1 id="courses-heading">Core Modules &amp; Study Guides</h1>
          <p>Curated semester materials structured for quick review and lab prep.</p>
        </div>

        <div class="card-grid">
          <?php foreach ($featuredCourses as $course): ?>
            <article class="resource-card">
              <img src="<?= $course["image"] ?>" alt="<?= $course["alt"] ?>" />
              <div class="card-body">
                <h3><?= $course["title"] ?></h3>
                <p><?= $course["description"] ?></p>
                <p class="card-meta"><?= $course["category"]["Level"] ?> · <?= $course["category"]["Length"] ?></p>
                <a href="<?= $course["link"] ?>" class="card-link"><?= $course["linkText"] ?></a>
              </div>
            </article>
          <?php endforeach; ?>
        </div>
      </section>

      <section id="beginner" class="content-section" aria-labelledby="beginner-heading">
        <h2 id="beginner-heading">Beginner Courses</h2>
        <div class="card-grid">
          <?php foreach ($beginnerCourses as $course): ?>
            <article class="resource-card">
              <img src="<?= $course["image"] ?>" alt="<?= $course["alt"] ?>" />
              <div class="card-body">
                <h3><?= $course["title"] ?></h3>
                <p><?= $course["description"] ?></p>
                <p class="card-meta"><?= $course["category"]["Level"] ?> · <?= $course["category"]["Length"] ?></p>
                <a href="<?= $course["link"] ?>" class="card-link"><?= $course["linkText"] ?></a>
              </div>
            </article>
          <?php endforeach; ?>
        </div>
      </section>

      <section id="glance" class="content-section" aria-labelledby="glance-heading">
        <h2 id="glance-heading">Course at a glance</h2>
        <ul>
          <?php foreach ($courseSummaries as $summary): ?>
            <li><?= $summary ?></li>
          <?php endforeach; ?>
        </ul>
        <p>Total study time: <?= formatDuration($totalWeeks) ?></p>
      </section>

      <section id="media-lab" class="content-section" aria-labelledby="media-heading">
        <div class="section-header">
          <h2 id="media-heading">Lecture Video &amp; Audio Briefings</h2>
          <p>Review recorded walkthroughs and concise audio summaries between sessions.</p>
        </div>

        <div class="media-stack">
          <article class="media-card">
            <h3>CSS Grid &amp; Flexbox Walkthrough</h3>
            <p>Short lab demo showing how rows, columns, and flexible alignment work together.</p>
            <video controls preload="metadata" poster="assets/images/video-poster.jpg">
              <source src="assets/video/layout-walkthrough.mp4" type="video/mp4" />
              Your browser does not support the HTML5 video element.
            </video>
          </article>

          <article class="media-card">
            <h3>Weekly Concept Recap (Audio)</h3>
            <p>A concise spoken summary of key definitions and common layout pitfalls.</p>
            <audio controls preload="metadata">
              <source src="assets/audio/weekly-recap.mp3" type="audio/mpeg" />
              Your browser does not support the HTML5 audio element.
            </audio>
          </article>
        </div>

        <figure class="diagram-figure">
          <img
            src="assets/images/responsive-breakpoints.jpg"
            alt="Diagram illustrating mobile, tablet, and desktop screen layouts adapting to viewport width"
          />
          <figcaption>
            Figure 1: Adapting multi-column layouts across mobile, tablet, and desktop viewports using media queries.
          </figcaption>
        </figure>
      </section>
    </main>

    <aside class="sidebar" aria-label="Academic Sidebar">
      <section id="announcements" class="sidebar-card">
        <h2>Announcements</h2>
        <ul class="info-list">
          <li><strong>Week 1 Lab:</strong> Submit responsive HTML/CSS build after local testing.</li>
          <li><strong>Office Hours:</strong> Thursdays, 3:00 PM – 5:00 PM in Lab 2B.</li>
        </ul>
      </section>

      <section id="resources" class="sidebar-card">
        <h2>Quick Reference</h2>
        <ul class="link-list">
          <li><a href="https://developer.mozilla.org/" target="_blank" rel="noopener noreferrer">MDN Web Docs</a></li>
          <li><a href="https://fullstack.bicnepal.edu.np/guide" target="_blank" rel="noopener noreferrer">BIC Student Deployment Guide</a></li>
        </ul>
      </section>
    </aside>
  </div>

  <footer class="site-footer">
    <div class="footer-grid">
      <div>
        <p class="footer-brand">no cost camp</p>
        <p>Student Learning Resource Platform — Week 2 Workshop</p>
      </div>
      <nav aria-label="Footer Navigation">
        <ul class="footer-links">
          <li><a href="#courses">Courses</a></li>
          <li><a href="#media-lab">Media Lab</a></li>
          <li><a href="#top">Back to Top</a></li>
        </ul>
      </nav>
    </div>
  </footer>
</body>
</html>