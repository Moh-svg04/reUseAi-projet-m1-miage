package fr.miage.revive.appariement.application.service;

import static fr.miage.revive.appariement.DonneesF02.AUJOURDHUI;
import static fr.miage.revive.appariement.DonneesF02.MOBILIER;
import static fr.miage.revive.appariement.DonneesF02.VAISSELLE;
import static fr.miage.revive.appariement.DonneesF02.besoin;
import static fr.miage.revive.appariement.DonneesF02.lot;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.appariement.application.service.FauxSocleF02.FauxAppariements;
import fr.miage.revive.appariement.application.service.FauxSocleF02.FauxBesoins;
import fr.miage.revive.appariement.application.service.FauxSocleF02.FauxLots;
import fr.miage.revive.appariement.application.service.FauxSocleF02.FaussesAssociations;
import fr.miage.revive.appariement.application.service.FauxSocleF02.FaussesCollectes;
import fr.miage.revive.appariement.domain.algo.AlgorithmeHongrois;
import fr.miage.revive.appariement.domain.model.Affectation;
import fr.miage.revive.appariement.domain.model.Appariement;
import fr.miage.revive.appariement.domain.model.StatutAppariement;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.EtatObjet;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.time.Clock;
import java.time.ZoneOffset;
import java.util.List;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

/** Service F02 branché sur de faux adaptateurs en mémoire : ni base de données, ni Spring. */
class AppariementServiceTest {

    private static final Clock HORLOGE = Clock.fixed(AUJOURDHUI.atStartOfDay().toInstant(ZoneOffset.UTC), ZoneOffset.UTC);

    private FauxLots lots;
    private FauxBesoins besoins;
    private FauxAppariements appariements;
    private AppariementService service;

    @BeforeEach
    void preparer() {
        lots = new FauxLots();
        besoins = new FauxBesoins();
        appariements = new FauxAppariements();
        // DonneesF02 : la collecte d'un lot n est 100 + n, l'association d'un besoin n est 200 + n
        service = new AppariementService(lots, besoins,
                new FaussesAssociations(List.of(210L, 211L, 212L)),
                new FaussesCollectes(List.of(101L, 102L, 103L)),
                appariements, new AlgorithmeHongrois(), HORLOGE);
    }

    @Test
    void calculer_enregistreUnPlanPropose_sansModifierLesLots() {
        lots.avec(lot(1, MOBILIER), lot(2, VAISSELLE));
        besoins.avec(besoin(10, MOBILIER, 1, null));

        Appariement plan = service.calculer();

        assertThat(plan.id()).isNotNull();
        assertThat(plan.statut()).isEqualTo(StatutAppariement.PROPOSE);
        assertThat(plan.affectations()).extracting(Affectation::lotId).containsExactly(1L);
        assertThat(plan.lotsNonAttribues()).containsExactly(2L);
        assertThat(lots.trouver(1L).statut()).isEqualTo(StatutLot.EN_STOCK);
        assertThat(appariements.lister()).hasSize(1);
    }

    @Test
    void calculer_ignoreLesLotsAReparer() {
        lots.avec(lot(1, MOBILIER, EtatObjet.A_REPARER, StatutLot.EN_STOCK, 4));
        besoins.avec(besoin(10, MOBILIER, 1, null));

        Appariement plan = service.calculer();

        assertThat(plan.affectations()).isEmpty();
        assertThat(plan.lotsNonAttribues()).isEmpty();
    }

    @Test
    void valider_passeLesLotsAAffecte_etLeBesoinEntierementCouvertASatisfait() {
        lots.avec(lot(1, MOBILIER, EtatObjet.BON, StatutLot.EN_STOCK, 5));
        besoins.avec(besoin(10, MOBILIER, 1, null, 5, StatutBesoin.OUVERT));
        Appariement plan = service.calculer();

        Appariement valide = service.changerStatut(plan.id(), StatutAppariement.VALIDE);

        assertThat(valide.statut()).isEqualTo(StatutAppariement.VALIDE);
        assertThat(lots.trouver(1L).statut()).isEqualTo(StatutLot.AFFECTE);
        assertThat(besoins.trouver(10L).statut()).isEqualTo(StatutBesoin.SATISFAIT);
    }

    @Test
    void valider_unBesoinCouvertEnPartie_resteOuvert_puisEstSatisfaitAuPlanSuivant() {
        lots.avec(lot(1, MOBILIER, EtatObjet.BON, StatutLot.EN_STOCK, 2));
        besoins.avec(besoin(10, MOBILIER, 1, null, 5, StatutBesoin.OUVERT));
        service.changerStatut(service.calculer().id(), StatutAppariement.VALIDE);

        assertThat(besoins.trouver(10L).statut()).isEqualTo(StatutBesoin.OUVERT);

        lots.avec(lot(2, MOBILIER, EtatObjet.BON, StatutLot.EN_STOCK, 3));
        Appariement second = service.calculer();
        assertThat(second.affectations()).extracting(Affectation::lotId).containsExactly(2L);
        service.changerStatut(second.id(), StatutAppariement.VALIDE);

        assertThat(besoins.trouver(10L).statut()).isEqualTo(StatutBesoin.SATISFAIT);
    }

    @Test
    void validerDeuxFois_conflit() {
        lots.avec(lot(1, MOBILIER));
        besoins.avec(besoin(10, MOBILIER, 1, null));
        Appariement plan = service.calculer();
        service.changerStatut(plan.id(), StatutAppariement.VALIDE);

        assertThatThrownBy(() -> service.changerStatut(plan.id(), StatutAppariement.VALIDE))
                .isInstanceOf(ConflitException.class);
    }

    @Test
    void valider_alorsQuUnLotNEstPlusEnStock_conflit_etAucunLotNEstModifie() {
        lots.avec(lot(1, MOBILIER), lot(2, VAISSELLE));
        besoins.avec(besoin(10, MOBILIER, 1, null), besoin(11, VAISSELLE, 1, null));
        Appariement plan = service.calculer();
        lots.changerStatut(2L, StatutLot.AFFECTE); // un autre plan l'a pris entre-temps

        assertThatThrownBy(() -> service.changerStatut(plan.id(), StatutAppariement.VALIDE))
                .isInstanceOf(ConflitException.class).hasMessageContaining("LOT-2");
        assertThat(lots.trouver(1L).statut()).isEqualTo(StatutLot.EN_STOCK);
        assertThat(service.trouver(plan.id()).statut()).isEqualTo(StatutAppariement.PROPOSE);
    }

    @Test
    void annuler_neModifieRienDansLeSocle() {
        lots.avec(lot(1, MOBILIER));
        besoins.avec(besoin(10, MOBILIER, 1, null));
        Appariement plan = service.calculer();

        Appariement annule = service.changerStatut(plan.id(), StatutAppariement.ANNULE);

        assertThat(annule.statut()).isEqualTo(StatutAppariement.ANNULE);
        assertThat(lots.trouver(1L).statut()).isEqualTo(StatutLot.EN_STOCK);
        assertThat(besoins.trouver(10L).statut()).isEqualTo(StatutBesoin.OUVERT);
    }

    @Test
    void repasserAPropose_estRefuse() {
        Appariement plan = service.calculer();

        assertThatThrownBy(() -> service.changerStatut(plan.id(), StatutAppariement.PROPOSE))
                .isInstanceOf(DonneeInvalideException.class);
    }

    @Test
    void planInconnu_introuvable() {
        assertThatThrownBy(() -> service.trouver(999L)).isInstanceOf(RessourceIntrouvableException.class);
    }

    @Test
    void rienAApparier_planVideSansErreur() {
        Appariement plan = service.calculer();

        assertThat(plan.affectations()).isEmpty();
        assertThat(plan.lotsNonAttribues()).isEmpty();
        assertThat(plan.coutTotal()).isZero();
    }
}
