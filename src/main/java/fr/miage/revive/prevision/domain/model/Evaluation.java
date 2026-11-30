package fr.miage.revive.prevision.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

/** Erreurs du modèle et de la baseline sur la période de test (les semaines les plus récentes). */
public record Evaluation(double maeModele, double rmseModele, double maeBaseline, double rmseBaseline, int semainesTest) {

    private static final double TOLERANCE = 1e-9;

    public Evaluation {
        exiger(maeModele >= 0 && maeBaseline >= 0, "une MAE est positive ou nulle");
        exiger(rmseModele + TOLERANCE >= maeModele && rmseBaseline + TOLERANCE >= maeBaseline,
                "la RMSE est toujours supérieure ou égale à la MAE");
        exiger(semainesTest > 0, "il faut au moins une semaine de test");
    }

    /** Vrai si le modèle se trompe moins, en moyenne, que la baseline. */
    public boolean modeleMeilleurQueBaseline() {
        return maeModele < maeBaseline;
    }
}
