package fr.miage.revive.planification.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import fr.miage.revive.socle.domain.model.Coordonnees;

/** Temps de trajet, en minutes entières, entre deux positions. */
@FunctionalInterface
public interface TempsTrajet {

    /** Vitesse moyenne retenue pour un camion dans Paris. */
    double VITESSE_PARIS_KMH = 20.0;

    int minutes(Coordonnees depart, Coordonnees arrivee);

    /**
     * Distance à vol d'oiseau (calculée par le socle) parcourue à vitesse constante, arrondie à la minute supérieure.
     * L'arrondi vers le haut garde l'inégalité triangulaire : passer par un point en plus n'est jamais plus court,
     * ce dont dépend l'élagage de la recherche.
     */
    static TempsTrajet volDOiseau(double vitesseKmh) {
        exiger(vitesseKmh > 0, "la vitesse doit être strictement positive");
        return (depart, arrivee) -> (int) Math.ceil(depart.distanceKm(arrivee) / vitesseKmh * 60.0);
    }
}
