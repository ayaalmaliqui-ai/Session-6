<?php
$pdo = new PDO(
    'mysql:host=localhost;dbname=blog_n1;charset=utf8mb4',
    'root',
    'Aya2026@'
);

$pdo->setAttribute(PDO::ATTR_ERRMODE, PDO::ERRMODE_EXCEPTION);
$pdo->setAttribute(PDO::ATTR_DEFAULT_FETCH_MODE, PDO::FETCH_ASSOC);