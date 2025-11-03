# Tifosi – Base de données MySQL

## Objectif
Concevoir une base de données locale pour "Le Tifosi" (focaccias, ingrédients, boissons, marques, menus, clients) :
- `create_schema.sql` – création du schéma
- `insert_data.sql` – insertion des données de test (à partir des fichiers Excel fournis)
- `test_queries.sql` – 10 requêtes de vérification (avec résultats attendus en commentaires)


## Installation & exécution
```bash
# 1) Création du schéma + utilisateur applicatif
mysql -u root -p < create_schema.sql

# 2) Peuplement de la base
mysql -u root -p tifosi < insert_data.sql

# 3) Vérifications (10 requêtes)
mysql -u root -p tifosi < test_queries.sql
```

## Notes
- **Clés étrangères** avec `ON UPDATE CASCADE` et `ON DELETE RESTRICT` (sauf tables de liaisons côté parent `ON DELETE CASCADE`).
- **Contraintes**: unicité sur les noms métiers (marque, ingrédient, focaccia, menu), `CHECK` sur prix (≥0) et quantités (>0).
- **Tables d’associations**: `focaccia_ingredient (quantite)`, `menu_focaccia`, `menu_boisson`, `achat (date_achat)`.
- **Index**: ajout d’index utiles aux jointures et filtres (FKs + date d’achat).




