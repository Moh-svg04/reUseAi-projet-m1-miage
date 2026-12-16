package fr.miage.revive.affectationequipes.application.service;

import static org.assertj.core.api.Assertions.assertThat;
import static org.assertj.core.api.Assertions.within;

import fr.miage.revive.affectationequipes.application.port.out.DistancesRoutieres;
import fr.miage.revive.affectationequipes.application.port.out.DonneesAffectation;
import fr.miage.revive.affectationequipes.domain.algo.MethodeAffectation;
import fr.miage.revive.affectationequipes.domain.model.AffectationDuJour;
import fr.miage.revive.affectationequipes.domain.model.EquipeCandidate;
import fr.miage.revive.affectationequipes.domain.model.LigneAffectation;
import fr.miage.revive.affectationequipes.domain.model.ModeleCout;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererEquipes;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Equipe;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.Zone;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.OptionalDouble;
import java.util.Set;
import org.junit.jupiter.api.Test;

/** Service F07 avec de faux adaptateurs : socle en mémoire, compétences en mémoire, distances fixées. */
class AffectationEquipesServiceTest {

    private static final LocalDate JOUR = LocalDate.of(2026, 12, 15);
    private static final Coordonnees DEPOT_NORD = new Coordonnees(48.889, 2.377);
    private static final Coordonnees DEPOT_SUD = new Coordonnees(48.8265, 2.356);

    private final List<Collecte> collectes = new ArrayList<>();
    private final List<Equipe> equipes = new ArrayList<>();
    private final Map<Long, Set<String>> competencesCollectes = new HashMap<>();
    private final Map<Long, Set<String>> competencesEquipes = new HashMap<>();
    private final Map<Long, Integer> capacites = new HashMap<>();
    private boolean f04Disponible = true;

    private void collecte(long id, String reference, LocalDate jour, StatutCollecte statut, String... competences) {
        collectes.add(new Collecte(id, reference, 1L, new Adresse("1 rue " + reference, "75019", "Paris",
                new Coordonnees(48.88, 2.37), 1L), jour, new Creneau(LocalTime.of(9, 0), LocalTime.of(10, 0)), 30, 20, statut));
        competencesCollectes.put(id, Set.of(competences));
    }

    private void equipe(long id, String reference, int effectif, boolean disponible, long depot, int capacite,
            String... competences) {
        equipes.add(new Equipe(id, reference, "Équipe " + reference, effectif, disponible, depot));
        competencesEquipes.put(id, Set.of(competences));
        capacites.put(id, capacite);
    }

    private AffectationEquipesService service() {
        GererCollectes gererCollectes = new GererCollectes() {
            public List<Collecte> lister(StatutCollecte statut) {
                return collectes.stream().filter(c -> statut == null || c.statut() == statut).toList();
            }
            public List<Collecte> listerParCampagne(Long campagneId) { throw new UnsupportedOperationException(); }
            public Collecte trouver(Long id) { throw new UnsupportedOperationException(); }
            public Collecte creer(Collecte collecte) { throw new UnsupportedOperationException(); }
            public Collecte changerStatut(Long id, StatutCollecte statut) { throw new UnsupportedOperationException(); }
        };
        GererEquipes gererEquipes = new GererEquipes() {
            public List<Equipe> lister() { return List.copyOf(equipes); }
            public Equipe trouver(Long id) { throw new UnsupportedOperationException(); }
            public Equipe creer(Equipe equipe) { throw new UnsupportedOperationException(); }
        };
        ConsulterReferentiel referentiel = new ConsulterReferentiel() {
            public List<CategorieObjet> categories() { throw new UnsupportedOperationException(); }
            public List<Zone> zones() { throw new UnsupportedOperationException(); }
            public List<Depot> depots() {
                return List.of(new Depot(1L, "DEP-NORD", "Dépôt Nord", new Adresse("a", "75019", "Paris", DEPOT_NORD, 1L)),
                        new Depot(2L, "DEP-SUD", "Dépôt Sud", new Adresse("b", "75013", "Paris", DEPOT_SUD, 2L)));
            }
            public Depot depot(Long id) { throw new UnsupportedOperationException(); }
        };
        DonneesAffectation donnees = new DonneesAffectation() {
            public Map<String, String> libellesCompetences() { return Map.of("LOURD", "Meubles lourds"); }
            public Map<Long, Set<String>> competencesDesEquipes() { return competencesEquipes; }
            public Map<Long, Set<String>> competencesDesCollectes() { return competencesCollectes; }
            public Map<Long, Integer> capacitesDesEquipes() { return capacites; }
        };
        // F04 « fictive » : 2 km depuis le dépôt Nord, 9 km depuis le dépôt Sud
        DistancesRoutieres routes = (depart, arrivee) -> f04Disponible
                ? OptionalDouble.of(depart.equals(DEPOT_NORD) ? 2.0 : 9.0) : OptionalDouble.empty();
        return new AffectationEquipesService(gererCollectes, gererEquipes, referentiel, donnees, routes);
    }

    @Test
    void neRetientQueLesCollectesAPlanifierDuJourEtLesEquipesDisponibles() {
        collecte(1, "COL-A", JOUR, StatutCollecte.A_PLANIFIER);
        collecte(2, "COL-B", JOUR.plusDays(1), StatutCollecte.A_PLANIFIER);
        collecte(3, "COL-C", JOUR, StatutCollecte.ANNULEE);
        equipe(10, "EQ-01", 3, true, 1, 5);
        equipe(11, "EQ-02", 2, false, 1, 5);

        AffectationDuJour a = service().affecter(JOUR, MethodeAffectation.FLOT);

        assertThat(a.resultat().lignes()).extracting(l -> ((LigneAffectation) l).collecte().reference())
                .containsExactly("COL-A");
        assertThat(a.equipes()).extracting(e -> ((EquipeCandidate) e).reference()).containsExactly("EQ-01");
    }

    @Test
    void leCoutUtiliseLaDistanceDeF04DepuisLeDepotDeLEquipe() {
        collecte(1, "COL-A", JOUR, StatutCollecte.A_PLANIFIER);
        equipe(10, "EQ-SUD", 2, true, 2, 5);

        AffectationDuJour a = service().affecter(JOUR, MethodeAffectation.FLOT);

        assertThat(a.resultat().lignes().get(0).coutEuros()).isCloseTo(ModeleCout.cout(9.0, 30, 2), within(1e-9));
        assertThat(a.distancesEstimees()).isFalse();
    }

    @Test
    void sansF04LaDistanceEstEstimeeEtLeResultatLeSignale() {
        collecte(1, "COL-A", JOUR, StatutCollecte.A_PLANIFIER);
        equipe(10, "EQ-01", 2, true, 1, 5);
        f04Disponible = false;

        AffectationDuJour a = service().affecter(JOUR, MethodeAffectation.FLOT);

        double attendu = DEPOT_NORD.distanceKm(new Coordonnees(48.88, 2.37)) * AffectationEquipesService.DETOUR_MOYEN;
        assertThat(a.distanceKm(a.resultat().lignes().get(0).collecte(), a.equipes().get(0))).isCloseTo(attendu, within(1e-9));
        assertThat(a.distancesEstimees()).isTrue();
    }

    @Test
    void lesCompetencesEtCapacitesDesTablesDeF07SontPrisesEnCompte() {
        collecte(1, "COL-A", JOUR, StatutCollecte.A_PLANIFIER);
        collecte(2, "COL-B", JOUR, StatutCollecte.A_PLANIFIER, "LOURD");
        equipe(10, "EQ-NORD", 3, true, 1, 1, "LOURD");
        equipe(11, "EQ-SUD", 3, true, 2, 1); // plus loin et aussi nombreuse : plus chère pour COL-A

        AffectationDuJour flot = service().affecter(JOUR, MethodeAffectation.FLOT);
        AffectationDuJour glouton = service().affecter(JOUR, MethodeAffectation.GLOUTON);

        assertThat(flot.resultat().nombreAffectees()).isEqualTo(2);
        assertThat(flot.resultat().lignes().get(1).equipe().orElseThrow().reference()).isEqualTo("EQ-NORD");
        assertThat(glouton.resultat().nombreAffectees()).isEqualTo(1);
    }

    @Test
    void uneEquipeSansCapaciteEnregistreeRecoitLaValeurParDefaut() {
        collecte(1, "COL-A", JOUR, StatutCollecte.A_PLANIFIER);
        equipes.add(new Equipe(10L, "EQ-01", "Équipe", 2, true, 1L));

        assertThat(service().affecter(JOUR, MethodeAffectation.FLOT).equipes().get(0).capacite())
                .isEqualTo(AffectationEquipesService.CAPACITE_PAR_DEFAUT);
    }

    @Test
    void lesJoursSontListesAvecLeurNombreDeCollectes() {
        collecte(1, "COL-A", JOUR, StatutCollecte.A_PLANIFIER);
        collecte(2, "COL-B", JOUR, StatutCollecte.A_PLANIFIER);
        collecte(3, "COL-C", JOUR.minusDays(7), StatutCollecte.A_PLANIFIER);

        var jours = service().jours();

        assertThat(jours).hasSize(2);
        assertThat(jours.get(0).jour()).isEqualTo(JOUR.minusDays(7));
        assertThat(jours.get(1).nombreCollectes()).isEqualTo(2);
    }

    @Test
    void unJourSansCollecteDonneUneAffectationVide() {
        equipe(10, "EQ-01", 2, true, 1, 5);

        assertThat(service().affecter(JOUR, MethodeAffectation.FLOT).resultat().lignes()).isEmpty();
    }
}
