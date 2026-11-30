package fr.miage.revive.prevision.domain.algo;

import fr.miage.revive.socle.domain.model.Verifications;
import java.util.List;

/**
 * Mesures d'erreur entre valeurs réelles et valeurs prévues (listes de même taille, non vides).
 * <ul>
 *   <li>MAE  = (1/n) Σ |réel − prévu|            : erreur moyenne, dans l'unité de la demande (objets / semaine) ;</li>
 *   <li>RMSE = √( (1/n) Σ (réel − prévu)² )      : pénalise davantage les grosses erreurs ; toujours ≥ MAE.</li>
 * </ul>
 * Exemple : réel [0, 0], prévu [1, 3]  →  MAE = 2, RMSE = √5 ≈ 2.236
 */
public final class Metriques {

    private Metriques() {
    }

    public static double mae(List<Double> reel, List<Double> prevu) {
        verifierListes(reel, prevu);
        double sommeErreursAbsolues = 0.0;
        for (int i = 0; i < reel.size(); i++) {
            sommeErreursAbsolues += Math.abs(reel.get(i) - prevu.get(i));
        }
        return sommeErreursAbsolues / reel.size();
    }

    public static double rmse(List<Double> reel, List<Double> prevu) {
        verifierListes(reel, prevu);
        double sommeErreursCarrees = 0.0;
        for (int i = 0; i < reel.size(); i++) {
            double ecart = reel.get(i) - prevu.get(i);
            sommeErreursCarrees += ecart * ecart;
        }
        return Math.sqrt(sommeErreursCarrees / reel.size());
    }

    /** Les deux listes doivent exister, être non vides et de même taille (une valeur prévue par valeur réelle). */
    private static void verifierListes(List<Double> reel, List<Double> prevu) {
        Verifications.exiger(reel != null && prevu != null, "les listes des valeurs réelles et prévues sont obligatoires");
        Verifications.exiger(!reel.isEmpty(), "il faut au moins une valeur pour mesurer une erreur");
        Verifications.exiger(reel.size() == prevu.size(), "il faut autant de valeurs prévues que de valeurs réelles");
    }
}