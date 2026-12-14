package fr.miage.revive.planification.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.LocalTime;

/** Horaires de travail d'une équipe (table horaire_equipe de F08), les mêmes tous les jours. */
public record HoraireEquipe(LocalTime debut, LocalTime fin) {

    /** Horaires d'une équipe sans ligne dans horaire_equipe. */
    public static final HoraireEquipe PAR_DEFAUT = new HoraireEquipe(LocalTime.of(8, 0), LocalTime.of(17, 0));

    public HoraireEquipe {
        obligatoire(debut, "le début des horaires");
        obligatoire(fin, "la fin des horaires");
        exiger(fin.isAfter(debut), "la fin des horaires doit être après leur début");
    }
}
