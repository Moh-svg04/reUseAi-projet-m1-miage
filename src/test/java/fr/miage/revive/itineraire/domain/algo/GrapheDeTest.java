package fr.miage.revive.itineraire.domain.algo;

import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.itineraire.domain.model.Noeud;
import fr.miage.revive.itineraire.domain.model.Troncon;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.Random;

/**
 * Fabrique de graphes pour les tests (pattern Builder). Les longueurs sont calculées à partir de la ligne droite
 * multipliée par un facteur de détour ≥ 1 : les graphes respectent donc l'invariant « tronçon ≥ ligne droite ».
 */
public final class GrapheDeTest {

    public static final long A = 1;
    public static final long B = 2;
    public static final long C = 3;
    public static final long D = 4;
    public static final long E = 5;

    private final List<Noeud> noeuds = new ArrayList<>();
    private final List<Troncon> troncons = new ArrayList<>();
    private final Map<Long, Coordonnees> positions = new HashMap<>();

    public GrapheDeTest noeud(long id, double latitude, double longitude) {
        Coordonnees position = new Coordonnees(latitude, longitude);
        noeuds.add(new Noeud(id, position));
        positions.put(id, position);
        return this;
    }

    /** Route à double sens : deux tronçons de même longueur et même vitesse. */
    public GrapheDeTest route(long a, long b, double detour, double vitesseKmh) {
        return sensUnique(a, b, detour, vitesseKmh).sensUnique(b, a, detour, vitesseKmh);
    }

    public GrapheDeTest sensUnique(long origine, long destination, double detour, double vitesseKmh) {
        double longueur = ligneDroiteM(origine, destination) * detour;
        troncons.add(new Troncon(origine, destination, longueur, longueur / (vitesseKmh / 3.6)));
        return this;
    }

    public double ligneDroiteM(long a, long b) {
        return positions.get(a).distanceKm(positions.get(b)) * 1000;
    }

    public GrapheRoutier construire() {
        return new GrapheRoutier(noeuds, troncons);
    }

    /**
     * Le graphe « papier » de la fiche F04 :
     * <pre>
     *            B
     *          /   \        A–B et B–C : petites rues (détour 5 %, 20 km/h)
     *        A ----- C      A–C : grand axe qui contourne (détour 40 %, 70 km/h)
     *                |
     *                v      C → D : sens unique
     *                D               E : nœud isolé (aucune route)
     * </pre>
     * En DISTANCE, A → C passe par B (≈ 900 m contre ≈ 1 025 m) ; en DUREE, A → C prend le grand axe.
     */
    public static GrapheDeTest exemple() {
        return new GrapheDeTest()
                .noeud(A, 48.850, 2.340)
                .noeud(B, 48.852, 2.345)
                .noeud(C, 48.850, 2.350)
                .noeud(D, 48.846, 2.350)
                .noeud(E, 48.860, 2.360)
                .route(A, B, 1.05, 20)
                .route(B, C, 1.05, 20)
                .route(A, C, 1.40, 70)
                .sensUnique(C, D, 1.10, 30);
    }

    /** Grille cotés × cotés autour de Paris, nœud (ligne, colonne) = ligne × cotés + colonne, détours aléatoires. */
    public static GrapheRoutier grille(int cotes, Random hasard) {
        GrapheDeTest g = new GrapheDeTest();
        for (int l = 0; l < cotes; l++) {
            for (int c = 0; c < cotes; c++) {
                g.noeud((long) l * cotes + c, 48.83 + l * 0.001, 2.30 + c * 0.0014);
            }
        }
        for (int l = 0; l < cotes; l++) {
            for (int c = 0; c < cotes; c++) {
                long id = (long) l * cotes + c;
                if (c + 1 < cotes) {
                    g.route(id, id + 1, 1 + hasard.nextDouble() * 0.2, 30);
                }
                if (l + 1 < cotes) {
                    g.route(id, id + cotes, 1 + hasard.nextDouble() * 0.2, 30);
                }
            }
        }
        return g.construire();
    }

    /** Graphe aléatoire : n nœuds dans un carré d'environ 2 km, chacun relié à quelques voisins, avec des sens uniques. */
    public static GrapheRoutier aleatoire(int n, Random hasard) {
        GrapheDeTest g = new GrapheDeTest();
        for (int i = 0; i < n; i++) {
            g.noeud(i, 48.84 + hasard.nextDouble() * 0.018, 2.33 + hasard.nextDouble() * 0.027);
        }
        for (int i = 0; i < n; i++) {
            for (int k = 0; k < 3; k++) {
                int j = hasard.nextInt(n);
                if (j == i) {
                    continue;
                }
                double detour = 1 + hasard.nextDouble() * 0.6;
                double vitesse = 15 + hasard.nextInt(56);
                if (hasard.nextInt(4) == 0) {
                    g.sensUnique(i, j, detour, vitesse);
                } else {
                    g.route(i, j, detour, vitesse);
                }
            }
        }
        return g.construire();
    }
}
