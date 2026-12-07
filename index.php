<?php
$host = 'localhost';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';
$db = 'pharmacy_db';

$options = [
  PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
  PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
  ];

try {
  $pdo = new PDO("mysql:host=$host;charset=$charset", $user, $pass, $options);
  $pdo->exec("CREATE DATABASE IF NOT EXISTS '$db' CHARACTER SET $charset");
  echo "✓ Database created/verified<br>\n";
    
  $pdo = new PDO("mysql:host=$host;dbname=$db;charset=$charset", $user, $pass, $options);
  echo "✓ Connected to $db";
} catch (PDOException $e) {
    die("Error: " . $e->getMessage() . "\n");
  }
  
?>
