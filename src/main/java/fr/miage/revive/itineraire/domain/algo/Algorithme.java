package fr.miage.revive.itineraire.domain.algo;

/** Algorithmes disponibles, choisis par l'utilisateur (paramètre {@code algorithme} de l'API). */
public enum Algorithme {

    DIJKSTRA(new Dijkstra()),
    A_ETOILE(new AEtoile());

    private final PlusCourtChemin implementation;

    Algorithme(PlusCourtChemin implementation) {
        this.implementation = implementation;
    }

    /** Les implémentations sont sans état : une seule instance partagée suffit. */
    public PlusCourtChemin implementation() {
        return implementation;
    }
}
