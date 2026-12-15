package fr.miage.revive.itineraire.domain.model;

/** Taille du réseau routier chargé (affichée à l'écran, et utile pour vérifier que l'import OSM a fonctionné). */
public record EtatReseau(int nombreNoeuds, int nombreTroncons) {

    public static EtatReseau de(GrapheRoutier graphe) {
        return new EtatReseau(graphe.nombreNoeuds(), graphe.nombreTroncons());
    }

    public boolean charge() {
        return nombreNoeuds > 0;
    }
}
