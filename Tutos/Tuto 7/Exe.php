<?php
require_once __DIR__ . '/../Tuto 6/db.php';

$sql1 = "
    SELECT *
    FROM articles
    WHERE date_creation >= '2022-01-01'
";

$stmt1 = $pdo->query($sql1);

$articles2022 = $stmt1->fetchAll();

$sql2 = "
    SELECT titre,contenu,date_creation
    FROM articles
    INNER JOIN categories
        ON articles.id_categorie = categories.id
    WHERE categories.nom = 'UI/UX'
";

$stmt2 = $pdo->query($sql2);

$articlesUIUX = $stmt2->fetchAll();

var_dump($articles2022);
var_dump($articlesUIUX);

?>
