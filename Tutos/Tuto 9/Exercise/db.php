<?php

$host = 'localhost';
$dbname = 'bibliotheque';
$user = 'root';
$pass = 'Aya2026@';

try {
    $pdo = new PDO("mysql:host=$host;dbname=$dbname;charset=utf8mb4", $user, $pass, [
        PDO::ATTR_ERRMODE => PDO::ERRMODE_EXCEPTION,
        PDO::ATTR_DEFAULT_FETCH_MODE => PDO::FETCH_ASSOC,
    ]);
} catch (PDOException $e) {
    error_log($e->getMessage());
    die('Erreur de connexion à la base de données. Vérifiez db.php.');
}
