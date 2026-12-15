package fr.miage.revive.appariement.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.appariement.domain.model.BesoinCandidat;
import fr.miage.revive.appariement.domain.model.CoutAffectation;
import fr.miage.revive.appariement.domain.model.LotCandidat;
import fr.miage.revive.socle.domain.model.Besoin;
import java.time.LocalDate;
import java.time.temporal.ChronoUnit;
import java.util.List;
import java.util.Objects;

/**
 * Calcule le coût d'une paire (lot, besoin) selon les règles de la fiche F02 :
 * <ul>
 *   <li>priorité : 1 (la plus urgente) donne 0, 5 donne 1 ;</li>
 *   <li>distance : rapportée à une distance de référence fixe de 20 km, plafonnée à 1 ;</li>
 *   <li>délai : jours restants rapportés à la date limite la plus lointaine du calcul ; sans date limite, 1.</li>
 * </ul>
 */
public final class CalculateurCout {

    /** Distance de référence (choix de la fiche) : au-delà, le critère de distance vaut 1. */
    public static final double DISTANCE_REFERENCE_KM = 20.0;

    private final LocalDate aujourdHui;
    private final long joursDateLaPlusLointaine;

    CalculateurCout(LocalDate aujourdHui, long joursDateLaPlusLointaine) {
        this.aujourdHui = obligatoire(aujourdHui, "la date du jour");
        exiger(joursDateLaPlusLointaine >= 0, "le délai maximal ne peut pas être négatif");
        this.joursDateLaPlusLointaine = joursDateLaPlusLointaine;
    }

    /** Prépare le calcul pour un ensemble de besoins : le délai de chacun sera rapporté au plus lointain. */
    public static CalculateurCout pour(LocalDate aujourdHui, List<BesoinCandidat> besoins) {
        long joursMax = besoins.stream()
                .map(b -> b.besoin().dateLimite())
                .filter(Objects::nonNull)
                .mapToLong(dateLimite -> Math.max(0, ChronoUnit.DAYS.between(aujourdHui, dateLimite)))
                .max()
                .orElse(0);
        return new CalculateurCout(aujourdHui, joursMax);
    }

    public CoutAffectation cout(LotCandidat lot, BesoinCandidat besoin) {
        double distanceKm = lot.position().distanceKm(besoin.position());
        return new CoutAffectation(criterePriorite(besoin.besoin()), critereDistance(distanceKm),
                critereDelai(besoin.besoin()), distanceKm);
    }

    static double criterePriorite(Besoin besoin) {
        return (besoin.priorite() - Besoin.PRIORITE_MAX) / (double) (Besoin.PRIORITE_MIN - Besoin.PRIORITE_MAX);
    }

    static double critereDistance(double distanceKm) {
        return Math.min(distanceKm / DISTANCE_REFERENCE_KM, 1.0);
    }

    double critereDelai(Besoin besoin) {
        if (besoin.dateLimite() == null) {
            return 1.0; // pas de date limite : pas de pression du temps
        }
        if (joursDateLaPlusLointaine == 0) {
            return 0.0; // toutes les dates limites tombent aujourd'hui : tout est urgent
        }
        long joursRestants = Math.max(0, ChronoUnit.DAYS.between(aujourdHui, besoin.dateLimite()));
        return Math.min((double) joursRestants / joursDateLaPlusLointaine, 1.0);
    }
}
