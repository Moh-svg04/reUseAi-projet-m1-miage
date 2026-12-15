package fr.miage.revive.itineraire.domain.model;

/** Ce que l'on minimise : la distance parcourue ou le temps de trajet. Donne le poids d'un tronçon. */
public enum Critere {

    DISTANCE {
        @Override
        public double poids(Troncon troncon) {
            return troncon.longueurM();
        }
    },
    DUREE {
        @Override
        public double poids(Troncon troncon) {
            return troncon.dureeS();
        }
    };

    public abstract double poids(Troncon troncon);
}
