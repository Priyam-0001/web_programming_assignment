<?php
// If b.php is accessed directly, redirect to a.php
if (!isset($_POST['username'])) {
    header("Location: a.php");
    exit();
}
?>

<!DOCTYPE html>
<html>
<head>
    <title>Display Name</title>
</head>
<body>

<h3>Welcome</h3>

<?php
echo "Hello, <b>" . htmlspecialchars($_POST['username']) . "</b>";
?>

</body>
</html>
