package fr.miage.revive.regroupement.domain.service;

import static org.junit.jupiter.api.Assertions.assertEquals;
import static org.junit.jupiter.api.Assertions.assertThrows;
import static org.junit.jupiter.api.Assertions.assertTrue;

import fr.miage.revive.regroupement.domain.model.ParametresDbscan;
import fr.miage.revive.regroupement.domain.model.ResultatRegroupement;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import org.junit.jupiter.api.Test;

class AlgorithmeDbscanTest {

    private final AlgorithmeDbscan algorithme = new AlgorithmeDbscan();

    @Test
    void regroupeLesCollectesProchesEtIsoleLesPointsEloignes() {
        Collecte chatelet = collecte(1L, "COL-01", 48.8584, 2.3470);
        Collecte hotelDeVille = collecte(2L, "COL-02", 48.8566, 2.3522); // ~0,43 km de Châtelet
        Collecte laDefense = collecte(3L, "COL-03", 48.8918, 2.2383);    // ~8,8 km (isolée)

        ResultatRegroupement resultat = algorithme.regrouper(
                List.of(chatelet, hotelDeVille, laDefense),
                ParametresDbscan.parDefaut()
        );

        assertEquals(1, resultat.groupes().size());
        assertEquals(1, resultat.groupes().get(0).numero());
        assertEquals(List.of(chatelet, hotelDeVille), resultat.groupes().get(0).collectes());
        assertEquals(List.of(laDefense), resultat.collectesIsolees());
    }

    @Test
    void etendUneZoneDeProcheEnProcheParDensite() {
        Collecte chatelet = collecte(1L, "COL-01", 48.8584, 2.3470);
        Collecte hotelDeVille = collecte(2L, "COL-02", 48.8566, 2.3522); // ~0,43 km de Châtelet
        Collecte bastille = collecte(3L, "COL-03", 48.8530, 2.3690);     // ~1,29 km d'Hôtel de Ville, > 1,5 km de Châtelet

        ResultatRegroupement resultat = algorithme.regrouper(
                List.of(chatelet, hotelDeVille, bastille),
                ParametresDbscan.parDefaut()
        );

        assertEquals(1, resultat.groupes().size());
        assertEquals(List.of(chatelet, hotelDeVille, bastille), resultat.groupes().get(0).collectes());
        assertTrue(resultat.collectesIsolees().isEmpty());
    }

    @Test
    void formePlusieursZonesDistinctes() {
        Collecte centre1 = collecte(1L, "COL-01", 48.8584, 2.3470);
        Collecte centre2 = collecte(2L, "COL-02", 48.8566, 2.3522);
        Collecte defense1 = collecte(3L, "COL-03", 48.8918, 2.2383);
        Collecte defense2 = collecte(4L, "COL-04", 48.8935, 2.2410);

        ResultatRegroupement resultat = algorithme.regrouper(
                List.of(centre1, centre2, defense1, defense2),
                ParametresDbscan.parDefaut()
        );

        assertEquals(2, resultat.groupes().size());
        assertTrue(resultat.collectesIsolees().isEmpty());
    }

    @Test
    void listeVideRenvoieResultatVide() {
        ResultatRegroupement resultat = algorithme.regrouper(List.of(), ParametresDbscan.parDefaut());

        assertTrue(resultat.groupes().isEmpty());
        assertTrue(resultat.collectesIsolees().isEmpty());
    }

    @Test
    void refuseDesParametresInvalides() {
        assertThrows(RuntimeException.class, () -> new ParametresDbscan(0, 2));
        assertThrows(RuntimeException.class, () -> new ParametresDbscan(-1.5, 2));
        assertThrows(RuntimeException.class, () -> new ParametresDbscan(1.5, 0));
    }

    private Collecte collecte(Long id, String reference, double latitude, double longitude) {
        Adresse adresse = new Adresse(
                "10 rue de Rivoli",
                "75001",
                "Paris",
                new Coordonnees(latitude, longitude),
                1L
        );
        Creneau creneau = new Creneau(LocalTime.of(9, 0), LocalTime.of(12, 0));
        return new Collecte(
                id,
                reference,
                1L,
                adresse,
                LocalDate.of(2026, 12, 1),
                creneau,
                30,
                15,
                StatutCollecte.A_PLANIFIER
        );
    }
}