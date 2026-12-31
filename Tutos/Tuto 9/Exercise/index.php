<?php
require_once 'db.php';

$sql = "SELECT
            livres.id,
            livres.titre,
            livres.auteur,
            livres.annee_publication AS annee,
            livres.prix,
            livres.disponible,
            categories.nom AS categorie
        FROM livres
        INNER JOIN categories
        ON livres.categorie_id = categories.id
        ORDER BY livres.id ASC";


$stmt = $pdo->query($sql);
$livres = $stmt->fetchAll();
$totalLivres = count($livres);
$livresDisponibles = 0;

foreach ($livres as $livre) {
    if ($livre['disponible'] == 1) {
        $livresDisponibles++;
    }
}

$livresIndisponibles = $totalLivres - $livresDisponibles;
require_once 'index_template.php';
