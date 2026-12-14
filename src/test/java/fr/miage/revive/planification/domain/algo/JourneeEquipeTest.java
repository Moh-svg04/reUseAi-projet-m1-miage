package fr.miage.revive.planification.domain.algo;

import static fr.miage.revive.planification.domain.algo.DonneesF08.SANS_TRAJET;
import static fr.miage.revive.planification.domain.algo.DonneesF08.collecte;
import static fr.miage.revive.planification.domain.algo.DonneesF08.equipe;
import static fr.miage.revive.planification.domain.algo.DonneesF08.h;
import static org.assertj.core.api.Assertions.assertThat;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.Passage;
import java.util.List;
import org.junit.jupiter.api.Test;

class JourneeEquipeTest {

    private static final TempsTrajet DIX_MINUTES = (a, b) -> 10;
    private final EquipeDisponible equipe = equipe(1, "08:00", "17:00");

    @Test
    void uneJourneeVideEstPossibleEtSansTrajet() {
        JourneeEquipe.Horaires horaires = JourneeEquipe.calculer(equipe, List.of(), DIX_MINUTES).orElseThrow();
        assertThat(horaires.trajetMin()).isEqualTo(0);
    }

    @Test
    void enAvanceOnAttendLOuvertureDuCreneau() {
        CollecteAPlanifier a = collecte(1, "A", "09:00", "11:00", 20);

        List<Passage> passages = JourneeEquipe.calculer(equipe, List.of(a), DIX_MINUTES).orElseThrow()
                .passages(equipe, List.of(a));

        assertThat(passages.get(0).arrivee()).isEqualTo(h("08:10"));
        assertThat(passages.get(0).debut()).isEqualTo(h("09:00"));
        assertThat(passages.get(0).fin()).isEqualTo(h("09:20"));
    }

    @Test
    void leTrajetEntreDeuxCollectesEtLeRetourSontComptes() {
        CollecteAPlanifier a = collecte(1, "A", "08:00", "12:00", 30);
        CollecteAPlanifier b = collecte(2, "B", "08:00", "12:00", 30);

        JourneeEquipe.Horaires horaires = JourneeEquipe.calculer(equipe, List.of(a, b), DIX_MINUTES).orElseThrow();
        List<Passage> passages = horaires.passages(equipe, List.of(a, b));

        // dépôt → A (10) ; A de 8h10 à 8h40 ; A → B (10) ; B de 8h50 à 9h20 ; B → dépôt (10)
        assertThat(passages.get(1).debut()).isEqualTo(h("08:50"));
        assertThat(passages.get(1).ordre()).isEqualTo(2);
        assertThat(horaires.trajetMin()).isEqualTo(30);
    }

    @Test
    void unServiceQuiDebordeDuCreneauRendLaJourneeImpossible() {
        CollecteAPlanifier a = collecte(1, "A", "09:00", "12:00", 60);
        CollecteAPlanifier b = collecte(2, "B", "09:00", "10:00", 60);

        assertThat(JourneeEquipe.possible(equipe, List.of(a, b), SANS_TRAJET)).isFalse();
        assertThat(JourneeEquipe.possible(equipe, List.of(b, a), SANS_TRAJET)).isTrue();
    }

    @Test
    void unServiceQuiFinitPileALaFermetureEstAccepte() {
        CollecteAPlanifier a = collecte(1, "A", "09:00", "10:00", 60);

        assertThat(JourneeEquipe.possible(equipe, List.of(a), SANS_TRAJET)).isTrue();
    }

    @Test
    void unRetourAuDepotApresLaFinDesHorairesRendLaJourneeImpossible() {
        EquipeDisponible matin = equipe(2, "08:00", "12:00");
        CollecteAPlanifier tardive = collecte(1, "A", "11:00", "12:00", 45); // finit à 11h45, retour à 11h55
        CollecteAPlanifier tropTardive = collecte(2, "B", "11:30", "12:30", 25); // finit à 11h55, retour à 12h05

        assertThat(JourneeEquipe.possible(matin, List.of(tardive), DIX_MINUTES)).isTrue();
        assertThat(JourneeEquipe.possible(matin, List.of(tropTardive), DIX_MINUTES)).isFalse();
    }
}
