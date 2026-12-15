package fr.miage.revive.affectationequipes.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.affectationequipes.domain.model.LigneAffectation;
import fr.miage.revive.affectationequipes.domain.model.ProblemeAffectation;
import fr.miage.revive.affectationequipes.domain.model.ResultatAffectation;
import java.util.ArrayList;
import java.util.List;

/**
 * Affectation optimale par FLOT DE COÛT MINIMUM. Le réseau construit :
 * <pre>
 *                 1, 0 €                 1, coût(i, j)               capacité(j), 0 €
 *   source  ──────────────►  collecte i  ──────────────►  équipe j  ──────────────────►  puits
 *                                 │                                                         ▲
 *                                 └──────────────── 1, pénalité (« sans équipe ») ──────────┘
 * </pre>
 * <ul>
 *   <li>une unité de flot = une collecte ; chaque collecte envoie exactement une unité ;</li>
 *   <li>l'arc collecte → équipe n'existe que si l'équipe a toutes les compétences demandées ;</li>
 *   <li>l'arc équipe → puits a pour capacité le nombre maximal de collectes de l'équipe dans la journée ;</li>
 *   <li>l'arc « sans équipe » garantit qu'une solution existe toujours. Sa pénalité est plus grande que la somme
 *       de tous les coûts possibles : laisser une collecte de plus sans équipe coûte toujours plus cher que n'importe
 *       quelle affectation. Le flot de coût minimum affecte donc d'abord LE PLUS DE COLLECTES POSSIBLE, puis, à
 *       nombre égal, au MOINDRE COÛT.</li>
 * </ul>
 * Taille : V = n + m + 2 nœuds, E ≤ n × m + n + n + m arcs (n collectes, m équipes), flot F = n.
 * Complexité : O(F × V × E) = O(n × (n + m) × n × m) dans le pire cas ; quelques millisecondes pour une journée.
 */
public final class AffectationParFlot implements StrategieAffectation {

    @Override
    public ResultatAffectation affecter(ProblemeAffectation probleme) {
        obligatoire(probleme, "le problème");
        int n = probleme.collectes().size();
        int m = probleme.equipes().size();
        int source = n + m;
        int puits = n + m + 1;
        ReseauDeFlot reseau = new ReseauDeFlot(n + m + 2);

        double penalite = 1;
        for (int i = 0; i < n; i++) {
            double plusCher = 0;
            for (int j = 0; j < m; j++) {
                if (probleme.compatible(i, j)) {
                    plusCher = Math.max(plusCher, probleme.cout(i, j));
                }
            }
            penalite += plusCher;
        }

        int[][] arcs = new int[n][m];
        for (int i = 0; i < n; i++) {
            reseau.ajouterArc(source, i, 1, 0);
            reseau.ajouterArc(i, puits, 1, penalite);
            for (int j = 0; j < m; j++) {
                arcs[i][j] = probleme.compatible(i, j) ? reseau.ajouterArc(i, n + j, 1, probleme.cout(i, j)) : -1;
            }
        }
        for (int j = 0; j < m; j++) {
            reseau.ajouterArc(n + j, puits, probleme.equipes().get(j).capacite(), 0);
        }

        ReseauDeFlot.Solution solution = reseau.flotDeCoutMinimum(source, puits, n);

        List<LigneAffectation> lignes = new ArrayList<>();
        for (int i = 0; i < n; i++) {
            LigneAffectation ligne = null;
            for (int j = 0; j < m && ligne == null; j++) {
                if (arcs[i][j] >= 0 && reseau.flot(arcs[i][j]) == 1) {
                    ligne = LigneAffectation.affectee(probleme.collectes().get(i), probleme.equipes().get(j),
                            probleme.cout(i, j));
                }
            }
            lignes.add(ligne != null ? ligne
                    : LigneAffectation.nonAffectee(probleme.collectes().get(i), Raisons.pourquoiNonAffectee(probleme, i)));
        }
        return new ResultatAffectation(MethodeAffectation.FLOT, lignes, solution.augmentations());
    }
}
