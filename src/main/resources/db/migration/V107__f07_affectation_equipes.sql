-- =====================================================================
-- V107 : F07 — affectation des collectes aux équipes (flot de coût minimum)
-- ---------------------------------------------------------------------
-- competence          : savoir-faire nécessaire à certaines collectes (meubles lourds, électroménager, fragile).
-- equipe_competence   : compétences de chaque équipe.
-- collecte_competence : compétences EXIGÉES par une collecte (aucune ligne = n'importe quelle équipe convient).
-- capacite_equipe     : nombre maximal de collectes par jour pour une équipe (sans ligne : 5, valeur du service).
-- Cette migration ne crée que les tables de F07 ; elle référence le socle sans le modifier.
-- Ne jamais modifier ce fichier une fois poussé : ajouter V107_1__…, V107_2__…
-- =====================================================================

CREATE TABLE competence (
    code    VARCHAR(30)  PRIMARY KEY,
    libelle VARCHAR(100) NOT NULL
);

CREATE TABLE equipe_competence (
    equipe_id       BIGINT      NOT NULL,
    competence_code VARCHAR(30) NOT NULL,
    CONSTRAINT pk_equipe_competence            PRIMARY KEY (equipe_id, competence_code),
    CONSTRAINT fk_equipe_competence_equipe     FOREIGN KEY (equipe_id)       REFERENCES equipe (id),
    CONSTRAINT fk_equipe_competence_competence FOREIGN KEY (competence_code) REFERENCES competence (code)
);

CREATE TABLE collecte_competence (
    collecte_id     BIGINT      NOT NULL,
    competence_code VARCHAR(30) NOT NULL,
    CONSTRAINT pk_collecte_competence            PRIMARY KEY (collecte_id, competence_code),
    CONSTRAINT fk_collecte_competence_collecte   FOREIGN KEY (collecte_id)     REFERENCES collecte (id),
    CONSTRAINT fk_collecte_competence_competence FOREIGN KEY (competence_code) REFERENCES competence (code)
);

CREATE TABLE capacite_equipe (
    equipe_id          BIGINT  PRIMARY KEY,
    collectes_max_jour INTEGER NOT NULL,
    CONSTRAINT fk_capacite_equipe_equipe FOREIGN KEY (equipe_id) REFERENCES equipe (id),
    CONSTRAINT ck_capacite_equipe_max    CHECK (collectes_max_jour >= 0)
);

-- Référentiel des compétences (données de référence, présentes aussi hors démonstration)
INSERT INTO competence (code, libelle) VALUES
    ('PORTAGE_LOURD',  'Meubles lourds (3 personnes)'),
    ('ELECTROMENAGER', 'Électroménager (débranchement, sangles)'),
    ('FRAGILE',        'Objets fragiles (vaisselle, miroirs)');
