package fr.miage.revive.prevision.application.service;

import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererBesoins;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.Association;
import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import fr.miage.revive.socle.domain.model.Zone;
import java.time.Clock;
import java.time.LocalDate;
import java.time.ZoneOffset;
import java.util.ArrayList;
import java.util.List;

/**
 * Faux socle en mémoire : fournit les trois ports d'entrée lus par F01, sans base ni Spring.
 * Seules les méthodes utilisées par PrevisionService sont simulées ; les autres signalent un usage imprévu.
 */
final class FauxSocle {

    static final Long NORD = 1L;
    static final Long EST = 2L;
    static final Long SUD = 3L;
    static final Long CENTRE = 4L; // aucune association : zone sans historique

    private final List<Association> associations = new ArrayList<>();
    private final List<Besoin> besoins = new ArrayList<>();
    private long prochainId = 1;

    /** Crée une association dans la zone et renvoie son identifiant. */
    Long association(Long zoneId) {
        Long id = prochainId++;
        associations.add(new Association(id, "ASSO-" + id, "Association " + id,
                new Adresse("1 rue", "75000", "Paris", new Coordonnees(48.85, 2.35), zoneId)));
        return id;
    }

    /** Ajoute un besoin ; le statut alterne pour vérifier que F01 utilise tous les besoins, quel que soit leur statut. */
    void besoin(Long associationId, Long categorieId, LocalDate date, int quantite) {
        StatutBesoin statut = besoins.size() % 2 == 0 ? StatutBesoin.SATISFAIT : StatutBesoin.OUVERT;
        besoins.add(new Besoin((long) besoins.size() + 1, associationId, categorieId, quantite, 3, date, null, statut));
    }

    /** Service dont « aujourd'hui » est loin après toutes les données des tests : aucune semaine n'est en cours. */
    PrevisionService service() {
        return service(LocalDate.of(2030, 1, 1));
    }

    /** Service dont « aujourd'hui » est la date indiquée (horloge figée : test reproductible). */
    PrevisionService service(LocalDate aujourdhui) {
        Clock horloge = Clock.fixed(aujourdhui.atStartOfDay().toInstant(ZoneOffset.UTC), ZoneOffset.UTC);
        return new PrevisionService(besoins(), associations(), referentiel(), horloge);
    }

    private GererBesoins besoins() {
        return new GererBesoins() {
            @Override
            public List<Besoin> lister(StatutBesoin statut) {
                return statut == null ? List.copyOf(besoins) : besoins.stream().filter(b -> b.statut() == statut).toList();
            }

            @Override
            public List<Besoin> listerParAssociation(Long associationId) {
                throw nonUtilise();
            }

            @Override
            public Besoin trouver(Long id) {
                throw nonUtilise();
            }

            @Override
            public Besoin creer(Besoin besoin) {
                throw nonUtilise();
            }

            @Override
            public Besoin changerStatut(Long id, StatutBesoin statut) {
                throw nonUtilise();
            }
        };
    }

    private GererAssociations associations() {
        return new GererAssociations() {
            @Override
            public List<Association> lister() {
                return List.copyOf(associations);
            }

            @Override
            public Association trouver(Long id) {
                throw nonUtilise();
            }

            @Override
            public Association creer(Association association) {
                throw nonUtilise();
            }
        };
    }

    private ConsulterReferentiel referentiel() {
        return new ConsulterReferentiel() {
            @Override
            public List<Zone> zones() {
                return List.of(new Zone(NORD, "PARIS_NORD", "Nord"), new Zone(EST, "PARIS_EST", "Est"),
                        new Zone(SUD, "PARIS_SUD", "Sud"), new Zone(CENTRE, "PARIS_CENTRE", "Centre"));
            }

            @Override
            public List<CategorieObjet> categories() {
                throw nonUtilise();
            }

            @Override
            public List<Depot> depots() {
                throw nonUtilise();
            }

            @Override
            public Depot depot(Long id) {
                throw nonUtilise();
            }
        };
    }

    private static UnsupportedOperationException nonUtilise() {
        return new UnsupportedOperationException("méthode du socle non utilisée par F01");
    }
}
