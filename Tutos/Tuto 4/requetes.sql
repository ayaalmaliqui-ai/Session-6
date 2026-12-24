-- Requêtes SQL : Sélection simple, projection, tri et limitation
-- Projet : Blog Personnel N1

USE blog_n1;

-- 1. Sélection de toutes les colonnes
SELECT * FROM articles;

-- 2. Projection de colonnes ciblées
SELECT id, titre, date_creation, image, categorie_id FROM articles;

-- 3. Sélection avec tri chronologique décroissant et limite
SELECT id, titre, date_creation, image, categorie_id
FROM articles
ORDER BY date_creation DESC
LIMIT 6;