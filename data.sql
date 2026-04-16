DROP TABLE IF EXISTS clients;
DROP TABLE IF EXISTS produits;
DROP TABLE IF EXISTS ventes;


CREATE TABLE clients (
    id INTEGER PRIMARY KEY, 
    nom TEXT,
    ville TEXT
);

CREATE TABLE produits (
    id INTEGER PRIMARY KEY,
    nom TEXT,
    prix REAL 
);

CREATE TABLE ventes (
    id INTEGER PRIMARY KEY, 
    clients_id INTEGER, 
    produits_id INTEGER, 
    quantite INTEGER, 
    date TEXT
);

INSERT INTO clients VALUES
(1, 'Melvin', 'Paris'),
(2, 'Lucas', 'Lyon'),
(3, 'Sarah', 'Marseille');

INSERT INTO produits VALUES
(1, 'Ballon', 20),
(2, 'Chaussures', 80),
(3, 'Maillot', 50);

INSERT INTO ventes VALUES
(1, 1, 1, 2, '2024-01-10'),
(2, 2, 2, 1, '2024-01-11'),
(3, 1, 3, 1, '2024-01-12'),
(4, 3, 1, 3, '2024-01-13');

