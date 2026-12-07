<?php
$host = 'localhost';
$user = 'root';
$pass = '';
$charset = 'utf8mb4';
$db = 'pharmacy_db';

try {
  $pdo = new PDO("mysql:host=$host;charset=utf8mb4", $user, $pass);
  $pdo->exec('CREATE DATABASE IF NOT EXISTS pharmacy_db');
    echo "✓ Database created/verified\n";
    
    $pdo = new PDO("mysql:host=$host;dbname=pharmacy_db;charset=utf8mb4", $user, $pass);
} catch (PDOException $e) {
    die("Error: " . $e->getMessage() . "\n");
  }
  
?>
