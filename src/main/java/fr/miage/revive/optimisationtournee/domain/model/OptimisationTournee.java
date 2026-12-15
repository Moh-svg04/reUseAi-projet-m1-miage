package fr.miage.revive.optimisationtournee.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import java.time.LocalDateTime;

/**
 * Une ligne de l'historique de F06 : la tournée d'origine (passée ANNULEE), la tournée optimisée créée par F06,
 * les kilomètres comparés, la mesure utilisée et les alertes de limites (décision 6 : 5 h de conduite, 250 km).
 */
public record OptimisationTournee(Long id, Long tourneeOrigineId, Long tourneeOptimiseeId, LocalDateTime dateCalcul,
        double kmOrdreSaisi, double kmSaisiDeuxOpt, double kmVoisinDeuxOpt, MethodeDepart methodeGagnante,
        Mesure mesure, int trajetsVolOiseau, int trajetsTotal, int dureeConduiteMin, int dureeServiceMin,
        boolean alerteDuree, boolean alerteDistance) {

    /** Limite de conduite par jour : 5 h (décision 6). */
    public static final int LIMITE_CONDUITE_MIN = 5 * 60;
    /** Limite de distance par jour : 250 km (décision 6). */
    public static final double LIMITE_KM = 250.0;

    public OptimisationTournee {
        obligatoire(tourneeOrigineId, "la tournée d'origine");
        obligatoire(tourneeOptimiseeId, "la tournée optimisée");
        obligatoire(dateCalcul, "la date du calcul");
        obligatoire(methodeGagnante, "la méthode gagnante");
        obligatoire(mesure, "la mesure");
        exiger(kmOrdreSaisi >= 0 && kmSaisiDeuxOpt >= 0 && kmVoisinDeuxOpt >= 0, "les kilomètres sont positifs");
        exiger(Math.min(kmSaisiDeuxOpt, kmVoisinDeuxOpt) <= kmOrdreSaisi + ResultatOptimisation.TOLERANCE_KM,
                "une optimisation ne peut pas allonger la tournée");
        exiger(trajetsVolOiseau >= 0 && trajetsVolOiseau <= trajetsTotal, "nombre de trajets incohérent");
        exiger(dureeConduiteMin >= 0 && dureeServiceMin >= 0, "les durées sont positives");
    }

    /** Construit la ligne d'historique d'un calcul, en déduisant les alertes des limites de la fiche. */
    public static OptimisationTournee calculee(Long tourneeOrigineId, Long tourneeOptimiseeId, LocalDateTime dateCalcul,
            ResultatOptimisation resultat, MatriceTrajets matrice, int dureeServiceMin) {
        int conduiteMin = (int) Math.round(resultat.minutesConduite());
        return new OptimisationTournee(null, tourneeOrigineId, tourneeOptimiseeId, dateCalcul,
                resultat.kmOrdreSaisi(), resultat.kmSaisiDeuxOpt(), resultat.kmVoisinDeuxOpt(),
                resultat.methodeGagnante(), matrice.mesure(), matrice.nombreTrajetsVolOiseau(), matrice.nombreTrajets(),
                conduiteMin, dureeServiceMin, conduiteMin > LIMITE_CONDUITE_MIN, resultat.kmApres() > LIMITE_KM);
    }

    public double kmApres() {
        return Math.min(kmSaisiDeuxOpt, kmVoisinDeuxOpt);
    }

    public double kmGagnes() {
        return kmOrdreSaisi - kmApres();
    }
}
