package fr.miage.revive.prevision.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import java.util.Collections;
import java.util.List;

/**
 * BASELINE : chaque semaine future vaut la moyenne des {@code fenetre} dernières semaines observées.
 * Si la série est plus courte que la fenêtre, on fait la moyenne de toute la série.
 * <p>
 * Exemple : série 1, 2, 3, 4, 5, 6 ; fenêtre 4 ; horizon 2  →  [4.5, 4.5]   (moyenne de 3, 4, 5, 6)
 * <p>
 * Complexité attendue : O(fenetre + horizon).
 */
public class MoyenneMobile implements Previseur {

    public static final int FENETRE_PAR_DEFAUT = 4;

    private final int fenetre;

    public MoyenneMobile(int fenetre) {
        exiger(fenetre >= 1, "la fenêtre de la moyenne mobile doit valoir au moins 1");
        this.fenetre = fenetre;
    }

    public MoyenneMobile() {
        this(FENETRE_PAR_DEFAUT);
    }

    @Override
    public List<Double> prevoir(SerieHebdomadaire historique, int horizon) {
        exiger(horizon >= 1, "l'horizon doit valoir au moins 1");
        int n = historique.taille();
        int k = Math.min(fenetre, n);
        int debut = n - k;

        double somme = 0.0;
        for (int i = debut; i < n; i++) {
            somme += historique.quantite(i);
        }

        double moyenne = somme / k;
        return Collections.nCopies(horizon, moyenne);
    }

    @Override
    public MethodePrevision methode() {
        return MethodePrevision.BASELINE;
    }
}