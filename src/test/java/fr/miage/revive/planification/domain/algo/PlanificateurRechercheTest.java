package fr.miage.revive.planification.domain.algo;

import static fr.miage.revive.planification.domain.algo.DonneesF08.SANS_TRAJET;
import static fr.miage.revive.planification.domain.algo.DonneesF08.collecte;
import static fr.miage.revive.planification.domain.algo.DonneesF08.equipe;
import static fr.miage.revive.planification.domain.algo.DonneesF08.h;
import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.CollecteNonPlanifiee;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.RaisonNonPlanification;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.time.Duration;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;
import java.util.Random;
import org.junit.jupiter.api.Test;

class PlanificateurRechercheTest {

    private static final TempsTrajet VOL_D_OISEAU = TempsTrajet.volDOiseau(TempsTrajet.VITESSE_PARIS_KMH);
    private final List<EquipeDisponible> uneEquipe = List.of(equipe(1, "08:00", "17:00"));

    /** L'exemple de la fiche : B, la plus contrainte, est placée d'abord ; les deux collectes passent. */
    @Test
    void exempleDeLaFiche_deuxSurDeux() {
        CollecteAPlanifier a = collecte(1, "A", "09:00", "12:00", 60);
        CollecteAPlanifier b = collecte(2, "B", "09:00", "10:00", 60);

        ResultatPlanification resultat = new PlanificateurRecherche(SANS_TRAJET).planifier(List.of(a, b), uneEquipe);

        assertThat(resultat.nombrePlanifiees()).isEqualTo(2);
        assertThat(resultat.passages().get(0).collecteId()).isEqualTo(2L);
        assertThat(resultat.passages().get(0).debut()).isEqualTo(h("09:00"));
        assertThat(resultat.passages().get(1).collecteId()).isEqualTo(1L);
        assertThat(resultat.passages().get(1).debut()).isEqualTo(h("10:00"));
        assertThat(resultat.complete()).isTrue();
    }

    /** Placer une collecte peut en bloquer deux : la recherche sait la laisser de côté. */
    @Test
    void mieuxVautLaisserUneCollecteQueDEnPerdreDeux() {
        CollecteAPlanifier longue = collecte(1, "A", "09:00", "11:00", 120);
        CollecteAPlanifier courte1 = collecte(2, "B", "09:00", "10:00", 60);
        CollecteAPlanifier courte2 = collecte(3, "C", "10:00", "11:00", 60);

        ResultatPlanification resultat = new PlanificateurRecherche(SANS_TRAJET)
                .planifier(List.of(longue, courte1, courte2), uneEquipe);

        assertThat(resultat.nombrePlanifiees()).isEqualTo(2);
        assertThat(resultat.nonPlanifiees())
                .containsExactly(new CollecteNonPlanifiee(1L, RaisonNonPlanification.CONFLIT));
    }

    /** À nombre égal de collectes, on garde le planning qui roule le moins. */
    @Test
    void aNombreEgalOnPrendLeMoinsDeTrajet() {
        Coordonnees depot = new Coordonnees(48.85, 2.35);
        Coordonnees loin = new Coordonnees(48.85, 2.40);   // environ 3,7 km à l'est
        CollecteAPlanifier aLEst = collecte(1, "A", loin, "09:00", "12:00", 20);
        CollecteAPlanifier auDepot = collecte(2, "B", depot, "09:00", "12:00", 20);
        CollecteAPlanifier aLEst2 = collecte(3, "C", loin, "09:00", "12:00", 20);

        ResultatPlanification resultat = new PlanificateurRecherche(VOL_D_OISEAU)
                .planifier(List.of(aLEst, auDepot, aLEst2), List.of(equipe(1, depot, "08:00", "17:00")));

        // Les deux collectes à l'est doivent se suivre : un seul aller-retour.
        assertThat(resultat.nombrePlanifiees()).isEqualTo(3);
        assertThat(resultat.trajetTotalMin()).isEqualTo(2 * VOL_D_OISEAU.minutes(depot, loin));
    }

    @Test
    void lesRaisonsSontLesMemesQuePourLeGlouton() {
        CollecteAPlanifier tropCourte = collecte(1, "A", "09:00", "09:30", 45);
        CollecteAPlanifier tropTard = collecte(2, "B", "18:00", "19:00", 30);

        ResultatPlanification resultat = new PlanificateurRecherche(SANS_TRAJET)
                .planifier(List.of(tropCourte, tropTard), uneEquipe);

        assertThat(resultat.nonPlanifiees()).containsExactly(
                new CollecteNonPlanifiee(1L, RaisonNonPlanification.CRENEAU_TROP_COURT),
                new CollecteNonPlanifiee(2L, RaisonNonPlanification.HORS_HORAIRES_EQUIPES));
    }

    @Test
    void unJourSansCollecteDonneUnPlanningVide() {
        ResultatPlanification resultat = new PlanificateurRecherche(SANS_TRAJET).planifier(List.of(), uneEquipe);

        assertThat(resultat.passages()).isEmpty();
        assertThat(resultat.nonPlanifiees()).isEmpty();
        assertThat(resultat.complete()).isTrue();
    }

    @Test
    void uneLimiteDeTempsNulleEstRefusee() {
        assertThatThrownBy(() -> new PlanificateurRecherche(SANS_TRAJET, Duration.ZERO))
                .isInstanceOf(DonneeInvalideException.class);
    }

    /**
     * Propriété : sur 300 petits cas tirés au hasard, la recherche trouve exactement le meilleur score
     * (collectes placées, puis trajet) trouvé en essayant toutes les répartitions et tous les ordres,
     * et son planning respecte toutes les règles.
     */
    @Test
    void trouveToujoursLeMemeScoreQueLEssaiDeToutesLesCombinaisons() {
        Random hasard = new Random(2026);
        for (int essai = 0; essai < 300; essai++) {
            List<CollecteAPlanifier> collectes = collectesAuHasard(hasard, 1 + hasard.nextInt(5));
            List<EquipeDisponible> equipes = equipesAuHasard(hasard, 1 + hasard.nextInt(2));

            ResultatPlanification resultat = new PlanificateurRecherche(VOL_D_OISEAU).planifier(collectes, equipes);
            RechercheExhaustive.Score attendu = RechercheExhaustive.meilleurScore(collectes, equipes, VOL_D_OISEAU);

            VerificationPlanning.respecteLesRegles(resultat, collectes, equipes, VOL_D_OISEAU);
            assertThat(resultat.complete()).isTrue();
            assertThat(resultat.nombrePlanifiees()).isEqualTo(attendu.placees());
            assertThat(resultat.trajetTotalMin()).isEqualTo(attendu.trajet());
        }
    }

    /** Propriété : la recherche ne fait jamais moins bien que le glouton, même plus gros et plus chargé. */
    @Test
    void neFaitJamaisMoinsBienQueLeGlouton() {
        Random hasard = new Random(8);
        PlanificateurGlouton glouton = new PlanificateurGlouton(VOL_D_OISEAU);
        int strictementMieux = 0;
        for (int essai = 0; essai < 100; essai++) {
            List<CollecteAPlanifier> collectes = collectesAuHasard(hasard, 6 + hasard.nextInt(5));
            List<EquipeDisponible> equipes = equipesAuHasard(hasard, 1 + hasard.nextInt(3));

            ResultatPlanification recherche = new PlanificateurRecherche(VOL_D_OISEAU).planifier(collectes, equipes);
            ResultatPlanification simple = glouton.planifier(collectes, equipes);

            VerificationPlanning.respecteLesRegles(recherche, collectes, equipes, VOL_D_OISEAU);
            VerificationPlanning.respecteLesRegles(simple, collectes, equipes, VOL_D_OISEAU);
            assertThat(recherche.nombrePlanifiees()).isGreaterThanOrEqualTo(simple.nombrePlanifiees());
            if (recherche.nombrePlanifiees() > simple.nombrePlanifiees()) {
                strictementMieux++;
            }
        }
        assertThat(strictementMieux).isGreaterThan(0); // sinon ces cas ne testeraient rien d'intéressant
    }

    /** Avec une limite de temps minuscule sur un gros cas, on rend quand même un planning valable. */
    @Test
    void aLaLimiteDeTempsOnRendLeMeilleurPlanningTrouve() {
        Random hasard = new Random(42);
        List<CollecteAPlanifier> collectes = collectesAuHasard(hasard, 40);
        List<EquipeDisponible> equipes = equipesAuHasard(hasard, 4);

        ResultatPlanification resultat = new PlanificateurRecherche(VOL_D_OISEAU, Duration.ofMillis(1))
                .planifier(collectes, equipes);
        ResultatPlanification simple = new PlanificateurGlouton(VOL_D_OISEAU).planifier(collectes, equipes);

        assertThat(resultat.complete()).isFalse();
        VerificationPlanning.respecteLesRegles(resultat, collectes, equipes, VOL_D_OISEAU);
        assertThat(resultat.nombrePlanifiees()).isGreaterThanOrEqualTo(simple.nombrePlanifiees());
    }

    // ---------- tirages au hasard : des créneaux de 30 min à 3 h entre 8 h et 17 h, dans Paris ----------

    private static List<CollecteAPlanifier> collectesAuHasard(Random hasard, int nombre) {
        List<CollecteAPlanifier> collectes = new ArrayList<>();
        for (int i = 1; i <= nombre; i++) {
            int ouverture = 8 * 60 + 15 * hasard.nextInt(28);           // de 8 h à 14 h 45
            int longueur = 30 + 15 * hasard.nextInt(11);                 // de 30 min à 3 h
            int duree = 10 + 5 * hasard.nextInt(10);                     // de 10 à 55 min
            collectes.add(new CollecteAPlanifier((long) i, "C" + i, pointAuHasard(hasard),
                    LocalTime.of(ouverture / 60, ouverture % 60),
                    LocalTime.of((ouverture + longueur) / 60, (ouverture + longueur) % 60), duree));
        }
        return collectes;
    }

    private static List<EquipeDisponible> equipesAuHasard(Random hasard, int nombre) {
        List<EquipeDisponible> equipes = new ArrayList<>();
        for (int i = 1; i <= nombre; i++) {
            int debut = 8 + hasard.nextInt(2);
            int fin = 13 + hasard.nextInt(5);
            equipes.add(new EquipeDisponible((long) i, "EQ-" + i, pointAuHasard(hasard),
                    LocalTime.of(debut, 0), LocalTime.of(fin, 0)));
        }
        return equipes;
    }

    private static Coordonnees pointAuHasard(Random hasard) {
        return new Coordonnees(48.83 + hasard.nextDouble() * 0.06, 2.30 + hasard.nextDouble() * 0.10);
    }
}
