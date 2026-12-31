<!DOCTYPE html>
<html lang="fr">
<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Ma Bibliothèque</title>
    <link rel="stylesheet" href="style.css">
</head>

<body>
    <header>
        <h1>Ma Bibliothèque</h1>
        <p>Découvrez notre collection de livres</p>
    </header>

    <section class="statistiques">
        <div class="stat">
            <strong><?php echo $totalLivres; ?></strong>
            <span>Livres au total</span>
        </div>

        <div class="stat">
            <strong class="texte-dispo">
                <?php echo $livresDisponibles; ?>
            </strong>
            <span>Disponibles</span>
        </div>

        <div class="stat">
            <strong class="texte-indispo">
                <?php echo $livresIndisponibles; ?>
            </strong>
            <span>Non disponibles</span>
        </div>
    </section>


    <main>
        <h2 class="titre-section">Notre collection</h2>
        <section class="grille">
            <?php foreach ($livres as $livre): ?>
                <article class="carte">
                    <?php if ($livre['disponible'] == 1): ?>
                        <span class="statut dispo">
                            Disponible
                        </span>
                    <?php else: ?>

                        <span class="statut indispo">
                            Non disponible
                        </span>

                    <?php endif; ?>


                    <div class="infos">

                        <h2>
                            <?php echo($livre['titre']); ?>
                        </h2>

                        <span class="categorie">
                            <?php echo ($livre['categorie']); ?>
                        </span>

                        <dl>

                            <dt>Auteur</dt>

                            <dd>
                                <?php echo ($livre['auteur']); ?>
                            </dd>


                            <dt>Année</dt>

                            <dd>
                                <?php echo $livre['annee']; ?>
                            </dd>


                            <dt>Prix</dt>

                            <dd class="prix">
                                <?php echo $livre['prix']; ?> DH
                            </dd>

                        </dl>

                    </div>

                </article>

            <?php endforeach; ?>

        </section>

    </main>


    <footer>

        <p>Ma Bibliothèque</p>

    </footer>

</body>

</html>
