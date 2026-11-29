package fr.miage.revive.socle.domain.model;

import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;

/** Fabrique d'objets valides pour les tests (on ne modifie ensuite que le champ testé). */
public final class Fabrique {

    public static final LocalDate JOUR = LocalDate.of(2026, 12, 8);

    private Fabrique() {
    }

    public static Adresse adresse() {
        return new Adresse("12 rue Ordener", "75018", "Paris", new Coordonnees(48.8925, 2.3490), 1L);
    }

    public static Campagne campagne(String reference) {
        return new Campagne(null, reference, "Campagne " + reference, JOUR, JOUR.plusMonths(1), StatutCampagne.EN_COURS);
    }

    public static Collecte collecte(String reference, Long campagneId) {
        return new Collecte(null, reference, campagneId, adresse(), JOUR, new Creneau(LocalTime.of(9, 0), LocalTime.of(11, 0)),
                20, 25, StatutCollecte.A_PLANIFIER);
    }

    public static LotObjet lot(String reference, Long collecteId, Long categorieId) {
        return new LotObjet(null, reference, collecteId, categorieId, "Chaises en bois", null, EtatObjet.BON, 4, 16.0, 0.6, 40,
                StatutLot.A_COLLECTER);
    }

    public static Tournee tournee(String reference, Long depotId, List<Long> collectes) {
        return new Tournee(null, reference, JOUR, depotId, null, null, StatutTournee.BROUILLON, Tournee.ORIGINE_MANUELLE, collectes);
    }
}
