-- Historique synthétique de demande pour F01 (prévision de la demande par zone).
-- GÉNÉRÉ par outils/generer_demo_f01.py (graine 2026) : ne pas modifier à la main, relancer le script.
-- 2043 besoins au statut SATISFAIT sur 105 semaines, du 2024-11-25 au 2026-11-23.
-- Statut SATISFAIT : ces besoins passés ne perturbent pas F02, F09 et F13, qui travaillent sur les besoins OUVERT.
-- Le nom du fichier le fait exécuter APRÈS R__donnees_demo.sql (Flyway trie les migrations répétables
-- par ordre alphabétique) : les associations de la démo du socle existent donc déjà.
-- Idempotent : chaque INSERT vérifie qu'aucun besoin n'existe déjà pour (association, catégorie, date).

INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2024-11-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2024-12-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2024-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2024-12-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2024-12-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-01-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-02-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-02-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-02-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-02-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2025-03-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-04-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-05-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-05-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-06-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-06-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-06-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-07-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-08-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-08-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-09-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-10-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-10-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-10-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-10-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-10-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-11-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-11-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-12-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-12-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2025-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-12-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-01-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-01-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-01-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-02-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-02-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-03-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-03-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-04-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-04-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-04-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-05-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-05-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-05-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-06-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-06-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-06-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-06-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-07-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-08-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-09-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-09-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-09-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-10-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-11-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2026-11-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-11-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2024-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2024-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2024-12-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2024-12-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2024-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-01-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-01-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-01-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-02-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-02-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-03-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-03-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-03-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-04-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-04-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-05-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-05-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-06-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-06-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-07-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-08-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-08-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-08-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-08-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-09-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-09-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-09-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-10-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-10-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-11-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-11-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-12-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-12-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-01-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-01-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-01-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-02-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-02-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-03-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-04-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-04-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-04-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-04-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-05-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-05-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-06-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-06-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-06-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-07-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-08-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-08-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-08-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-09-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-09-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-09-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-10-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-10-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-10-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-11-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-11-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2024-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2024-12-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2024-12-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2024-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2024-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-01-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-01-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-02-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-03-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-03-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-04-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-04-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-04-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-05-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-05-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-05-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-05-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-05-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-06-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-06-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-07-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-08-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-08-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-09-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-09-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-10-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-10-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-11-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-11-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-11-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-12-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-01-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-01-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-01-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-01-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-02-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-02-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-02-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-03-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-03-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-04-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-04-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-04-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-05-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-05-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-06-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-06-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-06-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-07-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-09-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-09-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-09-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-10-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-10-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-10-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2026-11-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-11-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2024-11-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2024-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2024-12-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2024-12-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 3, DATE '2024-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 2, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 3, DATE '2025-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 5, DATE '2025-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2025-01-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 1, DATE '2025-02-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 4, DATE '2025-02-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 5, DATE '2025-02-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2025-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2025-03-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2025-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-03-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-04-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2025-04-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-04-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-04-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-04-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-05-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-05-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-05-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-06-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-08-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-10-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 2, DATE '2025-11-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 4, DATE '2025-11-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2025-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 4, DATE '2025-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2025-12-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 2, DATE '2025-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2025-12-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 1, DATE '2026-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 1, DATE '2026-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2026-01-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2026-01-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 1, DATE '2026-01-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 1, DATE '2026-02-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2026-02-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 5, DATE '2026-02-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2026-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2026-03-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 5, DATE '2026-03-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 1, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 3, DATE '2026-03-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2026-03-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-04-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-04-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-05-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-05-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-05-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-05-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-06-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-06-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-07-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-07-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-07-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-08-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-08-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-08-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-10-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-10-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2026-10-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 4, DATE '2026-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2026-11-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2026-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-11-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2024-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2024-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2024-12-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-01-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-01-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-02-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-02-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-03-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-03-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-03-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-03-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-04-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-04-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-04-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-05-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-05-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-05-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-06-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-06-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-06-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-06-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-07-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-07-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-07-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-08-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-08-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-09-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-09-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-09-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-09-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-10-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-10-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-10-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-11-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-12-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-12-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-12-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-01-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-02-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-02-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-03-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-03-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-04-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-04-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-04-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-04-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-05-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-05-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-05-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-06-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-09-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-09-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-09-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-10-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-11-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-11-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-11-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-01' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2024-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2024-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2024-12-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2024-12-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2024-12-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2024-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-01-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-03-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-03-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-03-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-04-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-05-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-05-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-05-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-06-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-06-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-06-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-08-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-08-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-08-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-09-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-09-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-10-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-10-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-10-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-11-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-12-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-12-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-01-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-01-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-02-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-02-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-03-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-03-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-03-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-03-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-04-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-04-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-04-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-05-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-05-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-05-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-06-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-07-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-08-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-08-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-08-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-09-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-09-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-09-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-10-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-10-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-11-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-11-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-11-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2024-12-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2024-12-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2024-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2024-12-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-01-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-01-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-01-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-01-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-02-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-02-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-02-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-03-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-03-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-04-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-04-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-04-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-05-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-05-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-06-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-06-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-06-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-08-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-09-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-09-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-09-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-10-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-11-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-11-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-12-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-12-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-01-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-01-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-01-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-02-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-02-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-02-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-03-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-03-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-05-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-06-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-06-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-06-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-07-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-09-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-09-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-09-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-10-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-10-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-11-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2024-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2024-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2024-12-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2024-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-01-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-01-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-02-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-02-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-04-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-05-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-06-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-06-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-07-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-07-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-08-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-08-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-10-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-10-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-10-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-10-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-11-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-11-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-12-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-12-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-01-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-01-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-02-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-02-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-03-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-03-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-04-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-04-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-05-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-06-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-06-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-06-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-09-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-10-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-10-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-11-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-11-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-11-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'LINGE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2024-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2024-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2024-12-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2024-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-01-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-01-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-01-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-02-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-02-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-02-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-02-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-04-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-04-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-04-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-04-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-05-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-05-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-05-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-05-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-06-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-07-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-08-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-08-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-09-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-10-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-10-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-10-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-11-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-11-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-12-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-12-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-01-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-01-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-02-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-02-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-03-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-03-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-04-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-04-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-04-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-05-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-05-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-05-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-06-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-06-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-07-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-08-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-09-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-10-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-10-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-10-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-10-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-11-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-04' AND c.code = 'VAISSELLE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-01-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-01-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-02-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-02-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-02-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-03-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-04-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-04-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-04-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-04-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-05-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-05-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-05-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-05-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2025-06-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-06-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-06-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-08-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-09-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-09-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-09-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-09-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-01-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-01-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-01-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-02-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-02-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-03-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-04-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-04-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-04-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-05-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-05-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-06-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-06-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-06-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-06-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-06-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-07-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-07-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-08-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-08-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-09-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-09-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-10-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'MOBILITE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 5, DATE '2024-11-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2024-12-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 5, DATE '2024-12-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 3, DATE '2024-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 2, DATE '2024-12-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 3, DATE '2024-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 1, DATE '2025-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 4, DATE '2025-01-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 2, DATE '2025-01-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2025-01-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 5, DATE '2025-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 2, DATE '2025-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 1, DATE '2025-02-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 2, DATE '2025-02-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 2, DATE '2025-03-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 3, DATE '2025-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 4, DATE '2025-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 4, DATE '2025-03-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 4, DATE '2025-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 2, DATE '2025-04-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2025-04-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2025-04-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2025-05-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-05-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-05-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-05-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-05-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-06-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-06-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-08-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-08-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-09-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-09-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-09-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-10-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-10-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2025-10-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 4, DATE '2025-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 1, DATE '2025-11-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 4, DATE '2025-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 2, DATE '2025-11-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 4, DATE '2025-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 2, DATE '2025-12-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 3, DATE '2025-12-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2025-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 1, DATE '2025-12-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 3, DATE '2025-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 3, DATE '2026-01-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 4, DATE '2026-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 3, DATE '2026-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 1, DATE '2026-02-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2026-02-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 3, DATE '2026-02-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 3, DATE '2026-02-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 3, DATE '2026-03-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 1, DATE '2026-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 1, DATE '2026-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 1, DATE '2026-03-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2026-04-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2026-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-04-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2026-04-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2026-05-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-05-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-05-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-05-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-06-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-06-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-07-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-08-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-08-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-09-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2026-10-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-10-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2026-10-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 2, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 1, DATE '2026-11-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2026-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 1, DATE '2026-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2024-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2024-12-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2024-12-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2024-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2024-12-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2024-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-01-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-01-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-01-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-02-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-03-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-03-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-03-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-04-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-04-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-05-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-05-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-05-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-05-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-06-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-06-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-06-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-06-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-07-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-07-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-07-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-08-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-09-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-09-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-09-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-10-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-10-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-10-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-11-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-11-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-12-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-12-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-12-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-01-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-01-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-02-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-02-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-03-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-03-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-04-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-04-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-04-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-05-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-06-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-06-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-07-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-08-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-08-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-09-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-09-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-09-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-10-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-10-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-10-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-11-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-11-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'ELECTROMENAGER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2024-11-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2024-12-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2024-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-12-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2024-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-01-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-01-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-01-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-01-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-02-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-02-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-03-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-04-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-04-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-04-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-04-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-05-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-05-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-05-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-06-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-08-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-09-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-09-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-10-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-10-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-10-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-11-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-11-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-11-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-12-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-12-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-12-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-01-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-01-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-01-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-02-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-03-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-03-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-04-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-05-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-05-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-05-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-07-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-08-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-09-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-09-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-10-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-10-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2024-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2024-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2024-12-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2024-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2024-12-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-01-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-01-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-01-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-01-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-02-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-02-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-02-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-03-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-03-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-04-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-04-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-04-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-05-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-05-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-05-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-05-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-06-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-06-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-06-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-06-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-07-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-07-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-08-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-08-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-09-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-09-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-09-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-09-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-10-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-10-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-11-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-12-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-12-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-12-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-12-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-01-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-01-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-02-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-02-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-02-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-03-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-03-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-03-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-04-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-04-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-04-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-05-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-05-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-05-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-06-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-06-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-06-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-08-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-08-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-09-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-09-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-09-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-10-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-10-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-11-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-11-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-02' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-12-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-12-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2024-12-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2024-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-01-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-01-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-01-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-02-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-02-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-02-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-02-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-03-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-03-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-04-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-04-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-04-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-04-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-05-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-05-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-05-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-06-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-06-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-06-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-08-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-08-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-08-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-09-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-10-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-10-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-10-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-11-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-11-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-11-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-12-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-12-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-01-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-01-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-02-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-02-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-02-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-03-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-04-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-04-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-04-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-05-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-05-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-05-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-05-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-06-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-06-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-07-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-07-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-07-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-08-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-08-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-09-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-09-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-10-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-11-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-11-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-11-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'INFORMATIQUE'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2024-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2024-12-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2024-12-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2024-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2024-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2024-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-01-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-02-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-02-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-03-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-03-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-04-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-04-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-04-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-04-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-05-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-05-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-05-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-06-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-06-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-06-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-07-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2025-08-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2025-08-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-09-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-09-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2025-09-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-10-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2025-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-10-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-11-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-11-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2025-11-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-12-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-01-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-01-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-01-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-02-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-02-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-03-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-04-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-04-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-04-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-04-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-05-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-05-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-05-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-06-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-06-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-06-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-07-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-07-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-08-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-08-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-08-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-09-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-09-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2026-10-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-10-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2026-10-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-11-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-11-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2024-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2024-12-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2024-12-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2024-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2024-12-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-01-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-02-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-02-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-02-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-03-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-08-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-08-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-09-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-09-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-10-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-10-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-11-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-11-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-12-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-12-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-12-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-01-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-01-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-02-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-02-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-04-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-05-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-08-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-08-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-08-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-09-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-09-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-09-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-10-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-10-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-10-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-11-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-11-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-05' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2024-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 4, DATE '2024-12-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2024-12-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 5, DATE '2024-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 5, DATE '2025-01-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-01-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-01-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2025-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2025-01-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2025-02-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-02-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-02-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-03-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-03-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-03-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-03-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-03-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-04-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-04-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2025-04-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2025-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2025-07-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2025-08-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-08-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-09-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-09-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-09-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-10-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2025-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2025-11-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-11-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2025-11-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2025-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 1, DATE '2025-12-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2025-12-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2025-12-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2025-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-01-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-01-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2026-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-01-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-02-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2026-02-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-03-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-03-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-04-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-04-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-04-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-04-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-05-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2026-07-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-08-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-08-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-08-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-09-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-09-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-09-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-09-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-09-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-10-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-10-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2026-10-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 3, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-11-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2026-11-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2026-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 5, DATE '2026-11-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'JOUETS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 3, DATE '2024-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2024-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 4, DATE '2024-12-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 4, DATE '2024-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 4, DATE '2024-12-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 5, DATE '2024-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 1, DATE '2025-01-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 3, DATE '2025-01-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 1, DATE '2025-01-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 1, DATE '2025-01-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 5, DATE '2025-02-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 3, DATE '2025-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 3, DATE '2025-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 4, DATE '2025-02-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 4, DATE '2025-03-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 5, DATE '2025-03-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 3, DATE '2025-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2025-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2025-03-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2025-04-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2025-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 1, DATE '2025-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2025-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2025-05-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-05-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-05-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-06-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2025-06-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-06-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-06-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-08-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-09-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2025-09-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 2, DATE '2025-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2025-10-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2025-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 5, DATE '2025-10-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 5, DATE '2025-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 2, DATE '2025-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 4, DATE '2025-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 1, DATE '2025-11-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 5, DATE '2025-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 4, DATE '2025-12-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 5, DATE '2025-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 3, DATE '2025-12-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 5, DATE '2025-12-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 3, DATE '2025-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 12, 1, DATE '2026-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 3, DATE '2026-01-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 3, DATE '2026-01-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 10, 4, DATE '2026-01-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 2, DATE '2026-02-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2026-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 5, DATE '2026-02-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 3, DATE '2026-02-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 11, 2, DATE '2026-03-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 1, DATE '2026-03-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 5, DATE '2026-03-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 4, DATE '2026-03-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 4, DATE '2026-03-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 8, 3, DATE '2026-04-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 3, DATE '2026-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 4, DATE '2026-04-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 4, DATE '2026-04-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 4, DATE '2026-05-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-05-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 5, DATE '2026-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 1, DATE '2026-06-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-06-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-06-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-07-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-07-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-08-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-08-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-08-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 3, DATE '2026-09-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 2, DATE '2026-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 4, 4, DATE '2026-09-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 5, 1, DATE '2026-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2026-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2026-10-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 1, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2026-11-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 6, 3, DATE '2026-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 9, 1, DATE '2026-11-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 7, 1, DATE '2026-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'VETEMENTS'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2024-11-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 1, DATE '2024-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2024-12-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-12-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2024-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-01-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-01-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-01-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-02-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-02-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-02-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-03-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-03-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-03-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-03-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-04-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-04-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-04-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-05-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-05-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-05-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-05-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-05-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-06-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2025-07-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-08-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-09-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-09-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-10-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-10-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-10-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-10-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-11-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-11-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-11-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2025-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-12-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-12-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-12-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2025-12-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-12-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-01-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-01-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-01-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-01-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-02-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-02-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-02-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-03-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-03-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-04-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-04-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-04-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-05-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-05-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-06-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-06-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-06-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-06-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-07-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-07-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-07-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-08-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-08-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-09-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-09-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 3, DATE '2026-10-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2026-10-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-10-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-10-21', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-21');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-10-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-11-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-11-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-11-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'MOBILIER'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2024-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2024-12-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2024-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2024-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2024-12-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2024-12-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-01-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-01-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-01-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-01-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-02-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-02-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-02-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-02-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-03-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-03-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-03-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-03-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-03-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-04-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-04-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-04-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-04-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-04-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-05-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-05-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-05-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-05-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-06-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-06-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-06-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-07-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-07-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-07-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-07-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-07-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-08-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-08-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2025-08-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-08-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-08-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-09-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-09-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-09-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-09-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-09-24');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-10-03', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-03');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-10-08', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-08');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-10-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2025-10-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2025-10-27', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-10-27');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-11-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2025-11-18', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-18');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-12-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2025-12-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2025-12-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2025-12-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 5, DATE '2025-12-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2025-12-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-01-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-01-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-01-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-01-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-01-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-02-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-02-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-02-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-02-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-02-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-03-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-03-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-03-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-03-23', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-23');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-03-31', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-03-31');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-04-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-04-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-04-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-04-29', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-04-29');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-05-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 4, DATE '2026-05-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-05-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-05-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-05-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-06-05', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-05');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-06-11', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-11');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-06-16', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-16');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-06-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-06-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-07-02', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-02');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-07-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-07-22', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-22');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 1, DATE '2026-07-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-07-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-08-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-08-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 2, 2, DATE '2026-08-17', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-17');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-08-26', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-08-26');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-09-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 1, DATE '2026-09-09', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-09');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-09-14', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-14');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 4, DATE '2026-09-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-09-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-10-01', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-01');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-10-07', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-07');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-10-15', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-15');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-10-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-10-28', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-28');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 2, DATE '2026-11-04', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-04');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 5, DATE '2026-11-10', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-10');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-11-20', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-20');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 3, 3, DATE '2026-11-25', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'LIVRES'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-25');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-10-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-10-12', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-12');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 5, DATE '2026-10-19', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-19');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-10-30', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-10-30');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 4, DATE '2026-11-06', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-06');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 3, DATE '2026-11-13', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-13');
INSERT INTO besoin (association_id, categorie_id, quantite, priorite, date_besoin, date_limite, statut)
SELECT a.id, c.id, 1, 2, DATE '2026-11-24', NULL, 'SATISFAIT'
FROM association a, categorie_objet c
WHERE a.reference = 'ASSO-03' AND c.code = 'SPORT'
  AND NOT EXISTS (SELECT 1 FROM besoin b WHERE b.association_id = a.id AND b.categorie_id = c.id
                  AND b.date_besoin = DATE '2026-11-24');
