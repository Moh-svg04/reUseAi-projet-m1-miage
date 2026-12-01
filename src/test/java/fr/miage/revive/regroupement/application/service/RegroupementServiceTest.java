package fr.miage.revive.regroupement.application.service;

import static org.junit.jupiter.api.Assertions.assertEquals;

import fr.miage.revive.regroupement.domain.model.ParametresDbscan;
import fr.miage.revive.regroupement.domain.model.ResultatRegroupement;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.List;
import org.junit.jupiter.api.Test;

class RegroupementServiceTest {

    @Test
    void demandeUniquementLesCollectesAPlanifierEtLanceLeRegroupement() {
        Collecte c1 = collecte(1L, "COL-01", 48.8584, 2.3470);
        Collecte c2 = collecte(2L, "COL-02", 48.8566, 2.3522);
        FauxGererCollectes portCollectes = new FauxGererCollectes(List.of(c1, c2));
        RegroupementService service = new RegroupementService(portCollectes);

        ResultatRegroupement resultat = service.regrouperCollectesAPlanifier(ParametresDbscan.parDefaut());

        assertEquals(StatutCollecte.A_PLANIFIER, portCollectes.statutDemande);
        assertEquals(1, resultat.groupes().size());
        assertEquals(2, resultat.groupes().get(0).collectes().size());
    }

    private Collecte collecte(Long id, String reference, double latitude, double longitude) {
        Adresse adresse = new Adresse(
                "10 rue de Rivoli",
                "75001",
                "Paris",
                new Coordonnees(latitude, longitude),
                1L
        );
        return new Collecte(
                id,
                reference,
                1L,
                adresse,
                LocalDate.of(2026, 12, 1),
                new Creneau(LocalTime.of(9, 0), LocalTime.of(12, 0)),
                30,
                15,
                StatutCollecte.A_PLANIFIER
        );
    }

    private static class FauxGererCollectes implements GererCollectes {

        private final List<Collecte> donnees;
        private StatutCollecte statutDemande;

        FauxGererCollectes(List<Collecte> donnees) {
            this.donnees = donnees;
        }

        @Override
        public List<Collecte> lister(StatutCollecte statut) {
            this.statutDemande = statut;
            return donnees;
        }

        @Override
        public List<Collecte> listerParCampagne(Long campagneId) {
            throw new UnsupportedOperationException();
        }

        @Override
        public Collecte trouver(Long id) {
            throw new UnsupportedOperationException();
        }

        @Override
        public Collecte creer(Collecte collecte) {
            throw new UnsupportedOperationException();
        }

        @Override
        public Collecte changerStatut(Long id, StatutCollecte statut) {
            throw new UnsupportedOperationException();
        }
    }
}