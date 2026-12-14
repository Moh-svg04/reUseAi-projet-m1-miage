package fr.miage.revive.planification.application.service;

import static fr.miage.revive.planification.application.service.FauxSocleF08.JOUR;
import static fr.miage.revive.planification.application.service.FauxSocleF08.collecte;
import static fr.miage.revive.planification.application.service.FauxSocleF08.equipe;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.planification.domain.algo.PlanificateurRecherche;
import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;
import fr.miage.revive.planification.domain.model.ComparaisonPlanification;
import fr.miage.revive.planification.domain.model.HoraireEquipe;
import fr.miage.revive.planification.domain.model.MethodePlanification;
import fr.miage.revive.planification.domain.model.Planification;
import fr.miage.revive.planification.domain.model.RaisonNonPlanification;
import fr.miage.revive.planification.domain.model.StatutPlanification;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.Tournee;
import java.time.Clock;
import java.time.LocalTime;
import java.time.ZoneId;
import org.junit.jupiter.api.BeforeEach;
import org.junit.jupiter.api.Test;

class PlanificationServiceTest {

    private FauxSocleF08.FaussesCollectes collectes;
    private FauxSocleF08.FaussesEquipes equipes;
    private FauxSocleF08.FaussesTournees tournees;
    private FauxSocleF08.FauxPlannings plannings;
    private FauxSocleF08.FauxHoraires horaires;
    private PlanificationService service;

    @BeforeEach
    void preparer() {
        // L'exemple de la fiche (A puis B), une collecte d'un autre jour et une déjà planifiée, qui doivent être ignorées.
        collectes = new FauxSocleF08.FaussesCollectes().avec(
                collecte(1, JOUR, "09:00", "12:00", 60, StatutCollecte.A_PLANIFIER),
                collecte(2, JOUR, "09:00", "10:00", 60, StatutCollecte.A_PLANIFIER),
                collecte(3, JOUR.plusDays(1), "09:00", "10:00", 30, StatutCollecte.A_PLANIFIER),
                collecte(4, JOUR, "14:00", "15:00", 30, StatutCollecte.PLANIFIEE));
        equipes = new FauxSocleF08.FaussesEquipes().avec(equipe(1, true), equipe(2, false));
        tournees = new FauxSocleF08.FaussesTournees();
        plannings = new FauxSocleF08.FauxPlannings();
        horaires = new FauxSocleF08.FauxHoraires();
        service = new PlanificationService(collectes, equipes, new FauxSocleF08.FauxReferentiel(), tournees, plannings,
                horaires, (a, b) -> 0, PlanificateurRecherche.LIMITE_PAR_DEFAUT,
                Clock.fixed(JOUR.minusDays(11).atTime(14, 0).atZone(ZoneId.of("Europe/Paris")).toInstant(),
                        ZoneId.of("Europe/Paris")));
    }

    @Test
    void neRetientQueLesCollectesAPlanifierDuJourEtLesEquipesDisponibles() {
        Planification planning = service.planifier(JOUR, MethodePlanification.RECHERCHE);

        assertThat(planning.id()).isNotNull();
        assertThat(planning.statut()).isEqualTo(StatutPlanification.PROPOSE);
        assertThat(planning.resultat().nombrePlanifiees()).isEqualTo(2);
        assertThat(planning.resultat().nonPlanifiees()).isEmpty();
        planning.resultat().passages().forEach(p -> assertThat(p.equipeId()).isEqualTo(1L)); // l'équipe 2 est indisponible
        assertThat(planning.dateCalcul()).isEqualTo(JOUR.minusDays(11).atTime(14, 0));
    }

    @Test
    void laMethodeSimpleEstEnregistreeAvecSaMethode() {
        Planification planning = service.planifier(JOUR, MethodePlanification.GLOUTON);

        assertThat(planning.methode()).isEqualTo(MethodePlanification.GLOUTON);
        assertThat(planning.resultat().nombrePlanifiees()).isEqualTo(1);
        assertThat(planning.resultat().nonPlanifiees())
                .containsExactly(new CollecteNonPlanifiee(2L, RaisonNonPlanification.CONFLIT));
    }

    @Test
    void laComparaisonDonneLesDeuxMethodesSansRienEnregistrer() {
        ComparaisonPlanification comparaison = service.comparer(JOUR);

        assertThat(comparaison.glouton().resultat().nombrePlanifiees()).isEqualTo(1);
        assertThat(comparaison.recherche().resultat().nombrePlanifiees()).isEqualTo(2);
        assertThat(plannings.parId.isEmpty()).isTrue();
    }

    @Test
    void lesHorairesDeLEquipeSontPrisEnCompte() {
        horaires.parEquipe.put(1L, new HoraireEquipe(LocalTime.of(13, 0), LocalTime.of(17, 0)));

        Planification planning = service.planifier(JOUR, MethodePlanification.RECHERCHE);

        assertThat(planning.resultat().nombrePlanifiees()).isEqualTo(0);
        assertThat(planning.resultat().nonPlanifiees()).containsExactly(
                new CollecteNonPlanifiee(1L, RaisonNonPlanification.HORS_HORAIRES_EQUIPES),
                new CollecteNonPlanifiee(2L, RaisonNonPlanification.HORS_HORAIRES_EQUIPES));
    }

    @Test
    void validerCreeUneTourneeParEquipeEtPlanifieLesCollectes() {
        Planification planning = service.planifier(JOUR, MethodePlanification.RECHERCHE);

        Planification valide = service.changerStatut(planning.id(), StatutPlanification.VALIDE);

        assertThat(valide.statut()).isEqualTo(StatutPlanification.VALIDE);
        assertThat(tournees.creees).hasSize(1);
        Tournee tournee = tournees.creees.get(0);
        assertThat(tournee.origine()).isEqualTo("F08");
        assertThat(tournee.equipeId()).isEqualTo(1L);
        assertThat(tournee.dateTournee()).isEqualTo(JOUR);
        assertThat(tournee.collectesOrdonnees()).containsExactly(2L, 1L); // B d'abord, comme dans la fiche
        assertThat(collectes.trouver(1L).statut()).isEqualTo(StatutCollecte.PLANIFIEE);
        assertThat(collectes.trouver(2L).statut()).isEqualTo(StatutCollecte.PLANIFIEE);
    }

    @Test
    void annulerNeChangeRienDansLeSocle() {
        Planification planning = service.planifier(JOUR, MethodePlanification.RECHERCHE);

        service.changerStatut(planning.id(), StatutPlanification.ANNULE);

        assertThat(tournees.creees).isEmpty();
        assertThat(collectes.trouver(1L).statut()).isEqualTo(StatutCollecte.A_PLANIFIER);
    }

    @Test
    void validerDeuxFoisDonneUnConflit() {
        Planification planning = service.planifier(JOUR, MethodePlanification.RECHERCHE);
        service.changerStatut(planning.id(), StatutPlanification.VALIDE);

        assertThatThrownBy(() -> service.changerStatut(planning.id(), StatutPlanification.VALIDE))
                .isInstanceOf(ConflitException.class);
    }

    @Test
    void siUneCollecteAChangeEntreTempsRienNEstModifie() {
        Planification planning = service.planifier(JOUR, MethodePlanification.RECHERCHE);
        collectes.changerStatut(1L, StatutCollecte.ANNULEE);

        assertThatThrownBy(() -> service.changerStatut(planning.id(), StatutPlanification.VALIDE))
                .isInstanceOf(ConflitException.class)
                .hasMessageContaining("COL-1");
        assertThat(tournees.creees).isEmpty();
        assertThat(collectes.trouver(2L).statut()).isEqualTo(StatutCollecte.A_PLANIFIER);
        assertThat(service.trouver(planning.id()).statut()).isEqualTo(StatutPlanification.PROPOSE);
    }

    @Test
    void unPlanningInconnuDonne404() {
        assertThatThrownBy(() -> service.trouver(99L)).isInstanceOf(RessourceIntrouvableException.class);
    }
}
