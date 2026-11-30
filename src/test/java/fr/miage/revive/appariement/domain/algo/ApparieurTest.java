package fr.miage.revive.appariement.domain.algo;

import static fr.miage.revive.appariement.DonneesF02.AUJOURDHUI;
import static fr.miage.revive.appariement.DonneesF02.MOBILIER;
import static fr.miage.revive.appariement.DonneesF02.VAISSELLE;
import static fr.miage.revive.appariement.DonneesF02.besoin;
import static fr.miage.revive.appariement.DonneesF02.candidat;
import static fr.miage.revive.appariement.DonneesF02.lot;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.appariement.domain.model.Affectation;
import fr.miage.revive.appariement.domain.model.BesoinCandidat;
import fr.miage.revive.appariement.domain.model.LotCandidat;
import fr.miage.revive.appariement.domain.model.ResultatAppariement;
import fr.miage.revive.socle.domain.model.EtatObjet;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Test;

/** Critères d'acceptation de la fiche F02, vérifiés sur le domaine (sans base ni Spring). */
class ApparieurTest {

    private final Apparieur apparieur = new Apparieur(new AlgorithmeHongrois());

    @Test
    void unLotVaAUnBesoinDeSaCategorie() {
        ResultatAppariement resultat = apparieur.apparier(
                List.of(candidat(lot(1, MOBILIER), 0)),
                List.of(candidat(besoin(10, VAISSELLE, 1, null), 1), candidat(besoin(11, MOBILIER, 5, null), 15)),
                AUJOURDHUI);

        assertThat(resultat.affectations()).extracting(Affectation::besoinId).containsExactly(11L);
        assertThat(resultat.lotsNonAttribues()).isEmpty();
    }

    @Test
    void unLotSansBesoinDeSaCategorie_estNonAttribue() {
        ResultatAppariement resultat = apparieur.apparier(
                List.of(candidat(lot(1, MOBILIER), 0)),
                List.of(candidat(besoin(10, VAISSELLE, 1, null), 1)),
                AUJOURDHUI);

        assertThat(resultat.affectations()).isEmpty();
        assertThat(resultat.lotsNonAttribues()).containsExactly(1L);
    }

    @Test
    void lesLotsAReparerOuHorsUsage_nApparaissentPasDuTout() {
        ResultatAppariement resultat = apparieur.apparier(
                List.of(candidat(lot(1, MOBILIER, EtatObjet.A_REPARER, StatutLot.EN_STOCK, 4), 0),
                        candidat(lot(2, MOBILIER, EtatObjet.HORS_USAGE, StatutLot.EN_STOCK, 4), 0)),
                List.of(candidat(besoin(10, MOBILIER, 1, null), 1)),
                AUJOURDHUI);

        assertThat(resultat.affectations()).isEmpty();
        assertThat(resultat.lotsNonAttribues()).isEmpty();
    }

    @Test
    void seulsLesLotsEnStockEtLesBesoinsOuvertsComptent() {
        ResultatAppariement resultat = apparieur.apparier(
                List.of(candidat(lot(1, MOBILIER, EtatObjet.BON, StatutLot.AFFECTE, 4), 0), candidat(lot(2, MOBILIER), 0)),
                List.of(candidat(besoin(10, MOBILIER, 1, null, 5, StatutBesoin.SATISFAIT), 1),
                        candidat(besoin(11, MOBILIER, 5, null), 1)),
                AUJOURDHUI);

        assertThat(resultat.affectations()).singleElement()
                .satisfies(a -> {
                    assertThat(a.lotId()).isEqualTo(2L);
                    assertThat(a.besoinId()).isEqualTo(11L);
                });
    }

    @Test
    void unBesoinDontLaDateLimiteEstDepassee_estExclu_maisPasCeluiQuiExpireAujourdhui() {
        ResultatAppariement resultat = apparieur.apparier(
                List.of(candidat(lot(1, MOBILIER), 0), candidat(lot(2, MOBILIER), 0)),
                List.of(candidat(besoin(10, MOBILIER, 1, AUJOURDHUI.minusDays(1)), 1),
                        candidat(besoin(11, MOBILIER, 1, AUJOURDHUI), 1)),
                AUJOURDHUI);

        assertThat(resultat.affectations()).extracting(Affectation::besoinId).containsExactly(11L);
        assertThat(resultat.lotsNonAttribues()).hasSize(1);
    }

    @Test
    void leBesoinLePlusUrgentGagne_aDistanceEgale() {
        ResultatAppariement resultat = apparieur.apparier(
                List.of(candidat(lot(1, MOBILIER), 0)),
                List.of(candidat(besoin(10, MOBILIER, 3, null), 5), candidat(besoin(11, MOBILIER, 1, null), 5)),
                AUJOURDHUI);

        assertThat(resultat.affectations()).extracting(Affectation::besoinId).containsExactly(11L);
    }

    @Test
    void unLotPeutAllerAUnBesoinDeQuantiteDifferente() {
        ResultatAppariement resultat = apparieur.apparier(
                List.of(candidat(lot(1, MOBILIER, EtatObjet.BON, StatutLot.EN_STOCK, 1), 0)),
                List.of(candidat(besoin(10, MOBILIER, 1, null, 40, StatutBesoin.OUVERT), 2)),
                AUJOURDHUI);

        assertThat(resultat.affectations()).hasSize(1);
    }

    /**
     * Deux lots de mobilier se disputent deux besoins (positions en km sur une ligne nord-sud) :
     * B1 en 0, L1 en 1, B2 en 3, L2 en −2. Le glouton (L1 d'abord) prend B1 (1 km) et laisse B2 à L2 (5 km) :
     * 6 km. L'optimal donne B2 à L1 (2 km) et B1 à L2 (2 km) : 4 km.
     */
    @Test
    void enCasDeConcurrence_leHongroisTrouveLaMeilleureCombinaison_laOuLeGloutonEchoue() {
        ResultatAppariement resultat = apparieur.apparier(
                List.of(candidat(lot(1, MOBILIER), 1), candidat(lot(2, MOBILIER), -2)),
                List.of(candidat(besoin(10, MOBILIER, 2, null), 0), candidat(besoin(11, MOBILIER, 2, null), 3)),
                AUJOURDHUI);

        assertThat(resultat.affectations())
                .extracting(a -> a.lotId() + "→" + a.besoinId())
                .containsExactlyInAnyOrder("1→11", "2→10");
    }

    @Test
    void enCasDEgalite_leResultatEstReproductible_etFavoriseLePlusPetitIdentifiant() {
        List<LotCandidat> lots = List.of(candidat(lot(1, MOBILIER), 0));
        List<BesoinCandidat> besoins = List.of(candidat(besoin(12, MOBILIER, 2, null), 4), candidat(besoin(11, MOBILIER, 2, null), 4));

        ResultatAppariement premier = apparieur.apparier(lots, besoins, AUJOURDHUI);
        ResultatAppariement second = apparieur.apparier(lots, besoins, AUJOURDHUI);

        assertThat(premier).isEqualTo(second);
        assertThat(premier.affectations()).extracting(Affectation::besoinId).containsExactly(11L);
    }

    @Test
    void rienAApparier_resultatVide() {
        assertThat(apparieur.apparier(List.of(), List.of(candidat(besoin(10, MOBILIER, 1, null), 0)), AUJOURDHUI))
                .isEqualTo(new ResultatAppariement(List.of(), List.of()));
        assertThat(apparieur.apparier(List.of(candidat(lot(1, MOBILIER), 0)), List.of(), AUJOURDHUI).lotsNonAttribues())
                .containsExactly(1L);
    }

    /** Propriété (graine 7) : sur des scénarios aléatoires, même coût total que la recherche exhaustive. */
    @Test
    void propriete_memeResultatOptimalQuAvecLaRechercheExhaustive() {
        Random hasard = new Random(7);
        Apparieur reference = new Apparieur(new RechercheExhaustive());
        for (int essai = 0; essai < 100; essai++) {
            List<LotCandidat> lots = new ArrayList<>();
            List<BesoinCandidat> besoins = new ArrayList<>();
            int nbLots = hasard.nextInt(5);
            int nbBesoins = hasard.nextInt(5);
            for (int i = 1; i <= nbLots; i++) {
                lots.add(candidat(lot(i, 1 + hasard.nextInt(2)), hasard.nextDouble() * 30));
            }
            for (int j = 1; j <= nbBesoins; j++) {
                besoins.add(candidat(besoin(j, 1 + hasard.nextInt(2), 1 + hasard.nextInt(5),
                        hasard.nextBoolean() ? null : AUJOURDHUI.plusDays(hasard.nextInt(30))), hasard.nextDouble() * 30));
            }

            ResultatAppariement obtenu = apparieur.apparier(lots, besoins, AUJOURDHUI);
            ResultatAppariement attendu = reference.apparier(lots, besoins, AUJOURDHUI);

            assertThat(obtenu.affectations()).as("essai %d : nombre d'affectations", essai)
                    .hasSameSizeAs(attendu.affectations());
            assertThat(coutTotal(obtenu)).as("essai %d : coût total", essai)
                    .isCloseTo(coutTotal(attendu), within(1e-9));
        }
    }

    private static double coutTotal(ResultatAppariement resultat) {
        return resultat.affectations().stream().mapToDouble(a -> a.cout().total()).sum();
    }
}
