-- =====================================================================
-- V3 : référentiel initial (catégories d'objets et zones).
-- Données de référence nécessaires en production comme en démo.
-- Pour ajouter une catégorie ou une zone : nouvelle migration du socle (V4, V5…).
-- =====================================================================

INSERT INTO categorie_objet (code, libelle) VALUES ('MOBILIER', 'Mobilier');
INSERT INTO categorie_objet (code, libelle) VALUES ('ELECTROMENAGER', 'Électroménager');
INSERT INTO categorie_objet (code, libelle) VALUES ('INFORMATIQUE', 'Matériel informatique');
INSERT INTO categorie_objet (code, libelle) VALUES ('VETEMENTS', 'Vêtements');
INSERT INTO categorie_objet (code, libelle) VALUES ('LIVRES', 'Livres et médias');
INSERT INTO categorie_objet (code, libelle) VALUES ('JOUETS', 'Jouets et puériculture');
INSERT INTO categorie_objet (code, libelle) VALUES ('VAISSELLE', 'Vaisselle et cuisine');
INSERT INTO categorie_objet (code, libelle) VALUES ('MOBILITE', 'Vélos et mobilité');
INSERT INTO categorie_objet (code, libelle) VALUES ('LINGE', 'Linge de maison');
INSERT INTO categorie_objet (code, libelle) VALUES ('SPORT', 'Sport et loisirs');

INSERT INTO zone (code, nom) VALUES ('PARIS_NORD', 'Paris Nord (17e, 18e, 19e)');
INSERT INTO zone (code, nom) VALUES ('PARIS_EST', 'Paris Est (11e, 12e, 20e)');
INSERT INTO zone (code, nom) VALUES ('PARIS_SUD', 'Paris Sud (13e, 14e, 15e)');
INSERT INTO zone (code, nom) VALUES ('PARIS_CENTRE', 'Paris Centre (1er au 10e)');
