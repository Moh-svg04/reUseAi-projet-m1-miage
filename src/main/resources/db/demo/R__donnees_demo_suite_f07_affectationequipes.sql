-- F07 : données de démonstration de l'affectation des collectes aux équipes.
-- Nommé « donnees_demo_suite_… » pour passer APRÈS R__donnees_demo.sql (équipes) et R__donnees_demo_f08_planification.sql
-- (collectes du 15/12) : Flyway joue les migrations répétables dans l'ordre alphabétique de leur description.
-- Idempotent : chaque ligne n'est insérée que si elle n'existe pas.

-- ---------- Compétences et capacités des 3 équipes ----------
-- EQ-01 Équipe Nord (3 pers., dépôt Nord) : meubles lourds + électroménager, 5 collectes/jour
-- EQ-02 Équipe Est  (2 pers., dépôt Nord) : électroménager + fragile,       4 collectes/jour
-- EQ-03 Équipe Sud  (3 pers., dépôt Sud)  : meubles lourds + fragile,       5 collectes/jour
INSERT INTO equipe_competence (equipe_id, competence_code)
SELECT e.id, 'PORTAGE_LOURD' FROM equipe e
WHERE e.reference = 'EQ-01' AND NOT EXISTS (SELECT 1 FROM equipe_competence x WHERE x.equipe_id = e.id AND x.competence_code = 'PORTAGE_LOURD');
INSERT INTO equipe_competence (equipe_id, competence_code)
SELECT e.id, 'ELECTROMENAGER' FROM equipe e
WHERE e.reference = 'EQ-01' AND NOT EXISTS (SELECT 1 FROM equipe_competence x WHERE x.equipe_id = e.id AND x.competence_code = 'ELECTROMENAGER');
INSERT INTO capacite_equipe (equipe_id, collectes_max_jour)
SELECT e.id, 5 FROM equipe e
WHERE e.reference = 'EQ-01' AND NOT EXISTS (SELECT 1 FROM capacite_equipe x WHERE x.equipe_id = e.id);
INSERT INTO equipe_competence (equipe_id, competence_code)
SELECT e.id, 'ELECTROMENAGER' FROM equipe e
WHERE e.reference = 'EQ-02' AND NOT EXISTS (SELECT 1 FROM equipe_competence x WHERE x.equipe_id = e.id AND x.competence_code = 'ELECTROMENAGER');
INSERT INTO equipe_competence (equipe_id, competence_code)
SELECT e.id, 'FRAGILE' FROM equipe e
WHERE e.reference = 'EQ-02' AND NOT EXISTS (SELECT 1 FROM equipe_competence x WHERE x.equipe_id = e.id AND x.competence_code = 'FRAGILE');
INSERT INTO capacite_equipe (equipe_id, collectes_max_jour)
SELECT e.id, 4 FROM equipe e
WHERE e.reference = 'EQ-02' AND NOT EXISTS (SELECT 1 FROM capacite_equipe x WHERE x.equipe_id = e.id);
INSERT INTO equipe_competence (equipe_id, competence_code)
SELECT e.id, 'PORTAGE_LOURD' FROM equipe e
WHERE e.reference = 'EQ-03' AND NOT EXISTS (SELECT 1 FROM equipe_competence x WHERE x.equipe_id = e.id AND x.competence_code = 'PORTAGE_LOURD');
INSERT INTO equipe_competence (equipe_id, competence_code)
SELECT e.id, 'FRAGILE' FROM equipe e
WHERE e.reference = 'EQ-03' AND NOT EXISTS (SELECT 1 FROM equipe_competence x WHERE x.equipe_id = e.id AND x.competence_code = 'FRAGILE');
INSERT INTO capacite_equipe (equipe_id, collectes_max_jour)
SELECT e.id, 5 FROM equipe e
WHERE e.reference = 'EQ-03' AND NOT EXISTS (SELECT 1 FROM capacite_equipe x WHERE x.equipe_id = e.id);

-- ---------- Compétences exigées par les collectes du 15/12 (journée de démonstration de F08) ----------
-- Les autres collectes n'exigent rien : n'importe quelle équipe convient.
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'PORTAGE_LOURD' FROM collecte c
WHERE c.reference = 'COL-F08-01' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'PORTAGE_LOURD');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'ELECTROMENAGER' FROM collecte c
WHERE c.reference = 'COL-F08-03' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'ELECTROMENAGER');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'PORTAGE_LOURD' FROM collecte c
WHERE c.reference = 'COL-F08-04' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'PORTAGE_LOURD');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'PORTAGE_LOURD' FROM collecte c
WHERE c.reference = 'COL-F08-05' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'PORTAGE_LOURD');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'ELECTROMENAGER' FROM collecte c
WHERE c.reference = 'COL-F08-05' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'ELECTROMENAGER');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'PORTAGE_LOURD' FROM collecte c
WHERE c.reference = 'COL-F08-07' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'PORTAGE_LOURD');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'FRAGILE' FROM collecte c
WHERE c.reference = 'COL-F08-08' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'FRAGILE');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'PORTAGE_LOURD' FROM collecte c
WHERE c.reference = 'COL-F08-09' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'PORTAGE_LOURD');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'PORTAGE_LOURD' FROM collecte c
WHERE c.reference = 'COL-F08-11' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'PORTAGE_LOURD');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'FRAGILE' FROM collecte c
WHERE c.reference = 'COL-F08-12' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'FRAGILE');
INSERT INTO collecte_competence (collecte_id, competence_code)
SELECT c.id, 'ELECTROMENAGER' FROM collecte c
WHERE c.reference = 'COL-F08-14' AND NOT EXISTS (SELECT 1 FROM collecte_competence x WHERE x.collecte_id = c.id AND x.competence_code = 'ELECTROMENAGER');
