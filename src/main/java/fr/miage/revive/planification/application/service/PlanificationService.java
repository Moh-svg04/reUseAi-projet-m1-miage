package fr.miage.revive.planification.application.service;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.planification.application.port.in.PlanifierCollectes;
import fr.miage.revive.planification.application.port.out.HorairesEquipes;
import fr.miage.revive.planification.application.port.out.PlanificationRepository;
import fr.miage.revive.planification.domain.algo.Planificateur;
import fr.miage.revive.planification.domain.algo.PlanificateurGlouton;
import fr.miage.revive.planification.domain.algo.PlanificateurRecherche;
import fr.miage.revive.planification.domain.algo.TempsTrajet;
import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.ComparaisonPlanification;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.HoraireEquipe;
import fr.miage.revive.planification.domain.model.MethodePlanification;
import fr.miage.revive.planification.domain.model.Passage;
import fr.miage.revive.planification.domain.model.Planification;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import fr.miage.revive.planification.domain.model.StatutPlanification;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererEquipes;
import fr.miage.revive.socle.application.port.in.GererTournees;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Equipe;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import java.time.Clock;
import java.time.Duration;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.Comparator;
import java.util.List;
import java.util.Map;
import java.util.TreeMap;
import java.util.stream.Collectors;

/**
 * F08 : lit le socle UNIQUEMENT par ses ports d'entrée, délègue le calcul au domaine, puis enregistre le planning.
 * À la validation, toutes les collectes sont vérifiées AVANT toute modification, pour ne pas laisser
 * un planning à moitié appliqué.
 */
public class PlanificationService implements PlanifierCollectes {

    /** Origine des tournées créées par F08 (champ « origine » des tournées du socle). */
    public static final String ORIGINE_F08 = "F08";

    private final GererCollectes collectes;
    private final GererEquipes equipes;
    private final ConsulterReferentiel referentiel;
    private final GererTournees tournees;
    private final PlanificationRepository plannings;
    private final HorairesEquipes horaires;
    private final TempsTrajet trajet;
    private final Duration limiteRecherche;
    private final Clock horloge;

    /**
     * @param trajet          temps de trajet entre deux positions (vol d'oiseau à 20 km/h en production)
     * @param limiteRecherche temps maximal laissé à la recherche avant de rendre le meilleur planning trouvé
     * @param horloge         donne la date du calcul : l'heure réelle en production, une date fixe dans les tests
     */
    public PlanificationService(GererCollectes collectes, GererEquipes equipes, ConsulterReferentiel referentiel,
            GererTournees tournees, PlanificationRepository plannings, HorairesEquipes horaires,
            TempsTrajet trajet, Duration limiteRecherche, Clock horloge) {
        this.collectes = obligatoire(collectes, "le port des collectes");
        this.equipes = obligatoire(equipes, "le port des équipes");
        this.referentiel = obligatoire(referentiel, "le port du référentiel");
        this.tournees = obligatoire(tournees, "le port des tournées");
        this.plannings = obligatoire(plannings, "le dépôt des plannings");
        this.horaires = obligatoire(horaires, "le dépôt des horaires");
        this.trajet = obligatoire(trajet, "le temps de trajet");
        this.limiteRecherche = obligatoire(limiteRecherche, "la limite de la recherche");
        this.horloge = obligatoire(horloge, "l'horloge");
    }

    @Override
    public Planification planifier(LocalDate jour, MethodePlanification methode) {
        return plannings.enregistrer(calculer(jour, obligatoire(methode, "la méthode")));
    }

    @Override
    public ComparaisonPlanification comparer(LocalDate jour) {
        return new ComparaisonPlanification(calculer(jour, MethodePlanification.GLOUTON),
                calculer(jour, MethodePlanification.RECHERCHE));
    }

    @Override
    public List<Planification> lister() {
        return plannings.lister();
    }

    @Override
    public Planification trouver(Long id) {
        return plannings.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Planification", id));
    }

    @Override
    public Planification changerStatut(Long id, StatutPlanification statut) {
        Planification planning = trouver(id);
        Planification modifie = planning.avecStatut(statut); // 409 si le planning est déjà validé ou annulé
        if (statut == StatutPlanification.VALIDE) {
            appliquer(planning);
        }
        return plannings.enregistrer(modifie);
    }

    private Planification calculer(LocalDate jour, MethodePlanification methode) {
        obligatoire(jour, "le jour");
        List<CollecteAPlanifier> duJour = collectes.lister(StatutCollecte.A_PLANIFIER).stream()
                .filter(c -> c.dateCollecte().equals(jour))
                .map(PlanificationService::versCollecteAPlanifier)
                .toList();
        List<EquipeDisponible> disponibles = equipes.lister().stream()
                .filter(Equipe::disponible)
                .map(this::versEquipeDisponible)
                .toList();
        long debut = System.nanoTime();
        ResultatPlanification resultat = planificateur(methode).planifier(duJour, disponibles);
        long dureeMs = Duration.ofNanos(System.nanoTime() - debut).toMillis();
        return Planification.propose(jour, LocalDateTime.now(horloge), methode, dureeMs, resultat);
    }

    private Planificateur planificateur(MethodePlanification methode) {
        return switch (methode) {
            case RECHERCHE -> new PlanificateurRecherche(trajet, limiteRecherche);
            case GLOUTON -> new PlanificateurGlouton(trajet);
        };
    }

    private static CollecteAPlanifier versCollecteAPlanifier(Collecte c) {
        return new CollecteAPlanifier(c.id(), c.reference(), c.adresse().coordonnees(),
                c.creneau().debut(), c.creneau().fin(), c.dureeServiceMin());
    }

    private EquipeDisponible versEquipeDisponible(Equipe equipe) {
        HoraireEquipe horaire = horaires.horaire(equipe.id()).orElse(HoraireEquipe.PAR_DEFAUT);
        return new EquipeDisponible(equipe.id(), equipe.reference(),
                referentiel.depot(equipe.depotId()).adresse().coordonnees(), horaire.debut(), horaire.fin());
    }

    /** Crée une tournée par équipe utilisée, puis passe les collectes placées à PLANIFIEE. */
    private void appliquer(Planification planning) {
        List<Passage> passages = planning.resultat().passages();
        for (Passage passage : passages) {
            Collecte collecte = collectes.trouver(passage.collecteId());
            if (collecte.statut() != StatutCollecte.A_PLANIFIER) {
                throw new ConflitException("la collecte " + collecte.reference()
                        + " n'est plus à planifier : recalculez un planning");
            }
        }
        Map<Long, List<Passage>> parEquipe = passages.stream()
                .collect(Collectors.groupingBy(Passage::equipeId, TreeMap::new, Collectors.toList()));
        parEquipe.forEach((equipeId, journee) -> {
            Equipe equipe = equipes.trouver(equipeId);
            List<Long> ordre = journee.stream()
                    .sorted(Comparator.comparingInt(Passage::ordre))
                    .map(Passage::collecteId)
                    .toList();
            tournees.creer(new Tournee(null, "F08-" + planning.id() + "-" + equipeId, planning.jour(),
                    equipe.depotId(), null, equipeId, StatutTournee.BROUILLON, ORIGINE_F08, ordre));
        });
        passages.forEach(p -> collectes.changerStatut(p.collecteId(), StatutCollecte.PLANIFIEE));
    }
}
