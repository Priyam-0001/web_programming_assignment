<!DOCTYPE html>
<html>
<head>
    <title>Fibonacci Series in PHP</title>
</head>
<body>

<h3>First 20 Fibonacci Numbers</h3>

<?php
$n1 = 0;
$n2 = 1;

echo $n1 . "<br>";
echo $n2 . "<br>";

for ($i = 3; $i <= 20; $i++) {
    $next = $n1 + $n2;
    echo $next . "<br>";
    $n1 = $n2;
    $n2 = $next;
}
?>

</body>
</html>
