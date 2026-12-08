-- =====================================================================
-- Données de démonstration de F08 — planification des collectes avec créneaux horaires
-- ---------------------------------------------------------------------
-- Nommé R__donnees_demo_f08_… pour passer APRÈS R__donnees_demo.sql (Flyway trie les fichiers R__ par nom) :
-- il utilise la campagne, les zones et les équipes du jeu de démonstration du socle.
-- Idempotent : chaque INSERT vérifie que la ligne n'existe pas encore.
--
-- * Horaires des trois équipes de la démo : Nord 8 h – 16 h, Est 9 h – 13 h (mi-temps), Sud 8 h – 17 h.
-- * Une journée chargée, le mardi 15 décembre 2026 : 14 collectes, dont
--     - des créneaux serrés le matin au nord-est (Crimée, Villette, Pyrénées…) qui se gênent entre eux ;
--     - une collecte au créneau trop court (Mouffetard : 30 min pour 45 min de service) ;
--     - une collecte hors des horaires de toutes les équipes (Vaugirard, 18 h – 19 h 30).
--   Résultat attendu (temps de trajet à vol d'oiseau, 20 km/h) :
--     méthode simple (glouton) : 10 collectes placées sur 14, 116 min de trajet ;
--     recherche                : 11 collectes placées sur 14,  58 min de trajet (arbre exploré en entier).
-- =====================================================================

-- ---------- Horaires des équipes ----------
INSERT INTO horaire_equipe (equipe_id, heure_debut, heure_fin)
SELECT e.id, TIME '08:00:00', TIME '16:00:00' FROM equipe e
WHERE e.reference = 'EQ-01' AND NOT EXISTS (SELECT 1 FROM horaire_equipe h WHERE h.equipe_id = e.id);
INSERT INTO horaire_equipe (equipe_id, heure_debut, heure_fin)
SELECT e.id, TIME '09:00:00', TIME '13:00:00' FROM equipe e
WHERE e.reference = 'EQ-02' AND NOT EXISTS (SELECT 1 FROM horaire_equipe h WHERE h.equipe_id = e.id);
INSERT INTO horaire_equipe (equipe_id, heure_debut, heure_fin)
SELECT e.id, TIME '08:00:00', TIME '17:00:00' FROM equipe e
WHERE e.reference = 'EQ-03' AND NOT EXISTS (SELECT 1 FROM horaire_equipe h WHERE h.equipe_id = e.id);

-- ---------- La journée du 15 décembre 2026 (toutes A_PLANIFIER) ----------
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-01', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '12 rue de Crimée', '75019', 'Paris', 48.888, 2.380, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-15', TIME '09:00:00', TIME '10:00:00', 50, 30, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-01');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-02', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '30 rue Riquet', '75019', 'Paris', 48.889, 2.369, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-15', TIME '09:00:00', TIME '12:00:00', 45, 29, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-02');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-03', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '80 bd de la Villette', '75019', 'Paris', 48.880, 2.371, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-15', TIME '09:30:00', TIME '10:30:00', 45, 29, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-03');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-04', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '60 rue de Belleville', '75020', 'Paris', 48.872, 2.384, (SELECT id FROM zone WHERE code = 'PARIS_EST'), DATE '2026-12-15', TIME '09:00:00', TIME '11:00:00', 40, 28, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-04');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-05', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '150 rue des Pyrénées', '75020', 'Paris', 48.867, 2.399, (SELECT id FROM zone WHERE code = 'PARIS_EST'), DATE '2026-12-15', TIME '10:00:00', TIME '11:00:00', 50, 30, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-05');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-06', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '190 av Jean Jaurès', '75019', 'Paris', 48.884, 2.378, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-15', TIME '10:30:00', TIME '12:00:00', 30, 26, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-06');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-07', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '40 rue Ordener', '75018', 'Paris', 48.892, 2.355, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-15', TIME '11:00:00', TIME '12:00:00', 45, 29, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-07');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-08', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '100 rue Marcadet', '75018', 'Paris', 48.891, 2.343, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-15', TIME '14:00:00', TIME '15:00:00', 50, 30, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-08');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-09', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '70 rue de Clignancourt', '75018', 'Paris', 48.890, 2.348, (SELECT id FROM zone WHERE code = 'PARIS_NORD'), DATE '2026-12-15', TIME '14:00:00', TIME '16:00:00', 40, 28, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-09');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-10', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), 'place d''Italie', '75013', 'Paris', 48.831, 2.356, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-15', TIME '09:00:00', TIME '10:00:00', 45, 29, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-10');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-11', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '90 rue de Tolbiac', '75013', 'Paris', 48.826, 2.360, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-15', TIME '09:00:00', TIME '11:00:00', 50, 30, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-11');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-12', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '20 av des Gobelins', '75013', 'Paris', 48.835, 2.352, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-15', TIME '09:30:00', TIME '10:30:00', 40, 28, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-12');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-13', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '50 rue Mouffetard', '75005', 'Paris', 48.842, 2.350, (SELECT id FROM zone WHERE code = 'PARIS_CENTRE'), DATE '2026-12-15', TIME '10:00:00', TIME '10:30:00', 45, 29, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-13');
INSERT INTO collecte (reference, campagne_id, rue, code_postal, ville, latitude, longitude, zone_id, date_collecte, creneau_debut, creneau_fin, duree_service_min, cout_estime_euros, statut)
SELECT 'COL-F08-14', (SELECT id FROM campagne WHERE reference = 'CAMP-2026-HIVER'), '200 rue de Vaugirard', '75015', 'Paris', 48.840, 2.300, (SELECT id FROM zone WHERE code = 'PARIS_SUD'), DATE '2026-12-15', TIME '18:00:00', TIME '19:30:00', 30, 26, 'A_PLANIFIER'
WHERE NOT EXISTS (SELECT 1 FROM collecte WHERE reference = 'COL-F08-14');
