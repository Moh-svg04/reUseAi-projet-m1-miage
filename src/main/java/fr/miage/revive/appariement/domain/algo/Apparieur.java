package fr.miage.revive.appariement.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.appariement.domain.model.Affectation;
import fr.miage.revive.appariement.domain.model.BesoinCandidat;
import fr.miage.revive.appariement.domain.model.CoutAffectation;
import fr.miage.revive.appariement.domain.model.LotCandidat;
import fr.miage.revive.appariement.domain.model.ResultatAppariement;
import fr.miage.revive.socle.domain.model.EtatObjet;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.time.LocalDate;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.EnumSet;
import java.util.List;
import java.util.Set;

/**
 * Prépare le tableau des coûts, appelle l'algorithme d'affectation, puis traduit sa réponse en plan.
 * <ol>
 *   <li>Lots retenus : EN_STOCK, sauf ceux en état A_REPARER ou HORS_USAGE.
 *       Besoins retenus : OUVERT, sauf ceux dont la date limite est dépassée.
 *       Les deux listes sont triées par id, pour un résultat reproductible en cas d'égalité.</li>
 *   <li>Tableau carré n × n (n = max(lots, besoins)) : une paire de catégories différentes coûte « interdit » ;
 *       les lignes ou colonnes fictives qui complètent le carré coûtent 0.</li>
 *   <li>Un lot associé à une colonne fictive ou à une paire interdite est non attribué.</li>
 * </ol>
 */
public final class Apparieur {

    /** États jamais proposés à une association : la réparation relève de F10. */
    public static final Set<EtatObjet> ETATS_EXCLUS = EnumSet.of(EtatObjet.A_REPARER, EtatObjet.HORS_USAGE);

    private final AlgorithmeAffectation algorithme;

    public Apparieur(AlgorithmeAffectation algorithme) {
        this.algorithme = obligatoire(algorithme, "l'algorithme d'affectation");
    }

    public ResultatAppariement apparier(List<LotCandidat> lots, List<BesoinCandidat> besoins, LocalDate aujourdHui) {
        List<LotCandidat> lotsRetenus = lots.stream()
                .filter(Apparieur::estProposable)
                .sorted(Comparator.comparing(l -> l.lot().id()))
                .toList();
        List<BesoinCandidat> besoinsRetenus = besoins.stream()
                .filter(b -> estOuvertEtNonExpire(b, aujourdHui))
                .sorted(Comparator.comparing(b -> b.besoin().id()))
                .toList();
        if (lotsRetenus.isEmpty()) {
            return new ResultatAppariement(List.of(), List.of());
        }
        CoutAffectation[][] details = calculerCouts(lotsRetenus, besoinsRetenus, aujourdHui);
        int[] colonneDeChaqueLigne = algorithme.resoudre(tableauCarre(details, lotsRetenus.size(), besoinsRetenus.size()));
        return traduire(colonneDeChaqueLigne, details, lotsRetenus, besoinsRetenus);
    }

    static boolean estProposable(LotCandidat candidat) {
        return candidat.lot().statut() == StatutLot.EN_STOCK && !ETATS_EXCLUS.contains(candidat.lot().etat());
    }

    static boolean estOuvertEtNonExpire(BesoinCandidat candidat, LocalDate aujourdHui) {
        LocalDate dateLimite = candidat.besoin().dateLimite();
        return candidat.besoin().statut() == StatutBesoin.OUVERT
                && (dateLimite == null || !dateLimite.isBefore(aujourdHui));
    }

    private static boolean compatibles(LotCandidat lot, BesoinCandidat besoin) {
        return lot.lot().categorieId().equals(besoin.besoin().categorieId());
    }

    /** Détail du coût de chaque paire autorisée ; null pour une paire interdite. */
    private static CoutAffectation[][] calculerCouts(List<LotCandidat> lots, List<BesoinCandidat> besoins, LocalDate aujourdHui) {
        CalculateurCout calculateur = CalculateurCout.pour(aujourdHui, besoins);
        CoutAffectation[][] details = new CoutAffectation[lots.size()][besoins.size()];
        for (int i = 0; i < lots.size(); i++) {
            for (int j = 0; j < besoins.size(); j++) {
                if (compatibles(lots.get(i), besoins.get(j))) {
                    details[i][j] = calculateur.cout(lots.get(i), besoins.get(j));
                }
            }
        }
        return details;
    }

    private static double[][] tableauCarre(CoutAffectation[][] details, int nbLots, int nbBesoins) {
        int n = Math.max(nbLots, nbBesoins);
        // Chaque coût autorisé vaut au plus 1 : un plan sans paire interdite coûte au plus n,
        // donc n + 1 rend toute paire interdite plus chère que n'importe quel plan autorisé.
        double coutInterdit = n + 1.0;
        double[][] couts = new double[n][n]; // les cases fictives restent à 0
        for (int i = 0; i < nbLots; i++) {
            for (int j = 0; j < nbBesoins; j++) {
                couts[i][j] = details[i][j] == null ? coutInterdit : details[i][j].total();
            }
        }
        return couts;
    }

    private static ResultatAppariement traduire(int[] colonneDeChaqueLigne, CoutAffectation[][] details,
            List<LotCandidat> lots, List<BesoinCandidat> besoins) {
        List<Affectation> affectations = new ArrayList<>();
        List<Long> nonAttribues = new ArrayList<>();
        for (int i = 0; i < lots.size(); i++) {
            int j = colonneDeChaqueLigne[i];
            Long lotId = lots.get(i).lot().id();
            boolean besoinReelEtAutorise = j < besoins.size() && details[i][j] != null;
            if (besoinReelEtAutorise) {
                affectations.add(new Affectation(lotId, besoins.get(j).besoin().id(), details[i][j]));
            } else {
                nonAttribues.add(lotId);
            }
        }
        return new ResultatAppariement(affectations, nonAttribues);
    }
}
