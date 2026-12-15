package fr.miage.revive.affectationequipes.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.affectationequipes.domain.model.LigneAffectation;
import fr.miage.revive.affectationequipes.domain.model.ProblemeAffectation;
import fr.miage.revive.affectationequipes.domain.model.ResultatAffectation;
import java.util.ArrayList;
import java.util.List;

/**
 * Méthode simple de COMPARAISON, celle qu'on ferait à la main : on prend les collectes dans l'ordre, et on donne
 * chacune à l'équipe compétente la moins chère qui a encore de la place. Un choix n'est jamais remis en cause :
 * une équipe peut être remplie trop tôt par des collectes que d'autres auraient pu faire.
 * Complexité : O(n × m).
 */
public final class AffectationGloutonne implements StrategieAffectation {

    @Override
    public ResultatAffectation affecter(ProblemeAffectation probleme) {
        obligatoire(probleme, "le problème");
        int m = probleme.equipes().size();
        int[] restant = new int[m];
        for (int j = 0; j < m; j++) {
            restant[j] = probleme.equipes().get(j).capacite();
        }
        List<LigneAffectation> lignes = new ArrayList<>();
        for (int i = 0; i < probleme.collectes().size(); i++) {
            int meilleure = -1;
            for (int j = 0; j < m; j++) {
                if (restant[j] > 0 && probleme.compatible(i, j)
                        && (meilleure < 0 || probleme.cout(i, j) < probleme.cout(i, meilleure))) {
                    meilleure = j;
                }
            }
            if (meilleure < 0) {
                lignes.add(LigneAffectation.nonAffectee(probleme.collectes().get(i), Raisons.pourquoiNonAffectee(probleme, i)));
            } else {
                restant[meilleure]--;
                lignes.add(LigneAffectation.affectee(probleme.collectes().get(i), probleme.equipes().get(meilleure),
                        probleme.cout(i, meilleure)));
            }
        }
        return new ResultatAffectation(MethodeAffectation.GLOUTON, lignes, 0);
    }
}
