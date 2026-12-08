package fr.miage.revive.optimisationtournee.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;
import fr.miage.revive.optimisationtournee.domain.model.Mesure;
import fr.miage.revive.optimisationtournee.domain.model.Trajet;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.List;
import java.util.Optional;
import java.util.concurrent.atomic.AtomicInteger;
import org.junit.jupiter.api.Test;

/** Décision 2 : par la route si possible, sinon à vol d'oiseau, trajet par trajet. */
class ConstructeurMatriceTest {

    private static final Coordonnees DEPOT = new Coordonnees(48.8566, 2.3522);
    private static final Coordonnees COLLECTE_1 = new Coordonnees(48.8700, 2.3522);
    private static final Coordonnees COLLECTE_2 = new Coordonnees(48.8566, 2.3800);
    private static final List<Coordonnees> POINTS = List.of(DEPOT, COLLECTE_1, COLLECTE_2);

    @Test
    void carteChargee_etToutesLesRoutesTrouvees_mesureRoute() {
        MatriceTrajets m = ConstructeurMatrice.construire(POINTS, true, (a, b) -> Optional.of(new Trajet(5, 12, false)));

        assertThat(m.mesure()).isEqualTo(Mesure.ROUTE);
        assertThat(m.km(0, 1)).isEqualTo(5);
        assertThat(m.minutes(1, 2)).isEqualTo(12);
        assertThat(m.nombreTrajets()).isEqualTo(6);
    }

    @Test
    void carteNonChargee_toutAVolDOiseau_etLaRouteNEstJamaisDemandee() {
        AtomicInteger appels = new AtomicInteger();

        MatriceTrajets m = ConstructeurMatrice.construire(POINTS, false, (a, b) -> {
            appels.incrementAndGet();
            return Optional.empty();
        });

        assertThat(m.mesure()).isEqualTo(Mesure.VOL_OISEAU);
        assertThat(m.nombreTrajetsVolOiseau()).isEqualTo(6);
        assertThat(appels).hasValue(0);
    }

    @Test
    void unSeulTrajetIntrouvable_seulCeTrajetEstAVolDOiseau_mesureMixte() {
        MatriceTrajets m = ConstructeurMatrice.construire(POINTS, true, (a, b) ->
                a.equals(COLLECTE_1) && b.equals(COLLECTE_2) ? Optional.empty() : Optional.of(new Trajet(5, 12, false)));

        assertThat(m.mesure()).isEqualTo(Mesure.MIXTE);
        assertThat(m.estVolOiseau(1, 2)).isTrue();
        assertThat(m.estVolOiseau(2, 1)).isFalse();
        assertThat(m.km(1, 2)).isCloseTo(COLLECTE_1.distanceKm(COLLECTE_2), within(1e-9));
    }

    @Test
    void volDOiseau_dureeA20KmParHeure() {
        Trajet trajet = ConstructeurMatrice.volOiseau(DEPOT, COLLECTE_1);

        assertThat(trajet.volOiseau()).isTrue();
        assertThat(trajet.minutes()).isCloseTo(trajet.km() / 20 * 60, within(1e-9));
    }
}
