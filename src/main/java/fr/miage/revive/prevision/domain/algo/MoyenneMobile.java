package fr.miage.revive.prevision.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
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
        // TODO F01 (étudiant) :
        //  1. combien de semaines prendre ? min(fenetre, historique.taille())
        //  2. faire la moyenne des DERNIÈRES semaines de la série (historique.quantite(i))
        //  3. renvoyer une liste de « horizon » fois cette moyenne (indice : java.util.Collections.nCopies)
        throw new UnsupportedOperationException("TODO F01 : MoyenneMobile.prevoir");
    }

    @Override
    public MethodePrevision methode() {
        return MethodePrevision.BASELINE;
    }
}
