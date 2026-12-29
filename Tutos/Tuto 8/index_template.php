<!DOCTYPE html>
<html lang="fr">

<head>
    <meta charset="UTF-8">
    <meta name="viewport" content="width=device-width, initial-scale=1.0">
    <title>Mon Blog</title>
</head>

<body>

    <header>
        <h1>Mon Blog</h1>
        <p>Découvrez nos derniers articles</p>
    </header>

    <nav class="categories">
        <h2>Nos catégories</h2>

        <?php foreach ($categories as $categorie): ?>

            <span class="badge <?= ($categorie['couleur']) ?>">
                <?= ($categorie['libelle']) ?>
            </span>

        <?php endforeach; ?>
    </nav>

    <main>

        <h2>Derniers articles</h2>

        <section class="articles">

            <?php foreach ($articles as $article): ?>

                <article class="card">
                        <span class="badge <?= ($article['categorie_couleur']) ?>">
                            <?= ($article['categorie_libelle']) ?>
                        </span>

                        <h3>
                            <?= ($article['titre']) ?>
                        </h3>

                        <p>
                            <?= ($article['contenu']) ?>
                        </p>

                        <span>
                            Publié le :
                            <?= date('d/m/Y', strtotime($article['date_creation'])) ?>
                        </span>

                    </div>

                </article>

            <?php endforeach; ?>

        </section>

    </main>

    <footer>
        <p>&copy; 2026 Mon Blog - Tous droits réservés</p>
    </footer>

</body>
</html>
