package fr.miage.revive.socle.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

/**
 * Position GPS en degrés décimaux (WGS 84).
 * Fournit la distance « à vol d'oiseau » : les features qui ont besoin de distances routières
 * passeront par F04 (plus court itinéraire) quand elle sera disponible.
 */
public record Coordonnees(double latitude, double longitude) {

    private static final double RAYON_TERRE_KM = 6371.0;

    public Coordonnees {
        exiger(latitude >= -90 && latitude <= 90, "la latitude doit être comprise entre -90 et 90");
        exiger(longitude >= -180 && longitude <= 180, "la longitude doit être comprise entre -180 et 180");
    }

    /** Distance orthodromique (formule de haversine), en kilomètres. */
    public double distanceKm(Coordonnees autre) {
        double dLat = Math.toRadians(autre.latitude - latitude);
        double dLon = Math.toRadians(autre.longitude - longitude);
        double a = Math.pow(Math.sin(dLat / 2), 2)
                + Math.cos(Math.toRadians(latitude)) * Math.cos(Math.toRadians(autre.latitude))
                * Math.pow(Math.sin(dLon / 2), 2);
        return 2 * RAYON_TERRE_KM * Math.asin(Math.sqrt(a));
    }
}
