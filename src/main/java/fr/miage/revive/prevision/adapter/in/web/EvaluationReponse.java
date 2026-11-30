package fr.miage.revive.prevision.adapter.in.web;

import fr.miage.revive.prevision.domain.model.Evaluation;

/** Erreurs mesurées sur les semaines de test : permet à l'utilisateur de savoir s'il peut se fier au modèle. */
public record EvaluationReponse(double maeModele, double rmseModele, double maeBaseline, double rmseBaseline,
        int semainesTest, boolean modeleMeilleurQueBaseline) {

    static EvaluationReponse depuis(Evaluation e) {
        return e == null ? null
                : new EvaluationReponse(e.maeModele(), e.rmseModele(), e.maeBaseline(), e.rmseBaseline(), e.semainesTest(),
                        e.modeleMeilleurQueBaseline());
    }
}
