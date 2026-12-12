
<!DOCTYPE html>
<html lang="en">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Week 2 - Advanced PHP</title>
</head>
<body>
    <h1>Week 2 - Advanced PHP</h1>
    <p>Full Stack Web Development - Week 2 Tutorial</p>

    <ul>
        <?php
            $categories = ["Laptops", "Phones", "Accessories", "Audio"];

            foreach ($categories as $category) {
                echo "<li>" . htmlspecialchars($category) . "</li>";
            }
        ?>
    </ul>

</body>
</html>
