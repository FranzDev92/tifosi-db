USE tifosi;

-- 1) Objectif: Noms des focaccias (ordre alphabétique)
-- Résultat attendu: [Américaine, Emmentalaccia, Gorgonzollaccia, Hawaienne, Mozaccia, Paysanne, Raclaccia, Tradizione]
SELECT nom FROM focaccia ORDER BY nom;

-- 2) Objectif: Nombre total d'ingrédients
-- Résultat attendu: 25
SELECT COUNT(*) AS nb_ingredients FROM ingredient;

-- 3) Objectif: Prix moyen des focaccias
-- Résultat attendu: 10.38
SELECT ROUND(AVG(prix),2) AS prix_moyen FROM focaccia;

-- 4) Objectif: Boissons avec leur marque (trié par boisson)
-- Résultat attendu: [['Capri-sun', 'Coca-cola'], ['Coca-cola original', 'Coca-cola'], ['Coca-cola zéro', 'Coca-cola'], ['Eau de source ', 'Cristalline'], ['Fanta citron', 'Coca-cola'], ['Fanta orange', 'Coca-cola'], ['Lipton Peach', 'Pepsico'], ['Lipton zéro citron', 'Pepsico'], ['Monster energy ultra blue', 'Monster'], ['Monster energy ultra gold', 'Monster'], ['Pepsi', 'Pepsico'], ['Pepsi Max Zéro', 'Pepsico']]
SELECT b.nom AS boisson, m.nom AS marque FROM boisson b JOIN marque m ON m.id_marque=b.id_marque ORDER BY b.nom;

-- 5) Objectif: Ingrédients de la 'Raclaccia'
-- Résultat attendu: [Base Tomate, Raclette, Cresson, Ail, Champignon, Parmesan, Poivre]
SELECT i.nom FROM focaccia f JOIN focaccia_ingredient fi ON fi.id_focaccia=f.id_focaccia JOIN ingredient i ON i.id_ingredient=fi.id_ingredient WHERE f.nom='Raclaccia' ORDER BY i.nom;

-- 6) Objectif: Nombre d'ingrédients par focaccia
-- Résultat attendu: [('Américaine', 8), ('Emmentalaccia', 7), ('Gorgonzollaccia', 8), ('Hawaienne', 9), ('Mozaccia', 10), ('Paysanne', 12), ('Raclaccia', 7), ('Tradizione', 9)]
SELECT f.nom, COUNT(fi.id_ingredient) AS nb_ingredients FROM focaccia f LEFT JOIN focaccia_ingredient fi ON fi.id_focaccia=f.id_focaccia GROUP BY f.id_focaccia,f.nom ORDER BY f.nom;

-- 7) Objectif: Focaccia avec le plus d'ingrédients
-- Résultat attendu: [Paysanne]
SELECT f.nom FROM focaccia f JOIN focaccia_ingredient fi ON fi.id_focaccia=f.id_focaccia GROUP BY f.id_focaccia,f.nom ORDER BY COUNT(fi.id_ingredient) DESC LIMIT 1;

-- 8) Objectif: Focaccias qui contiennent de l'ail
-- Résultat attendu: [Gorgonzollaccia, Mozaccia, Paysanne, Raclaccia]
SELECT DISTINCT f.nom FROM focaccia f JOIN focaccia_ingredient fi ON fi.id_focaccia=f.id_focaccia JOIN ingredient i ON i.id_ingredient=fi.id_ingredient WHERE i.nom='Ail' ORDER BY f.nom;

-- 9) Objectif: Ingrédients inutilisés
-- Résultat attendu: [Salami, Tomate cerise]
SELECT i.nom FROM ingredient i LEFT JOIN focaccia_ingredient fi ON fi.id_ingredient=i.id_ingredient WHERE fi.id_ingredient IS NULL ORDER BY i.nom;

-- 10) Objectif: Focaccias sans champignons
-- Résultat attendu: [Américaine, Hawaienne]
SELECT f.nom FROM focaccia f WHERE f.id_focaccia NOT IN (SELECT fi.id_focaccia FROM focaccia_ingredient fi JOIN ingredient i ON i.id_ingredient=fi.id_ingredient WHERE i.nom='Champignon') ORDER BY f.nom;
