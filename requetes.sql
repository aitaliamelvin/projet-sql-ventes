SELECT clients.nom, produits.nom,ventes.quantite
FROM ventes
JOIN clients ON ventes.clients_id = clients.id
JOIN produits ON ventes.produits_id = produits.id;

SELECT clients.nom, SUM(produits.prix * ventes.quantite) AS CA 
FROM ventes
JOIN clients ON ventes.clients_id = clients.id
JOIN produits ON ventes.produits_id = produits.id
GROUP BY clients.nom;

SELECT produits.nom, SUM(ventes.quantite) AS total
FROM ventes 
JOIN produits ON ventes.produits_id = produits.id 
GROUP BY produits.nom
ORDER BY total DESC; 

SELECT SUM(produits.prix * ventes.quantite) AS CA_total
FROM ventes 
JOIN produits ON ventes.produits_id = produits.id 
WHERE date >= '2024-01-11';

SELECT clients.ville, SUM(produits.prix * ventes.quantite) AS CA 
FROM ventes
JOIN clients ON ventes.clients_id = clients.id 
JOIN produits ON ventes.produits_id = produits.id 
GROUP BY clients.ville;

SELECT clients.nom, SUM(produits.prix * ventes.quantite) AS CA 
FROM ventes
JOIN clients ON ventes.clients_id = clients.id 
JOIN produits ON ventes.produits_id = produits.id 
GROUP BY clients.nom
ORDER BY CA DESC
LIMIT 1;

SELECT date, COUNT(*) AS nb_ventes
FROM ventes
GROUP BY date 
ORDER BY date;

SELECT produits.nom, SUM(produits.prix * ventes.quantite) AS CA 
FROM ventes 
JOIN clients ON ventes.clients_id = clients.id 
JOIN produits ON ventes.produits_id = produits.id 
GROUP BY produits.nom
ORDER BY CA DESC 
LIMIT 1; 