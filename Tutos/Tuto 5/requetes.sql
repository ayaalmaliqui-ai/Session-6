USE blog_n1;

-- 1. Afficher les articles avec leurs catégories

SELECT
    articles.titre,
    categories.libelle,
    categories.couleur
FROM articles
JOIN categories
ON articles.categorie_id = categories.id;


-- 2. Utiliser les alias pour simplifier la requête

SELECT
    a.*,
    c.libelle AS categorie_libelle,
    c.couleur AS categorie_couleur
FROM articles a
JOIN categories c
ON a.categorie_id = c.id;


-- 3. Afficher les 6 articles les plus récents avec leurs catégories

SELECT
    a.*,
    c.libelle AS categorie_libelle,
    c.couleur AS categorie_couleur
FROM articles a
JOIN categories c
ON a.categorie_id = c.id
ORDER BY a.date_creation DESC
LIMIT 6;