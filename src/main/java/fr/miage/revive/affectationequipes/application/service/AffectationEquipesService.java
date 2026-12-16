package fr.miage.revive.affectationequipes.application.service;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.affectationequipes.application.port.in.AffecterCollectes;
import fr.miage.revive.affectationequipes.application.port.out.DistancesRoutieres;
import fr.miage.revive.affectationequipes.application.port.out.DonneesAffectation;
import fr.miage.revive.affectationequipes.domain.algo.MethodeAffectation;
import fr.miage.revive.affectationequipes.domain.model.AffectationDuJour;
import fr.miage.revive.affectationequipes.domain.model.CollecteAAffecter;
import fr.miage.revive.affectationequipes.domain.model.EquipeCandidate;
import fr.miage.revive.affectationequipes.domain.model.JourAAffecter;
import fr.miage.revive.affectationequipes.domain.model.ModeleCout;
import fr.miage.revive.affectationequipes.domain.model.ProblemeAffectation;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererEquipes;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Equipe;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import java.time.LocalDate;
import java.util.Comparator;
import java.util.HashMap;
import java.util.List;
import java.util.Map;
import java.util.OptionalDouble;
import java.util.Set;
import java.util.TreeMap;
import java.util.stream.Collectors;

/**
 * Affectation des collectes d'un jour aux équipes :
 * <ol>
 *   <li>lire les collectes « à planifier » du jour et les équipes disponibles (ports du socle) ;</li>
 *   <li>lire leurs compétences et les capacités des équipes (tables de F07) ;</li>
 *   <li>calculer le coût de chaque couple (collecte, équipe) : distance routière depuis le dépôt de l'équipe,
 *       donnée par F04, et heures de travail selon l'effectif ({@link ModeleCout}) ;</li>
 *   <li>lancer la méthode choisie (flot de coût minimum ou glouton).</li>
 * </ol>
 * Si F04 ne sait pas calculer une distance (réseau non importé, lieu hors zone), elle est estimée à vol d'oiseau
 * × {@link #DETOUR_MOYEN}, et le résultat le signale.
 */
public class AffectationEquipesService implements AffecterCollectes {

    /** Une route parisienne est en moyenne 30 % plus longue que la ligne droite (mesuré avec F04 : 28 %). */
    public static final double DETOUR_MOYEN = 1.3;

    private final GererCollectes collectes;
    private final GererEquipes equipes;
    private final ConsulterReferentiel referentiel;
    private final DonneesAffectation donnees;
    private final DistancesRoutieres routes;

    public AffectationEquipesService(GererCollectes collectes, GererEquipes equipes, ConsulterReferentiel referentiel,
            DonneesAffectation donnees, DistancesRoutieres routes) {
        this.collectes = collectes;
        this.equipes = equipes;
        this.referentiel = referentiel;
        this.donnees = donnees;
        this.routes = routes;
    }

    @Override
    public List<JourAAffecter> jours() {
        Map<LocalDate, Long> parJour = collectes.lister(StatutCollecte.A_PLANIFIER).stream()
                .collect(Collectors.groupingBy(Collecte::dateCollecte, TreeMap::new, Collectors.counting()));
        return parJour.entrySet().stream().map(e -> new JourAAffecter(e.getKey(), e.getValue().intValue())).toList();
    }

    @Override
    public AffectationDuJour affecter(LocalDate jour, MethodeAffectation methode) {
        obligatoire(jour, "le jour");
        obligatoire(methode, "la méthode");
        Map<Long, Set<String>> competencesCollectes = donnees.competencesDesCollectes();
        Map<Long, Set<String>> competencesEquipes = donnees.competencesDesEquipes();
        Map<Long, Integer> capacites = donnees.capacitesDesEquipes();
        Map<Long, Coordonnees> depots = referentiel.depots().stream()
                .collect(Collectors.toMap(Depot::id, d -> d.adresse().coordonnees()));

        List<CollecteAAffecter> aAffecter = collectes.lister(StatutCollecte.A_PLANIFIER).stream()
                .filter(c -> jour.equals(c.dateCollecte()))
                .sorted(Comparator.comparing(Collecte::reference))
                .map(c -> new CollecteAAffecter(c.id(), c.reference(), c.adresse().rue(), c.adresse().coordonnees(),
                        competencesCollectes.getOrDefault(c.id(), Set.of()), c.dureeServiceMin()))
                .toList();
        List<Equipe> disponibles = equipes.lister().stream().filter(Equipe::disponible)
                .sorted(Comparator.comparing(Equipe::reference)).toList();
        List<EquipeCandidate> candidates = disponibles.stream()
                .map(e -> new EquipeCandidate(e.id(), e.reference(), e.nom(), e.effectif(),
                        capacites.getOrDefault(e.id(), CAPACITE_PAR_DEFAUT),
                        competencesEquipes.getOrDefault(e.id(), Set.of()), depots.get(e.depotId())))
                .toList();

        Map<String, Double> distances = new HashMap<>();
        Map<String, OptionalDouble> parTrajet = new HashMap<>(); // deux équipes du même dépôt : un seul calcul
        boolean estimee = false;
        double[][] couts = new double[aAffecter.size()][candidates.size()];
        for (int i = 0; i < aAffecter.size(); i++) {
            CollecteAAffecter c = aAffecter.get(i);
            for (int j = 0; j < candidates.size(); j++) {
                EquipeCandidate e = candidates.get(j);
                OptionalDouble route = parTrajet.computeIfAbsent(e.depot() + ">" + c.reference(),
                        cle -> routes.distanceKm(e.depot(), c.position()));
                double km = route.orElseGet(() -> e.depot().distanceKm(c.position()) * DETOUR_MOYEN);
                estimee |= route.isEmpty();
                distances.put(AffectationDuJour.cle(c, e), km);
                couts[i][j] = ModeleCout.cout(km, c.dureeServiceMin(), e.effectif());
            }
        }
        ProblemeAffectation probleme = new ProblemeAffectation(aAffecter, candidates, couts);
        return new AffectationDuJour(jour, methode.strategie().affecter(probleme), candidates, distances,
                donnees.libellesCompetences(), estimee);
    }
}
