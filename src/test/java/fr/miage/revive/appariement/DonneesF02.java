package fr.miage.revive.appariement;

import fr.miage.revive.appariement.domain.model.BesoinCandidat;
import fr.miage.revive.appariement.domain.model.LotCandidat;
import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.EtatObjet;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.time.LocalDate;

/** Jeux de données des tests de F02 (patron Builder simplifié : des valeurs par défaut valides). */
public final class DonneesF02 {

    public static final LocalDate AUJOURDHUI = LocalDate.of(2026, 12, 1);
    public static final long MOBILIER = 1L;
    public static final long VAISSELLE = 2L;
    public static final Coordonnees ORIGINE = new Coordonnees(48.8566, 2.3522);

    /** Kilomètres par degré de latitude pour le rayon terrestre de {@code Coordonnees} (6371 km). */
    private static final double KM_PAR_DEGRE = 6371.0 * Math.PI / 180.0;

    private DonneesF02() {
    }

    /** Point situé à {@code km} kilomètres au nord (au sud si négatif) de {@link #ORIGINE}. */
    public static Coordonnees aKm(double km) {
        return new Coordonnees(ORIGINE.latitude() + km / KM_PAR_DEGRE, ORIGINE.longitude());
    }

    public static LotObjet lot(long id, long categorieId) {
        return lot(id, categorieId, EtatObjet.BON, StatutLot.EN_STOCK, 4);
    }

    public static LotObjet lot(long id, long categorieId, EtatObjet etat, StatutLot statut, int quantite) {
        return new LotObjet(id, "LOT-" + id, 100L + id, categorieId, "Lot " + id, null, etat, quantite, 10.0, 0.5, 30, statut);
    }

    public static Besoin besoin(long id, long categorieId, int priorite, LocalDate dateLimite) {
        return besoin(id, categorieId, priorite, dateLimite, 5, StatutBesoin.OUVERT);
    }

    public static Besoin besoin(long id, long categorieId, int priorite, LocalDate dateLimite, int quantite,
            StatutBesoin statut) {
        return new Besoin(id, 200L + id, categorieId, quantite, priorite, AUJOURDHUI.minusDays(30), dateLimite, statut);
    }

    public static LotCandidat candidat(LotObjet lot, double km) {
        return new LotCandidat(lot, aKm(km));
    }

    public static BesoinCandidat candidat(Besoin besoin, double km) {
        return new BesoinCandidat(besoin, aKm(km));
    }
}
