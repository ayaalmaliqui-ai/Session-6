-- PARTIE 1 : Creation de la base de donnees
-- ==========================================

CREATE DATABASE bibliotheque;

USE bibliotheque;

-- PARTIE 2 : Creation des tables
-- ==========================================

-- Table categories

CREATE TABLE categories (
    id INT PRIMARY KEY AUTO_INCREMENT,
    nom VARCHAR(50) NOT NULL,
    description VARCHAR(150)
);

-- Table livres

CREATE TABLE livres (
    id INT PRIMARY KEY AUTO_INCREMENT,
    titre VARCHAR(100) NOT NULL,
    auteur VARCHAR(100) NOT NULL,
    annee_publication INT,
    prix DECIMAL(6,2),
    disponible BOOLEAN,
    categorie_id INT,
    FOREIGN KEY (categorie_id) REFERENCES categories(id)
);

-- PARTIE 3 : Insertion des donnees
-- ==========================================

INSERT INTO categories (id, nom, description) VALUES
(1, 'Informatique', 'Livres sur la programmation'),
(2, 'Roman', 'Romans et litterature'),
(3, 'Science', 'Livres scientifiques');


-- Insertion dans la table livres

INSERT INTO livres
(id, titre, auteur, annee_publication, prix, disponible, categorie_id)
VALUES
(1, 'PHP pour debutants', 'Jean Martin', 2022, 120, 1, 1),
(2, 'Apprendre SQL', 'Sara Ali', 2023, 150, 1, 1),
(3, 'Le Petit Prince', 'Antoine de Saint-Exupery', 1943, 80, 1, 2),
(4, 'Les Miserables', 'Victor Hugo', 1862, 100, 0, 2),
(5, 'L univers', 'Marc Dupont', 2021, 200, 1, 3),
(6, 'JavaScript moderne', 'Paul Bernard', 2024, 180, 0, 1),
(7, 'La science du vivant', 'Nadia Karim', 2020, 130, 1, 3);

-- PARTIE 4 : Requetes SELECT simples
-- ==========================================

-- 5. Afficher tous les livres

SELECT * FROM livres;

-- 6. Afficher uniquement les titres et les auteurs

SELECT titre, auteur FROM livres;

-- 7. Afficher les livres dont le prix est superieur a 120 DH

SELECT * FROM livres
WHERE prix > 120;

-- 8. Afficher les livres disponibles

SELECT * FROM livres
WHERE disponible = 1;

-- 9. Afficher les livres publies apres l'annee 2020

SELECT * FROM livres
WHERE annee_publication > 2020;

-- 10. Afficher les livres dont le prix est entre 100 et 180 DH

SELECT * FROM livres
WHERE prix BETWEEN 100 AND 180;

-- 11. Afficher les livres dont le titre contient JavaScript

SELECT * FROM livres
WHERE titre LIKE '%JavaScript%';

-- 12. Classer les livres par prix decroissant

SELECT * FROM livres
ORDER BY prix DESC;

-- 13. Afficher les trois livres les plus chers

SELECT * FROM livres
ORDER BY prix DESC
LIMIT 3;

-- 14. Afficher le nombre total de livres

SELECT COUNT(*) AS total_livres
FROM livres;

-- 15. Afficher le prix moyen des livres

SELECT AVG(prix) AS prix_moyen
FROM livres;

-- 16. Afficher le prix le plus eleve

SELECT MAX(prix) AS prix_maximum
FROM livres;

-- 17. Afficher le livre le plus cher par categorie

SELECT *
FROM livres l
WHERE prix = (
    SELECT MAX(prix)
    FROM livres
    WHERE categorie_id = l.categorie_id
);

-- 18. Afficher le nombre de livres disponibles

SELECT COUNT(*) AS livres_disponibles
FROM livres
WHERE disponible = 1;

-- 19. Afficher le nombre de livres pour chaque categorie

SELECT categorie_id, COUNT(*) AS nombre_livres
FROM livres
GROUP BY categorie_id;

-- 20. Afficher les categories qui possedent plus de deux livres

SELECT categorie_id, COUNT(*) AS nombre_livres
FROM livres
GROUP BY categorie_id
HAVING COUNT(*) > 2;

-- 21. Afficher le titre de chaque livre avec le nom de sa catégorie.
SELECT livres.titre, categories.nom
FROM livres
INNER JOIN categories
ON livres.categorie_id = categories.id;

-- 22. Afficher les livres appartenant à la catégorie « Informatique ».
SELECT livres.*
FROM livres
INNER JOIN categories
ON livres.categorie_id = categories.id
WHERE categories.nom = 'Informatique';

-- 23. Afficher les livres disponibles avec le nom de leur catégorie.
SELECT livres.titre, livres.auteur, categories.nom
FROM livres
INNER JOIN categories
ON livres.categorie_id = categories.id
WHERE livres.disponible = 1;

-- 24. Afficher le titre, l’auteur et le nom de la catégorie
-- des livres publiés après 2020.
SELECT livres.titre, livres.auteur, categories.nom
FROM livres
INNER JOIN categories
ON livres.categorie_id = categories.id
WHERE livres.annee_publication > 2020;

-- 25. Afficher le nombre de livres appartenant à chaque catégorie.
SELECT categories.nom, COUNT(livres.id) AS nombre_livres
FROM categories
INNER JOIN livres
ON categories.id = livres.categorie_id
GROUP BY categories.id, categories.nom;

-- 26. Afficher les catégories (nom) qui possèdent plus de deux livres.
SELECT categories.nom, COUNT(livres.id) AS nombre_livres
FROM categories
INNER JOIN livres
ON categories.id = livres.categorie_id
GROUP BY categories.id, categories.nom
HAVING COUNT(livres.id) > 2;

-- 27. Afficher les catégories (nom) qui ne possèdent aucun livre.
SELECT categories.nom
FROM categories
LEFT JOIN livres
ON categories.id = livres.categorie_id
WHERE livres.id IS NULL;
