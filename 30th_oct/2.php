<!DOCTYPE html>
<html>
<head>
    <title>Prime Number Check</title>
</head>
<body>

<h3>Check Prime Number</h3>

<form method="post">
    Enter a Positive Integer:
    <input type="number" name="num" min="1" required>
    <input type="submit" value="Check">
</form>

<?php
if ($_SERVER["REQUEST_METHOD"] == "POST") {
    $num = $_POST["num"];
    $isPrime = true;

    if ($num <= 1) {
        $isPrime = false;
    } else {
        for ($i = 2; $i <= sqrt($num); $i++) {
            if ($num % $i == 0) {
                $isPrime = false;
                break;
            }
        }
    }

    if ($isPrime) {
        echo "<p><b>$num is a Prime number</b></p>";
    } else {
        echo "<p><b>$num is NOT a Prime number</b></p>";
    }
}
?>

</body>
</html>
