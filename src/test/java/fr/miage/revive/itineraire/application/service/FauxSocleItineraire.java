package fr.miage.revive.itineraire.application.service;

import fr.miage.revive.itineraire.application.port.out.ReseauRoutierRepository;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.Association;
import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.Zone;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.List;

/**
 * Faux adaptateurs en mémoire pour tester ItineraireService sans base ni Spring : les trois ports du socle lus
 * par F04 et le dépôt du réseau routier. Seules les méthodes utilisées sont simulées ; les autres signalent
 * un usage imprévu.
 */
final class FauxSocleItineraire {

    private final List<Depot> depots = new ArrayList<>();
    private final List<Collecte> collectes = new ArrayList<>();
    private final List<Association> associations = new ArrayList<>();
    private GrapheRoutier reseau = GrapheRoutier.vide();
    private int chargementsDuReseau;

    private static Adresse adresse(double latitude, double longitude) {
        return new Adresse("1 rue de test", "75000", "Paris", new Coordonnees(latitude, longitude), 1L);
    }

    FauxSocleItineraire depot(String reference, double latitude, double longitude) {
        depots.add(new Depot((long) depots.size() + 1, reference, "Dépôt " + reference, adresse(latitude, longitude)));
        return this;
    }

    FauxSocleItineraire collecte(String reference, double latitude, double longitude) {
        collectes.add(new Collecte((long) collectes.size() + 1, reference, 1L, adresse(latitude, longitude),
                LocalDate.of(2026, 12, 8), new Creneau(LocalTime.of(9, 0), LocalTime.of(10, 0)), 15, 20,
                StatutCollecte.A_PLANIFIER));
        return this;
    }

    FauxSocleItineraire association(String reference, double latitude, double longitude) {
        associations.add(new Association((long) associations.size() + 1, reference, "Association " + reference,
                adresse(latitude, longitude)));
        return this;
    }

    FauxSocleItineraire reseau(GrapheRoutier graphe) {
        this.reseau = graphe;
        return this;
    }

    int chargementsDuReseau() {
        return chargementsDuReseau;
    }

    ItineraireService service() {
        return new ItineraireService(referentiel(), gererCollectes(), gererAssociations(), depotReseau());
    }

    private ReseauRoutierRepository depotReseau() {
        return () -> {
            chargementsDuReseau++;
            return reseau;
        };
    }

    private ConsulterReferentiel referentiel() {
        return new ConsulterReferentiel() {
            @Override
            public List<CategorieObjet> categories() {
                throw new UnsupportedOperationException();
            }

            @Override
            public List<Zone> zones() {
                throw new UnsupportedOperationException();
            }

            @Override
            public List<Depot> depots() {
                return List.copyOf(depots);
            }

            @Override
            public Depot depot(Long id) {
                throw new UnsupportedOperationException();
            }
        };
    }

    private GererCollectes gererCollectes() {
        return new GererCollectes() {
            @Override
            public List<Collecte> lister(StatutCollecte statut) {
                return collectes.stream().filter(c -> statut == null || c.statut() == statut).toList();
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
        };
    }

    private GererAssociations gererAssociations() {
        return new GererAssociations() {
            @Override
            public List<Association> lister() {
                return List.copyOf(associations);
            }

            @Override
            public Association trouver(Long id) {
                throw new UnsupportedOperationException();
            }

            @Override
            public Association creer(Association association) {
                throw new UnsupportedOperationException();
            }
        };
    }
}
