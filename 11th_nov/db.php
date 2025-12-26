<?php
$host = "localhost";
$user = "priyam";
$pass = "test1";
$db   = "lab11";

$conn = new mysqli($host, $user, $pass, $db);

if ($conn->connect_error) {
    die("Database connection failed");
}
?>
