package fr.miage.revive.planification.domain.algo;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.assertThatThrownBy;

import fr.miage.revive.socle.domain.exception.DonneeInvalideException;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.Random;
import org.junit.jupiter.api.Test;

class TempsTrajetTest {

    private final TempsTrajet trajet = TempsTrajet.volDOiseau(TempsTrajet.VITESSE_PARIS_KMH);

    @Test
    void memeEndroitZeroMinute() {
        Coordonnees p = new Coordonnees(48.85, 2.35);
        assertThat(trajet.minutes(p, p)).isEqualTo(0);
    }

    @Test
    void arrondiALaMinuteSuperieure() {
        Coordonnees depart = new Coordonnees(48.85, 2.35);
        Coordonnees arrivee = new Coordonnees(48.86, 2.35); // environ 1,11 km, soit 3,3 min à 20 km/h
        assertThat(trajet.minutes(depart, arrivee)).isEqualTo(4);
    }

    @Test
    void uneVitesseNulleEstRefusee() {
        assertThatThrownBy(() -> TempsTrajet.volDOiseau(0)).isInstanceOf(DonneeInvalideException.class);
    }

    /** L'élagage de la recherche suppose qu'un détour n'est jamais plus court (inégalité triangulaire). */
    @Test
    void unDetourNestJamaisPlusCourt_surDesPointsTiresAuHasard() {
        Random hasard = new Random(8);
        for (int essai = 0; essai < 500; essai++) {
            Coordonnees a = point(hasard);
            Coordonnees b = point(hasard);
            Coordonnees c = point(hasard);
            assertThat(trajet.minutes(a, c)).isLessThanOrEqualTo(trajet.minutes(a, b) + trajet.minutes(b, c));
        }
    }

    private static Coordonnees point(Random hasard) {
        return new Coordonnees(48.81 + hasard.nextDouble() * 0.09, 2.25 + hasard.nextDouble() * 0.17);
    }
}
