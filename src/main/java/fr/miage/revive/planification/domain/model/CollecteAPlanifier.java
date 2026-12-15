package fr.miage.revive.planification.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import fr.miage.revive.socle.domain.model.Coordonnees;
import java.time.LocalTime;

/**
 * Une collecte à placer dans la journée : sa position, le créneau imposé par le donateur et sa durée de service.
 * Copie des seules données utiles à F08, pour que l'algorithme ne dépende pas des classes du socle.
 */
public record CollecteAPlanifier(Long id, String reference, Coordonnees position,
        LocalTime creneauDebut, LocalTime creneauFin, int dureeServiceMin) {

    public CollecteAPlanifier {
        obligatoire(id, "l'identifiant de la collecte");
        reference = texteObligatoire(reference, "la référence de la collecte");
        obligatoire(position, "la position de la collecte");
        obligatoire(creneauDebut, "le début du créneau");
        obligatoire(creneauFin, "la fin du créneau");
        exiger(creneauFin.isAfter(creneauDebut), "la fin du créneau doit être après son début");
        exiger(dureeServiceMin > 0, "la durée de service doit être strictement positive");
    }

    /** Début du créneau, en minutes depuis minuit (les calculs de l'algorithme se font en minutes entières). */
    public int ouvertureMin() {
        return creneauDebut.toSecondOfDay() / 60;
    }

    /** Fin du créneau, en minutes depuis minuit. */
    public int fermetureMin() {
        return creneauFin.toSecondOfDay() / 60;
    }

    /** Vrai si le service ne tient pas dans le créneau, même en arrivant pile à l'ouverture. */
    public boolean creneauTropCourt() {
        return dureeServiceMin > fermetureMin() - ouvertureMin();
    }
}
