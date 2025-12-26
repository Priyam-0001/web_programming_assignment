<!DOCTYPE html>
<html>
<head>
    <title>Positive / Negative / Zero</title>
</head>
<body>

<h3>Check Number Type</h3>

<form method="post">
    Enter an Integer:
    <input type="number" name="num">
    <input type="submit" value="Check">
</form>

<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $num = $_POST["num"];

    if ($num > 0) {
        echo "<p>The number is <b>Positive</b></p>";
    } elseif ($num < 0) {
        echo "<p>The number is <b>Negative</b></p>";
    } else {
        echo "<p>The number is <b>Zero</b></p>";
    }
}
?>

</body>
</html>
