package fr.miage.revive.itineraire.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

/**
 * Arc ORIENTÉ du réseau routier, d'un carrefour à un autre. Une rue à double sens donne deux tronçons,
 * une rue à sens unique un seul : le graphe est orienté.
 *
 * @param longueurM longueur réelle de la voie entre les deux carrefours, en mètres (somme le long de la géométrie OSM)
 * @param dureeS    temps de parcours estimé, en secondes (longueur / vitesse autorisée)
 */
public record Troncon(long origine, long destination, double longueurM, double dureeS) {

    public Troncon {
        exiger(origine != destination, "un tronçon doit relier deux nœuds différents");
        exiger(Double.isFinite(longueurM) && longueurM >= 0, "la longueur d'un tronçon doit être positive ou nulle");
        exiger(Double.isFinite(dureeS) && dureeS >= 0, "la durée d'un tronçon doit être positive ou nulle");
        // une durée nulle sur une longueur non nulle voudrait dire une vitesse infinie (et fausserait l'heuristique de A*)
        exiger(dureeS > 0 || longueurM == 0, "un tronçon de longueur non nulle doit avoir une durée strictement positive");
    }

    /** Vitesse moyenne sur le tronçon, en mètres par seconde (0 pour un tronçon de durée nulle). */
    public double vitesseMs() {
        return dureeS == 0 ? 0 : longueurM / dureeS;
    }
}
