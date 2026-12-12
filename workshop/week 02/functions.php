<?php

// Formats a number as "1 week" or "6 weeks"
function formatDuration($weeks) {
    return $weeks === 1 ? "1 week" : $weeks . " weeks";
}

// Keeps only the courses at one level
function getCoursesByLevel($courses, $level) {
    return array_filter(
        $courses,
        fn($course) => $course["category"]["Level"] === $level
    );
}

// Builds the "Title (Length)" list
function getCourseSummaries($courses) {
    return array_map(
        fn($course) => $course["title"] . " (" . formatDuration((int) $course["category"]["Length"]) . ")",
        $courses
    );
}

// Adds up all the course lengths
function getTotalWeeks($courses) {
    return array_reduce(
        $courses,
        fn($total, $course) => $total + (int) $course["category"]["Length"],
        0
    );
}
