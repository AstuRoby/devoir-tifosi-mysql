-- Les dix requêtes

USE tifosi;

-- Requête 1 : 
-- Afficher les noms des focaccias par ordre alphabétique
-- Résultat attendu : Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione
SELECT nom FROM focaccia ORDER BY nom ASC;
-- Résultat obtenu : identique au résultat attendu (8 lignes)
-- Écart : aucun

-- Requête 2 : 
-- Afficher le nombre total d'ingrédients
-- Résultat attendu : 25
SELECT COUNT(*) AS total_ingredients FROM ingredient;
-- Résultat obtenu : 25
-- Écart : aucun

-- Requête 3 : 
-- Afficher le prix moyen des focaccias
-- Résultat attendu : 10.375
SELECT AVG(prix) AS prix_moyen FROM focaccia;
-- Résultat obtenu : 10.375000
-- Écart : aucun, seulement plus de décimales affichées 

-- Requête 4: 
-- Afficher la liste des boissons avec leur marque, triées par nom de boisson
-- Résultat attendu : Capri-sun (Coca-cola), Coca-cola original (Coca-cola), Coca-cola zéro (Coca-cola),
-- Eau de source (Cristalline), Fanta citron (Coca-cola), Fanta orange (Coca-cola),
-- Lipton Peach (Pepsico), Lipton zéro citron (Pepsico), Monster energy ultra blue (Monster),
-- Monster energy ultra gold (Monster), Pepsi (Pepsico), Pepsi Max Zéro (Pepsico)
SELECT b.nom AS nom_boisson, m.nom AS nom_marque
FROM boisson b
JOIN marque m ON b.id_marque = m.id_marque
ORDER BY b.nom;
-- Résultat obtenu : identique au résultat attendu (12 lignes)
-- Écart : aucun

-- Requête 5: Afficher la liste des ingrédients pour une Raclaccia
-- Résultat attendu : Base Tomate, Raclette, Cresson, Ail, Champignon, Parmesan, Poivre
SELECT i.nom AS nom_ingredient, c.quantite  
FROM comprend c
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
JOIN focaccia f ON c.id_focaccia = f.id_focaccia
WHERE  f.nom = 'Raclaccia';    
-- Résultat obtenu : Ail, Base Tomate, Champignon, Cresson, Parmesan, Poivre, Raclette
-- Écart : ordre différent, par ordre alphabétique.

-- Requête 6:
-- Afficher le nom et le nombre d'ingrédients pour chaque focaccia.
-- Résultat attendu : Américaine 8, Emmentalaccia 7, Gorgonzollaccia 8, Hawaienne 9, Mozaccia 10, Paysanne 12, Raclaccia 7, Tradizione 9
SELECT f.nom AS nom_focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom;
-- Résultat obtenu : identique au résultat attendu.
-- Écart : aucun

-- Requête 7:
-- Afficher le nom de la focaccia qui a le plus d'ingrédients.
-- Résultat attendu : Paysanne
SELECT f.nom AS nom_focaccia, COUNT(c.id_ingredient) AS nombre_ingredients
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
GROUP BY f.id_focaccia, f.nom
ORDER BY nombre_ingredients DESC
LIMIT 1;
-- Résultat obtenu : Paysanne
-- Écart : aucun

-- Requête 8:
-- Afficher la liste des focaccias qui contiennent de l'ail.
-- Résultat attendu : Mozaccia, Gorgonzollaccia, Raclaccia, Paysanne.
SELECT f.nom AS nom_focaccia
FROM focaccia f
JOIN comprend c ON f.id_focaccia = c.id_focaccia
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Ail';
-- Résultat obtenu : identique au résultat attendu 
-- Écart : aucun

-- Requête 9:
-- Afficher la liste des ingrédients inutilisés.
-- Résultat attendu : Salami, Tomate cerise.
SELECT i.nom AS nom_ingredient
FROM ingredient i
LEFT JOIN comprend c ON i.id_ingredient = c.id_ingredient
WHERE c.id_ingredient IS NULL;  
-- Résultat obtenu : identique au résultat attendu 
-- Écart : aucun

-- Requête 10:
-- Afficher la liste des focaccias qui n'ont pas de champignons.
-- Résultat attendu : Américaine, Hawaienne
SELECT f.nom AS nom_focaccia
FROM focaccia f
WHERE f.id_focaccia NOT IN (
SELECT c.id_focaccia
FROM comprend c
JOIN ingredient i ON c.id_ingredient = i.id_ingredient
WHERE i.nom = 'Champignon');
-- Résultat obtenu : identique au résultat attendu
-- Écart : aucun