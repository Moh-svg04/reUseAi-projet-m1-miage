package fr.miage.revive.prevision.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import fr.miage.revive.prevision.domain.model.Evaluation;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import java.util.ArrayList;
import java.util.List;

/**
 * Évaluation par DÉCOUPAGE TEMPOREL : on entraîne sur les premières semaines, on teste sur les suivantes.
 * <p>
 * Règle d'or : aucune semaine de test ne doit être vue à l'entraînement (sinon on « prédit » ce qu'on connaît déjà
 * et l'erreur mesurée est trompeusement faible). On ne mélange donc JAMAIS les semaines aléatoirement.
 * <p>
 * Exemple : série de 10 semaines, partEntrainement = 0.8  →  entraînement = semaines 0 à 7 (8 semaines),
 * test = semaines 8 et 9 (2 semaines). Le modèle et la baseline reçoivent seulement les 8 premières semaines
 * et prévoient un horizon de 2 ; on compare ces 2 prévisions aux 2 valeurs réelles.
 */
public final class EvaluateurTemporel {

    public static final double PART_ENTRAINEMENT_PAR_DEFAUT = 0.8;

    private EvaluateurTemporel() {
    }

    /**
     * @param partEntrainement part des semaines (les plus anciennes) servant à l'entraînement, strictement entre 0 et 1
     * @return MAE et RMSE du modèle et de la baseline sur les semaines de test
     */
    public static Evaluation evaluer(SerieHebdomadaire serie, Previseur modele, Previseur baseline, double partEntrainement) {
        exiger(partEntrainement > 0 && partEntrainement < 1, "la part d'entraînement doit être strictement entre 0 et 1");

        int nbEntrainement = (int) (serie.taille() * partEntrainement);
        int nbTest = serie.taille() - nbEntrainement;
        exiger(nbEntrainement >= 1 && nbTest >= 1, "la série doit contenir au moins une semaine d'entraînement et une semaine de test");

        SerieHebdomadaire entrainement = serie.sousSerie(0, nbEntrainement);

        List<Double> reel = new ArrayList<>(nbTest);
        for (int i = nbEntrainement; i < serie.taille(); i++) {
            reel.add((double) serie.quantite(i));
        }

        List<Double> prevuModele = modele.prevoir(entrainement, nbTest);
        List<Double> prevuBaseline = baseline.prevoir(entrainement, nbTest);

        return new Evaluation(
                Metriques.mae(reel, prevuModele),
                Metriques.rmse(reel, prevuModele),
                Metriques.mae(reel, prevuBaseline),
                Metriques.rmse(reel, prevuBaseline),
                nbTest
        );
    }
}