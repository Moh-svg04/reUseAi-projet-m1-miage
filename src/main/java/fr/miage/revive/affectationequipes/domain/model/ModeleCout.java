package fr.miage.revive.affectationequipes.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

/**
 * Coût (en euros) de confier une collecte à une équipe :
 * <pre>
 *   coût = aller-retour depuis le dépôt (km) × 0,60 €/km  +  durée de service (h) × effectif × 18 €/h
 * </pre>
 * Une grande équipe coûte plus cher en heures, une équipe éloignée coûte plus cher en kilomètres :
 * le meilleur choix n'est donc pas toujours l'équipe la plus proche.
 */
public final class ModeleCout {

    public static final double EUROS_PAR_KM = 0.60;
    public static final double EUROS_PAR_HEURE_ET_PAR_PERSONNE = 18.0;

    private ModeleCout() {
    }

    public static double cout(double distanceAllerKm, int dureeServiceMin, int effectif) {
        exiger(distanceAllerKm >= 0 && Double.isFinite(distanceAllerKm), "la distance doit être positive");
        return 2 * distanceAllerKm * EUROS_PAR_KM + dureeServiceMin / 60.0 * effectif * EUROS_PAR_HEURE_ET_PAR_PERSONNE;
    }
}
