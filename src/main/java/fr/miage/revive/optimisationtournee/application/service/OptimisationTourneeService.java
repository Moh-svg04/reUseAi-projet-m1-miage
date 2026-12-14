package fr.miage.revive.optimisationtournee.application.service;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.optimisationtournee.application.port.in.OptimiserTournees;
import fr.miage.revive.optimisationtournee.application.port.out.OptimisationTourneeRepository;
import fr.miage.revive.optimisationtournee.application.port.out.TrajetsRoutiers;
import fr.miage.revive.optimisationtournee.domain.algo.ConstructeurMatrice;
import fr.miage.revive.optimisationtournee.domain.algo.OptimiseurTournee;
import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;
import fr.miage.revive.optimisationtournee.domain.model.OptimisationTournee;
import fr.miage.revive.optimisationtournee.domain.model.ResultatOptimisation;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererTournees;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import java.time.Clock;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.Collections;
import java.util.Comparator;
import java.util.EnumSet;
import java.util.List;
import java.util.Random;
import java.util.Set;
import java.util.stream.Collectors;

/**
 * F06 : lit le socle UNIQUEMENT par ses ports d'entrée, mesure les trajets (route F04 ou vol d'oiseau),
 * délègue l'optimisation au domaine, puis crée la tournée optimisée, annule l'ancienne et garde l'historique.
 */
public class OptimisationTourneeService implements OptimiserTournees {

    public static final String ORIGINE_F06 = "F06";
    public static final String ORIGINE_EXEMPLE = "EXEMPLE F06";
    /** Seules ces tournées n'ont pas encore commencé : on peut encore les remplacer. */
    static final Set<StatutTournee> OPTIMISABLES = EnumSet.of(StatutTournee.BROUILLON, StatutTournee.VALIDEE);
    /** Données de test (choix de Camilia) : 3 tournées de 5 adresses, prises parmi les collectes à planifier. */
    static final int TOURNEES_EXEMPLE = 3;
    static final int ADRESSES_PAR_TOURNEE_EXEMPLE = 5;
    /** Une tournée d'une seule adresse n'aurait rien à optimiser : un reste plus petit est ignoré. */
    private static final int ADRESSES_MIN_EXEMPLE = 2;
    /** Graine fixe : les tournées d'exemple sont toujours mélangées de la même façon (démo reproductible). */
    static final long GRAINE_EXEMPLE = 6L;
    /** Taille de la colonne tournee.reference (V2). */
    private static final int LONGUEUR_REFERENCE = 30;
    private static final String PREFIXE_F06 = "F06-";

    private final GererTournees tournees;
    private final GererCollectes collectes;
    private final ConsulterReferentiel referentiel;
    private final OptimisationTourneeRepository optimisations;
    private final TrajetsRoutiers routes;
    private final Clock horloge;

    public OptimisationTourneeService(GererTournees tournees, GererCollectes collectes, ConsulterReferentiel referentiel,
            OptimisationTourneeRepository optimisations, TrajetsRoutiers routes, Clock horloge) {
        this.tournees = obligatoire(tournees, "le port des tournées");
        this.collectes = obligatoire(collectes, "le port des collectes");
        this.referentiel = obligatoire(referentiel, "le port du référentiel");
        this.optimisations = obligatoire(optimisations, "le dépôt des optimisations");
        this.routes = obligatoire(routes, "les trajets routiers");
        this.horloge = obligatoire(horloge, "l'horloge");
    }

    @Override
    public OptimisationTournee optimiser(Long tourneeId) {
        Tournee tournee = tournees.trouver(tourneeId);
        verifierOptimisable(tournee);

        List<Collecte> etapes = tournee.collectesOrdonnees().stream().map(collectes::trouver).toList();
        Depot depot = referentiel.depot(tournee.depotId());
        List<Coordonnees> points = new ArrayList<>();
        points.add(depot.adresse().coordonnees());
        etapes.forEach(c -> points.add(c.adresse().coordonnees()));

        MatriceTrajets matrice = ConstructeurMatrice.construire(points, routes.carteChargee(), routes::entre);
        ResultatOptimisation resultat = OptimiseurTournee.optimiser(matrice);

        List<Long> ordre = resultat.ordreOptimise().stream().map(point -> etapes.get(point - 1).id()).toList();
        Tournee optimisee = tournees.creer(new Tournee(null, referenceLibre(PREFIXE_F06 + sansPrefixe(tournee.reference())),
                tournee.dateTournee(), tournee.depotId(), tournee.vehiculeId(), tournee.equipeId(), tournee.statut(),
                ORIGINE_F06, ordre));
        tournees.changerStatut(tournee.id(), StatutTournee.ANNULEE);

        int dureeServiceMin = etapes.stream().mapToInt(Collecte::dureeServiceMin).sum();
        return optimisations.enregistrer(OptimisationTournee.calculee(tournee.id(), optimisee.id(),
                LocalDateTime.now(horloge), resultat, matrice, dureeServiceMin));
    }

    @Override
    public List<OptimisationTournee> lister() {
        return optimisations.lister();
    }

    @Override
    public OptimisationTournee trouver(Long id) {
        return optimisations.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Optimisation de tournée", id));
    }

    @Override
    public List<Tournee> creerTourneesExemple() {
        List<Collecte> aPlanifier = collectes.lister(StatutCollecte.A_PLANIFIER).stream()
                .sorted(Comparator.comparing(Collecte::id))
                .limit((long) TOURNEES_EXEMPLE * ADRESSES_PAR_TOURNEE_EXEMPLE)
                .toList();
        if (aPlanifier.size() < ADRESSES_MIN_EXEMPLE) {
            throw new ConflitException("il faut au moins 2 collectes à planifier pour créer une tournée d'exemple");
        }
        Depot depot = referentiel.depots().stream().min(Comparator.comparing(Depot::id))
                .orElseThrow(() -> new ConflitException("aucun dépôt : impossible de créer une tournée d'exemple"));

        List<Tournee> creees = new ArrayList<>();
        for (int debut = 0; debut < aPlanifier.size(); debut += ADRESSES_PAR_TOURNEE_EXEMPLE) {
            List<Collecte> groupe = new ArrayList<>(
                    aPlanifier.subList(debut, Math.min(debut + ADRESSES_PAR_TOURNEE_EXEMPLE, aPlanifier.size())));
            if (groupe.size() >= ADRESSES_MIN_EXEMPLE) {
                Collections.shuffle(groupe, new Random(GRAINE_EXEMPLE + creees.size()));
                creees.add(creerTourneeExemple(groupe, depot));
            }
        }
        return creees;
    }

    private Tournee creerTourneeExemple(List<Collecte> groupe, Depot depot) {
        LocalDate date = groupe.stream().map(Collecte::dateCollecte).min(Comparator.naturalOrder()).orElseThrow();
        return tournees.creer(new Tournee(null, referenceLibre("EXEMPLE-F06"), date, depot.id(), null, null,
                StatutTournee.BROUILLON, ORIGINE_EXEMPLE, groupe.stream().map(Collecte::id).toList()));
    }

    private static void verifierOptimisable(Tournee tournee) {
        if (!OPTIMISABLES.contains(tournee.statut())) {
            throw new ConflitException("la tournée " + tournee.reference() + " est " + tournee.statut()
                    + " : seules les tournées brouillon ou validées peuvent être optimisées");
        }
        if (tournee.collectesOrdonnees().size() <= 1) {
            throw new ConflitException("la tournée " + tournee.reference()
                    + " n'a qu'une adresse : rien à optimiser (un seul ordre possible)");
        }
    }

    /** Évite « F06-F06-… » quand on optimise une tournée déjà créée par F06. */
    private static String sansPrefixe(String reference) {
        String resultat = reference;
        while (resultat.startsWith(PREFIXE_F06)) {
            resultat = resultat.substring(PREFIXE_F06.length());
        }
        return resultat;
    }

    /** Référence unique (contrainte de la base) et pas plus longue que la colonne : base, base-2, base-3… */
    private String referenceLibre(String base) {
        Set<String> prises = tournees.lister().stream().map(Tournee::reference).collect(Collectors.toSet());
        String candidat = tronquer(base, LONGUEUR_REFERENCE);
        for (int k = 2; prises.contains(candidat); k++) {
            String suffixe = "-" + k;
            candidat = tronquer(base, LONGUEUR_REFERENCE - suffixe.length()) + suffixe;
        }
        return candidat;
    }

    private static String tronquer(String texte, int longueur) {
        return texte.length() <= longueur ? texte : texte.substring(0, longueur);
    }
}
