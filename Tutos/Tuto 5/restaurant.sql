USE restaurant;
-- question 1
SELECT commande.*
FROM client 
INNER JOIN commande
on client.idClient = commande.idClient
where nomClient ='Amina Benali';

-- question 2 
SELECT Plat.nomPlat, Comporte.quantite
FROM Commande
INNER JOIN Comporte
ON Commande.numCommande = Comporte.numCommande
INNER JOIN Plat
ON Comporte.idPlat = Plat.idPlat
WHERE numCommande = 101;

-- question 3
SELECT SUM(Plat.prixPlat * Comporte.quantite) AS totalCommande
FROM Comporte
INNER JOIN Plat
ON Comporte.idPlat = Plat.idPlat
WHERE numCommande = 101;


-- questin 4 
SELECT count(*) AS totalHarira 
FROM Plat
INNER JOIN Comporte 
ON Plat.idPlat = Comporte.idPlat
WHERE nomPlat = 'Harira';


