package fr.miage.revive.socle.domain.model;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import java.util.Random;
import org.junit.jupiter.api.Test;

class CoordonneesTest {

    private static final Coordonnees PARIS = new Coordonnees(48.8566, 2.3522);
    private static final Coordonnees LYON = new Coordonnees(45.7640, 4.8357);

    @Test
    void laDistanceParisLyonEstCelleAttendue() {
        // valeur de référence : environ 392 km à vol d'oiseau
        assertThat(PARIS.distanceKm(LYON)).isCloseTo(392.0, within(3.0));
    }

    @Test
    void laDistanceDUnPointASoiMemeEstNulle() {
        assertThat(PARIS.distanceKm(PARIS)).isCloseTo(0.0, within(1e-9));
    }

    @Test
    void laDistanceEstSymetriqueEtPositiveSurDesPointsAleatoires() {
        Random hasard = new Random(42); // graine fixe : un échec est reproductible
        for (int i = 0; i < 200; i++) {
            Coordonnees a = new Coordonnees(hasard.nextDouble() * 180 - 90, hasard.nextDouble() * 360 - 180);
            Coordonnees b = new Coordonnees(hasard.nextDouble() * 180 - 90, hasard.nextDouble() * 360 - 180);
            assertThat(a.distanceKm(b)).isCloseTo(b.distanceKm(a), within(1e-6));
            assertThat(a.distanceKm(b)).isBetween(0.0, Math.PI * 6371.0);
        }
    }

    @Test
    void uneLatitudeHorsBornesEstRefusee() {
        assertThatThrownBy(() -> new Coordonnees(91, 0)).isInstanceOf(DonneeInvalideException.class);
        assertThatThrownBy(() -> new Coordonnees(0, -181)).isInstanceOf(DonneeInvalideException.class);
    }
}
