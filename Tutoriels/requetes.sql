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
ORDER BY date_creation ASC
LIMIT 6;


-- Requête SQL : Extraction des articles avec jointure sur les catégories
-- Projet : Blog Personnel N1

USE blog_n1;

SELECT 
    a.*, 
    c.libelle AS categorie_libelle, 
    c.couleur AS categorie_couleur
FROM articles a
JOIN categories c ON a.categorie_id = c.id
ORDER BY a.date_creation DESC
LIMIT 6;