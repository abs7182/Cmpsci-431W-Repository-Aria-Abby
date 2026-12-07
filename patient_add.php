<?php
require_once '../config/config/db.php';
require_once 'check_admin.php';

$message = '';

if ($_Server['REQUEST_METHOD'] ==='POST') {
  $PatientID = $_POST['PatientID'] ?? '';
  $FirstName = $_POST['FirstName'] ?? '';
  $LastName = $_POST['LastName'] ?? '';
  $DateOfBirth = $_POST['DateOfBirth'] ?? '';
  $Email = $_POST['Email'] ?? '';
  $PhoneNum = $_POST['PhoneNum'] ?? '';

    if ($ ) {
      
    } else {
        try {
          $stmt = $pdo->prepare(INSERT INTO Patients (PatientID, FirstName, LastName, dob, Email, phoneNum) VALUES (?, ?, ?, ?, ?, ?)");
          $stmt->execute([($PatientID, $FirstName, $LastName, $dob, $Email, $phoneNum]);
          exit;
        } catch (Exception $e) {
            $message = 'Error: ' . $e->getMessage();
          }
      }
}

?>

<!DOCTYPE html>
<html lang="en">
<head>
  <meta charset="UTF-8">
  
  <title>Add Patient</title>
  
  <style>
  </style>
</head>
    
