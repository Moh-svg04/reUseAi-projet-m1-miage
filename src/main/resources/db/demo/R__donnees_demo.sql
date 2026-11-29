-- Jeu de démonstration du socle commun, chargé uniquement avec le profil « demo »
-- (voir application-demo.properties) : ./gradlew bootRun --args='--spring.profiles.active=h2,demo'
-- Migration « répétable » (R__) et idempotente : chaque INSERT vérifie que la ligne n'existe pas.
-- Catégories et zones viennent de la migration V3 (référentiel).
-- Les clés étrangères sont retrouvées par « reference » ou « code », jamais par id en dur.
-- Données fictives (adresses parisiennes réalistes, personnes et associations inventées).
-- Chaque feature peut ajouter SES données de démo dans un fichier R__demo_fNN_<nom>.sql.


-- ---------- Dépôts ----------
INSERT INTO depot (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id)
SELECT 'DEP-NORD', 'Dépôt Revive Nord', '45 rue de l''Ourcq', '75019', 'Paris', 48.889, 2.377, (SELECT id FROM zone WHERE code = 'PARIS_NORD')
WHERE NOT EXISTS (SELECT 1 FROM depot WHERE reference = 'DEP-NORD');
INSERT INTO depot (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id)
SELECT 'DEP-SUD', 'Dépôt Revive Sud', '120 rue de Tolbiac', '75013', 'Paris', 48.8265, 2.356, (SELECT id FROM zone WHERE code = 'PARIS_SUD')
WHERE NOT EXISTS (SELECT 1 FROM depot WHERE reference = 'DEP-SUD');

-- ---------- Campagnes ----------
INSERT INTO campagne (reference, nom, date_debut, date_fin, statut)
SELECT 'CAMP-2026-HIVER', 'Collecte d''hiver 2026', DATE '2026-12-01', DATE '2027-01-31', 'EN_COURS'
WHERE NOT EXISTS (SELECT 1 FROM campagne WHERE reference = 'CAMP-2026-HIVER');
INSERT INTO campagne (reference, nom, date_debut, date_fin, statut)
SELECT 'CAMP-2027-PRINTEMPS', 'Grand ménage de printemps 2027', DATE '2027-03-15', DATE '2027-05-15', 'PREPAREE'
WHERE NOT EXISTS (SELECT 1 FROM campagne WHERE reference = 'CAMP-2027-PRINTEMPS');

-- ---------- Collectes (points de collecte) ----------
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-001', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '12 rue Ordener', '75018', 'Paris', 48.8925, 2.349, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-08', TIME '09:00:00', TIME '11:00:00', 20, 25, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-001');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-002', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '8 rue Caulaincourt', '75018', 'Paris', 48.887, 2.333, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-08', TIME '09:30:00', TIME '12:00:00', 15, 20, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-002');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-003', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '31 avenue de Flandre', '75019', 'Paris', 48.889, 2.374, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-08', TIME '10:00:00', TIME '12:00:00', 25, 30, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-003');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-004', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '5 rue Legendre', '75017', 'Paris', 48.885, 2.317, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-08', TIME '14:00:00', TIME '16:00:00', 15, 20, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-004');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-005', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '77 rue de Belleville', '75019', 'Paris', 48.873, 2.385, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-09', TIME '09:00:00', TIME '10:30:00', 30, 35, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-005');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-006', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '18 rue Oberkampf', '75011', 'Paris', 48.865, 2.372, (SELECT id FROM zone WHERE code = 'PARIS_EST'), DATE '2026-12-09', TIME '09:00:00', TIME '11:00:00', 20, 25, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-006');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-007', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '140 boulevard Voltaire', '75011', 'Paris', 48.857, 2.382, (SELECT id FROM zone WHERE code = 'PARIS_EST'), DATE '2026-12-09', TIME '11:00:00', TIME '13:00:00', 15, 20, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-007');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-008', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '22 rue des Pyrénées', '75020', 'Paris', 48.856, 2.404, (SELECT id FROM zone WHERE code = 'PARIS_EST'), DATE '2026-12-09', TIME '14:00:00', TIME '17:00:00', 25, 30, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-008');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-009', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '9 avenue Daumesnil', '75012', 'Paris', 48.846, 2.376, (SELECT id FROM zone WHERE code = 'PARIS_EST'), DATE '2026-12-10', TIME '09:00:00', TIME '12:00:00', 20, 25, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-009');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-010', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '64 rue de Charenton', '75012', 'Paris', 48.847, 2.38, (SELECT id FROM zone WHERE code = 'PARIS_EST'), DATE '2026-12-10', TIME '10:00:00', TIME '12:00:00', 15, 20, 'PLANIFIEE'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-010');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-011', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '3 place d''Italie', '75013', 'Paris', 48.831, 2.356, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-10', TIME '09:00:00', TIME '11:00:00', 20, 15, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-011');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-012', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '48 rue de la Glacière', '75013', 'Paris', 48.83, 2.343, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-10', TIME '13:00:00', TIME '15:00:00', 15, 20, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-012');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-013', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '101 avenue du Maine', '75014', 'Paris', 48.836, 2.324, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-11', TIME '09:00:00', TIME '10:00:00', 25, 25, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-013');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-014', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '15 rue de la Convention', '75015', 'Paris', 48.839, 2.285, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-11', TIME '10:30:00', TIME '12:30:00', 20, 30, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-014');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-015', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '27 rue du Commerce', '75015', 'Paris', 48.846, 2.295, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-11', TIME '14:00:00', TIME '16:00:00', 15, 20, 'EFFECTUEE'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-015');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-016', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '10 rue de Rivoli', '75004', 'Paris', 48.8555, 2.36, (SELECT id FROM zone WHERE code = 'PARIS_CENTRE'), DATE '2026-12-12', TIME '09:00:00', TIME '11:00:00', 20, 40, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-016');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-017', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '2 rue du Faubourg Saint-Denis', '75010', 'Paris', 48.87, 2.354, (SELECT id FROM zone WHERE code = 'PARIS_CENTRE'), DATE '2026-12-12', TIME '11:00:00', TIME '13:00:00', 15, 25, 'ANNULEE'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-017');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-018', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '56 rue Monge', '75005', 'Paris', 48.844, 2.352, (SELECT id FROM zone WHERE code = 'PARIS_CENTRE'), DATE '2026-12-12', TIME '14:00:00', TIME '15:30:00', 20, 20, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-018');

-- ---------- Lots d'objets (entité pivot) ----------
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-001', (SELECT id FROM collecte WHERE reference = 'COL-001'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 'Canapé 3 places gris', 'Canapé en tissu gris, trois places, quelques traces d''usure.', 'BON', 1, 45.0, 1.9, 80, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-001');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-002', (SELECT id FROM collecte WHERE reference = 'COL-001'), (SELECT id FROM categorie_objet WHERE code = 'VAISSELLE'), 'Service de table 24 pièces', 'Assiettes et bols en faïence blanche.', 'BON', 24, 9.0, 0.06, 25, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-002');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-003', (SELECT id FROM collecte WHERE reference = 'COL-002'), (SELECT id FROM categorie_objet WHERE code = 'LIVRES'), 'Romans de poche', 'Une quarantaine de romans de poche en français.', 'BON', 40, 12.0, 0.05, 20, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-003');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-004', (SELECT id FROM collecte WHERE reference = 'COL-002'), (SELECT id FROM categorie_objet WHERE code = 'JOUETS'), 'Jeux de société complets', 'Jeux de société vérifiés, toutes les pièces sont présentes.', 'BON', 6, 7.5, 0.08, 30, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-004');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-005', (SELECT id FROM collecte WHERE reference = 'COL-003'), (SELECT id FROM categorie_objet WHERE code = 'ELECTROMENAGER'), 'Lave-linge 7 kg', 'Lave-linge frontal, fonctionne mais fuit légèrement.', 'A_REPARER', 1, 65.0, 0.36, 60, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-005');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-006', (SELECT id FROM collecte WHERE reference = 'COL-003'), (SELECT id FROM categorie_objet WHERE code = 'LINGE'), 'Draps et housses de couette', 'Linge de lit lavé, tailles variées.', 'BON', 15, 8.0, 0.05, 15, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-006');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-007', (SELECT id FROM collecte WHERE reference = 'COL-004'), (SELECT id FROM categorie_objet WHERE code = 'INFORMATIQUE'), 'Ordinateurs portables', 'Portables de 2019, batteries à remplacer.', 'A_REPARER', 3, 6.6, 0.03, 150, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-007');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-008', (SELECT id FROM collecte WHERE reference = 'COL-004'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 'Chaises en bois', 'Chaises de cuisine en hêtre.', 'BON', 4, 16.0, 0.6, 40, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-008');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-009', (SELECT id FROM collecte WHERE reference = 'COL-005'), (SELECT id FROM categorie_objet WHERE code = 'MOBILITE'), 'Vélo adulte', 'Vélo de ville, chaîne et freins à revoir.', 'A_REPARER', 1, 15.0, 0.5, 50, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-009');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-010', (SELECT id FROM collecte WHERE reference = 'COL-005'), (SELECT id FROM categorie_objet WHERE code = 'VETEMENTS'), 'Manteaux d''hiver adulte', 'Manteaux propres, tailles M à XL.', 'BON', 10, 12.0, 0.15, 50, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-010');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-011', (SELECT id FROM collecte WHERE reference = 'COL-006'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 'Canapé gris trois places', 'Canapé tissu gris 3 places, assise un peu affaissée.', 'BON', 1, 44.0, 1.85, 70, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-011');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-012', (SELECT id FROM collecte WHERE reference = 'COL-006'), (SELECT id FROM categorie_objet WHERE code = 'ELECTROMENAGER'), 'Micro-ondes', 'Micro-ondes 20 L en état de marche.', 'BON', 1, 11.0, 0.05, 25, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-012');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-013', (SELECT id FROM collecte WHERE reference = 'COL-007'), (SELECT id FROM categorie_objet WHERE code = 'INFORMATIQUE'), 'Écrans 24 pouces', 'Écrans LCD 24 pouces avec câbles HDMI.', 'BON', 2, 7.0, 0.08, 60, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-013');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-014', (SELECT id FROM collecte WHERE reference = 'COL-007'), (SELECT id FROM categorie_objet WHERE code = 'VETEMENTS'), 'Vêtements enfants 2-6 ans', 'Vêtements d''enfant triés par taille.', 'BON', 30, 9.0, 0.1, 30, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-014');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-015', (SELECT id FROM collecte WHERE reference = 'COL-008'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 'Armoire deux portes', 'Armoire en pin démontée.', 'BON', 1, 60.0, 1.2, 60, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-015');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-016', (SELECT id FROM collecte WHERE reference = 'COL-008'), (SELECT id FROM categorie_objet WHERE code = 'JOUETS'), 'Poussette', 'Poussette pliable, une roue grince.', 'A_REPARER', 1, 8.0, 0.25, 35, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-016');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-017', (SELECT id FROM collecte WHERE reference = 'COL-009'), (SELECT id FROM categorie_objet WHERE code = 'SPORT'), 'Raquettes de tennis', 'Raquettes adultes avec housses.', 'BON', 4, 1.2, 0.04, 20, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-017');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-018', (SELECT id FROM collecte WHERE reference = 'COL-009'), (SELECT id FROM categorie_objet WHERE code = 'VAISSELLE'), 'Casseroles et poêles', 'Batterie de cuisine inox.', 'BON', 8, 6.0, 0.07, 25, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-018');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-019', (SELECT id FROM collecte WHERE reference = 'COL-010'), (SELECT id FROM categorie_objet WHERE code = 'ELECTROMENAGER'), 'Réfrigérateur table top', 'Petit réfrigérateur, ne refroidit plus assez.', 'A_REPARER', 1, 25.0, 0.15, 30, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-019');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-020', (SELECT id FROM collecte WHERE reference = 'COL-010'), (SELECT id FROM categorie_objet WHERE code = 'LIVRES'), 'Bandes dessinées', 'Albums de bandes dessinées jeunesse.', 'BON', 25, 10.0, 0.04, 40, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-020');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-021', (SELECT id FROM collecte WHERE reference = 'COL-011'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 'Bureau d''étudiant', 'Bureau avec tiroir, plateau rayé.', 'BON', 1, 22.0, 0.4, 30, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-021');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-022', (SELECT id FROM collecte WHERE reference = 'COL-011'), (SELECT id FROM categorie_objet WHERE code = 'INFORMATIQUE'), 'Imprimante laser', 'Imprimante laser noir et blanc, toner presque vide.', 'BON', 1, 8.0, 0.06, 25, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-022');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-023', (SELECT id FROM collecte WHERE reference = 'COL-012'), (SELECT id FROM categorie_objet WHERE code = 'VETEMENTS'), 'Chaussures adulte', 'Chaussures en bon état, pointures 38 à 44.', 'BON', 12, 9.6, 0.12, 36, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-023');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-024', (SELECT id FROM collecte WHERE reference = 'COL-012'), (SELECT id FROM categorie_objet WHERE code = 'LINGE'), 'Serviettes de bain', 'Serviettes éponge lavées.', 'BON', 20, 6.0, 0.04, 15, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-024');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-025', (SELECT id FROM collecte WHERE reference = 'COL-013'), (SELECT id FROM categorie_objet WHERE code = 'MOBILITE'), 'Trottinette enfant', 'Trottinette trois roues.', 'BON', 2, 4.0, 0.1, 20, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-025');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-026', (SELECT id FROM collecte WHERE reference = 'COL-013'), (SELECT id FROM categorie_objet WHERE code = 'ELECTROMENAGER'), 'Aspirateur', 'Aspirateur sans sac, moteur bruyant.', 'A_REPARER', 1, 5.5, 0.06, 20, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-026');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-027', (SELECT id FROM collecte WHERE reference = 'COL-014'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 'Lit enfant 70x140', 'Lit à barreaux démonté avec matelas.', 'BON', 1, 25.0, 0.5, 60, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-027');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-028', (SELECT id FROM collecte WHERE reference = 'COL-014'), (SELECT id FROM categorie_objet WHERE code = 'JOUETS'), 'Peluches', 'Peluches lavées.', 'BON', 15, 3.0, 0.1, 10, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-028');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-029', (SELECT id FROM collecte WHERE reference = 'COL-015'), (SELECT id FROM categorie_objet WHERE code = 'INFORMATIQUE'), 'Tablettes tactiles', 'Tablettes 10 pouces réinitialisées.', 'BON', 2, 1.0, 0.01, 80, 'EN_STOCK'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-029');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-030', (SELECT id FROM collecte WHERE reference = 'COL-015'), (SELECT id FROM categorie_objet WHERE code = 'VETEMENTS'), 'Pulls en laine', 'Pulls adulte, tailles variées.', 'BON', 14, 7.0, 0.08, 28, 'EN_STOCK'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-030');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-031', (SELECT id FROM collecte WHERE reference = 'COL-015'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 'Table basse', 'Table basse en chêne.', 'BON', 1, 12.0, 0.25, 35, 'EN_STOCK'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-031');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-032', (SELECT id FROM collecte WHERE reference = 'COL-015'), (SELECT id FROM categorie_objet WHERE code = 'VAISSELLE'), 'Verres à eau', 'Verres dépareillés.', 'BON', 18, 4.5, 0.03, 9, 'EN_STOCK'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-032');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-033', (SELECT id FROM collecte WHERE reference = 'COL-016'), (SELECT id FROM categorie_objet WHERE code = 'ELECTROMENAGER'), 'Four électrique', 'Mini-four 25 L.', 'BON', 1, 9.0, 0.07, 30, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-033');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-034', (SELECT id FROM collecte WHERE reference = 'COL-016'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 'Étagère métallique', 'Étagère 5 niveaux.', 'BON', 2, 18.0, 0.3, 30, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-034');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-035', (SELECT id FROM collecte WHERE reference = 'COL-017'), (SELECT id FROM categorie_objet WHERE code = 'LIVRES'), 'Manuels scolaires', 'Manuels de collège, programmes récents.', 'BON', 20, 16.0, 0.05, 30, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-035');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-036', (SELECT id FROM collecte WHERE reference = 'COL-018'), (SELECT id FROM categorie_objet WHERE code = 'MOBILITE'), 'Vélo enfant 16 pouces', 'Vélo enfant avec petites roues.', 'BON', 1, 8.0, 0.2, 30, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-036');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-037', (SELECT id FROM collecte WHERE reference = 'COL-018'), (SELECT id FROM categorie_objet WHERE code = 'VETEMENTS'), 'Manteaux hiver adultes', 'Manteaux propres pour adultes, M à XL.', 'BON', 8, 10.0, 0.12, 40, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-037');
INSERT INTO lot_objet (reference, collecte_id, categorie_id, titre, description, etat, quantite, poids_kg, volume_m3, valeur_estimee_euros, statut)
SELECT 'LOT-038', (SELECT id FROM collecte WHERE reference = 'COL-018'), (SELECT id FROM categorie_objet WHERE code = 'INFORMATIQUE'), 'Clavier et souris', 'Lot de claviers et souris USB.', 'HORS_USAGE', 6, 3.0, 0.03, 0, 'A_COLLECTER'
WHERE NOT EXISTS (SELECT 1 FROM lot_objet WHERE reference = 'LOT-038');

-- ---------- Associations et besoins ----------
INSERT INTO association (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id)
SELECT 'ASSO-01', 'La Maison Solidaire', '14 rue de Tanger', '75019', 'Paris', 48.884, 2.372, (SELECT id FROM zone WHERE code = 'PARIS_NORD')
WHERE NOT EXISTS (SELECT 1 FROM association WHERE reference = 'ASSO-01');
INSERT INTO association (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id)
SELECT 'ASSO-02', 'Seconde Chance', '30 rue de Lagny', '75020', 'Paris', 48.848, 2.405, (SELECT id FROM zone WHERE code = 'PARIS_EST')
WHERE NOT EXISTS (SELECT 1 FROM association WHERE reference = 'ASSO-02');
INSERT INTO association (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id)
SELECT 'ASSO-03', 'Les Petits Pas', '7 rue Bobillot', '75013', 'Paris', 48.827, 2.352, (SELECT id FROM zone WHERE code = 'PARIS_SUD')
WHERE NOT EXISTS (SELECT 1 FROM association WHERE reference = 'ASSO-03');
INSERT INTO association (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id)
SELECT 'ASSO-04', 'Toit Partagé', '52 rue Cardinet', '75017', 'Paris', 48.886, 2.306, (SELECT id FROM zone WHERE code = 'PARIS_NORD')
WHERE NOT EXISTS (SELECT 1 FROM association WHERE reference = 'ASSO-04');
INSERT INTO association (reference, nom, rue, code_postal, ville, latitude, longitude, zone_id)
SELECT 'ASSO-05', 'Connexions Pour Tous', '19 rue Saint-Maur', '75011', 'Paris', 48.862, 2.38, (SELECT id FROM zone WHERE code = 'PARIS_EST')
WHERE NOT EXISTS (SELECT 1 FROM association WHERE reference = 'ASSO-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-01'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 5, 1, DATE '2026-12-01', DATE '2026-12-31', 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER' AND b.date_besoin = DATE '2026-12-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-01'), (SELECT id FROM categorie_objet WHERE code = 'VAISSELLE'), 30, 3, DATE '2026-12-01', NULL, 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE' AND b.date_besoin = DATE '2026-12-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-01'), (SELECT id FROM categorie_objet WHERE code = 'LINGE'), 20, 2, DATE '2026-12-01', DATE '2027-01-15', 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE' AND b.date_besoin = DATE '2026-12-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-02'), (SELECT id FROM categorie_objet WHERE code = 'MOBILITE'), 3, 2, DATE '2026-12-02', NULL, 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE' AND b.date_besoin = DATE '2026-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-02'), (SELECT id FROM categorie_objet WHERE code = 'ELECTROMENAGER'), 2, 1, DATE '2026-12-02', DATE '2026-12-20', 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER' AND b.date_besoin = DATE '2026-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-02'), (SELECT id FROM categorie_objet WHERE code = 'VETEMENTS'), 25, 2, DATE '2026-12-02', NULL, 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS' AND b.date_besoin = DATE '2026-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-03'), (SELECT id FROM categorie_objet WHERE code = 'JOUETS'), 15, 3, DATE '2026-12-03', DATE '2026-12-22', 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS' AND b.date_besoin = DATE '2026-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-03'), (SELECT id FROM categorie_objet WHERE code = 'VETEMENTS'), 40, 1, DATE '2026-12-03', DATE '2026-12-15', 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS' AND b.date_besoin = DATE '2026-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-03'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 2, 2, DATE '2026-12-03', NULL, 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER' AND b.date_besoin = DATE '2026-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-04'), (SELECT id FROM categorie_objet WHERE code = 'MOBILIER'), 4, 1, DATE '2026-12-04', DATE '2027-01-10', 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER' AND b.date_besoin = DATE '2026-12-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-04'), (SELECT id FROM categorie_objet WHERE code = 'ELECTROMENAGER'), 3, 2, DATE '2026-12-04', NULL, 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER' AND b.date_besoin = DATE '2026-12-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-05'), (SELECT id FROM categorie_objet WHERE code = 'INFORMATIQUE'), 6, 1, DATE '2026-12-05', DATE '2027-01-31', 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE' AND b.date_besoin = DATE '2026-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-05'), (SELECT id FROM categorie_objet WHERE code = 'LIVRES'), 30, 4, DATE '2026-12-05', NULL, 'OUVERT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES' AND b.date_besoin = DATE '2026-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT (SELECT id FROM association WHERE reference = 'ASSO-02'), (SELECT id FROM categorie_objet WHERE code = 'LIVRES'), 10, 5, DATE '2026-11-15', NULL, 'SATISFAIT'
WHERE NOT EXISTS (SELECT 1 FROM besoin b JOIN association a ON a.id = b.association_id JOIN categorie_objet c ON c.id = b.categorie_id
                  WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES' AND b.date_besoin = DATE '2026-11-15');

-- ---------- Véhicules et équipes ----------
INSERT INTO vehicule (reference, nom, immatriculation, capacite_poids_kg, capacite_volume_m3, emission_co2_g_km, disponible, depot_id)
SELECT 'VEH-01', 'Camionnette électrique 1', 'GA-101-RV', 700.0, 8.0, 0, TRUE, (SELECT id FROM depot WHERE reference = 'DEP-NORD')
WHERE NOT EXISTS (SELECT 1 FROM vehicule WHERE reference = 'VEH-01');
INSERT INTO vehicule (reference, nom, immatriculation, capacite_poids_kg, capacite_volume_m3, emission_co2_g_km, disponible, depot_id)
SELECT 'VEH-02', 'Fourgon 12 m3', 'GB-202-RV', 1200.0, 12.0, 210, TRUE, (SELECT id FROM depot WHERE reference = 'DEP-NORD')
WHERE NOT EXISTS (SELECT 1 FROM vehicule WHERE reference = 'VEH-02');
INSERT INTO vehicule (reference, nom, immatriculation, capacite_poids_kg, capacite_volume_m3, emission_co2_g_km, disponible, depot_id)
SELECT 'VEH-03', 'Utilitaire 6 m3', 'GC-303-RV', 500.0, 6.0, 160, TRUE, (SELECT id FROM depot WHERE reference = 'DEP-SUD')
WHERE NOT EXISTS (SELECT 1 FROM vehicule WHERE reference = 'VEH-03');
INSERT INTO vehicule (reference, nom, immatriculation, capacite_poids_kg, capacite_volume_m3, emission_co2_g_km, disponible, depot_id)
SELECT 'VEH-04', 'Vélo cargo', 'GD-404-RV', 120.0, 0.8, 0, FALSE, (SELECT id FROM depot WHERE reference = 'DEP-SUD')
WHERE NOT EXISTS (SELECT 1 FROM vehicule WHERE reference = 'VEH-04');
INSERT INTO equipe (reference, nom, effectif, disponible, depot_id)
SELECT 'EQ-01', 'Équipe Nord', 3, TRUE, (SELECT id FROM depot WHERE reference = 'DEP-NORD')
WHERE NOT EXISTS (SELECT 1 FROM equipe WHERE reference = 'EQ-01');
INSERT INTO equipe (reference, nom, effectif, disponible, depot_id)
SELECT 'EQ-02', 'Équipe Est', 2, TRUE, (SELECT id FROM depot WHERE reference = 'DEP-NORD')
WHERE NOT EXISTS (SELECT 1 FROM equipe WHERE reference = 'EQ-02');
INSERT INTO equipe (reference, nom, effectif, disponible, depot_id)
SELECT 'EQ-03', 'Équipe Sud', 3, TRUE, (SELECT id FROM depot WHERE reference = 'DEP-SUD')
WHERE NOT EXISTS (SELECT 1 FROM equipe WHERE reference = 'EQ-03');

-- ---------- Une tournée saisie à la main (exemple de la structure) ----------
INSERT INTO tournee (reference, date_tournee, depot_id, vehicule_id, equipe_id, statut, origine)
SELECT 'TOUR-0001', DATE '2026-12-10', (SELECT id FROM depot WHERE reference = 'DEP-NORD'), (SELECT id FROM vehicule WHERE reference = 'VEH-02'), (SELECT id FROM equipe WHERE reference = 'EQ-02'), 'BROUILLON', 'MANUELLE'
WHERE NOT EXISTS (SELECT 1 FROM tournee WHERE reference = 'TOUR-0001');
INSERT INTO etape_tournee (tournee_id, ordre, collecte_id)
SELECT (SELECT id FROM tournee WHERE reference = 'TOUR-0001'), 1, (SELECT id FROM collecte WHERE reference = 'COL-009')
WHERE NOT EXISTS (SELECT 1 FROM etape_tournee e JOIN tournee t ON t.id = e.tournee_id WHERE t.reference = 'TOUR-0001' AND e.ordre = 1);
INSERT INTO etape_tournee (tournee_id, ordre, collecte_id)
SELECT (SELECT id FROM tournee WHERE reference = 'TOUR-0001'), 2, (SELECT id FROM collecte WHERE reference = 'COL-010')
WHERE NOT EXISTS (SELECT 1 FROM etape_tournee e JOIN tournee t ON t.id = e.tournee_id WHERE t.reference = 'TOUR-0001' AND e.ordre = 2);
