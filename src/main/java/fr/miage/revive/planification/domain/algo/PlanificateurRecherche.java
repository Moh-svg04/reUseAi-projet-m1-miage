package fr.miage.revive.planification.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.planification.domain.model.ResultatPlanification;
import java.time.Duration;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.HashSet;
import java.util.List;
import java.util.Optional;
import java.util.Set;

/**
 * Programmation par contraintes : recherche avec retour arrière.
 * <ol>
 *   <li>Pour chaque collecte restante, on compte ses possibilités : les couples (équipe, position dans la journée)
 *       où l'insérer garde la journée possible ({@link JourneeEquipe}).</li>
 *   <li>On choisit la collecte la plus contrainte (le moins de possibilités ; à égalité, la moins de marge dans
 *       son créneau). Si elle n'a aucune possibilité, elle est non planifiée sans autre essai.</li>
 *   <li>On essaie chacune de ses possibilités (la moins coûteuse en trajet d'abord), puis l'option
 *       « non planifiée », et on recommence avec les collectes restantes.</li>
 *   <li>Élagage : on garde le meilleur planning trouvé, en partant de celui du glouton. Une branche qui ne peut
 *       plus faire mieux, même en plaçant toutes les collectes restantes, est abandonnée.</li>
 *   <li>Limite de temps : passé ce délai, on rend le meilleur planning trouvé ({@code complete = false}).</li>
 * </ol>
 * « Meilleur » : d'abord le plus de collectes placées, puis le moins de trajet. Comme on part du glouton,
 * la recherche place toujours au moins autant de collectes que lui.
 * <p>
 * Complexité : un nœud coûte O(n² · (n + e)) (pour chaque collecte restante, jusqu'à n + e positions vérifiées
 * en O(n)) ; dans le pire cas l'arbre a O((n + e + 1)ⁿ) nœuds : exponentiel, d'où l'heuristique, l'élagage
 * et la limite de temps.
 */
public final class PlanificateurRecherche implements Planificateur {

    public static final Duration LIMITE_PAR_DEFAUT = Duration.ofSeconds(2);

    private final TempsTrajet trajet;
    private final Duration limite;

    public PlanificateurRecherche(TempsTrajet trajet, Duration limite) {
        this.trajet = obligatoire(trajet, "le temps de trajet");
        this.limite = obligatoire(limite, "la limite de temps");
        exiger(!limite.isNegative() && !limite.isZero(), "la limite de temps doit être strictement positive");
    }

    public PlanificateurRecherche(TempsTrajet trajet) {
        this(trajet, LIMITE_PAR_DEFAUT);
    }

    @Override
    public ResultatPlanification planifier(List<CollecteAPlanifier> collectes, List<EquipeDisponible> equipes) {
        List<EquipeDisponible> equipesTriees = equipes.stream().sorted(Assemblage.EQUIPES_PAR_ID).toList();
        List<CollecteAPlanifier> collectesTriees = collectes.stream().sorted(Assemblage.PAR_ID).toList();
        Recherche recherche = new Recherche(equipesTriees, collectesTriees,
                new PlanificateurGlouton(trajet).sequences(collectesTriees, equipesTriees));
        recherche.explorer();
        return Assemblage.resultat(equipesTriees, recherche.meilleur, collectesTriees, trajet,
                !recherche.interrompue, recherche.noeuds);
    }

    /** Une façon d'insérer une collecte : dans la journée de l'équipe {@code equipe}, à la position {@code position}. */
    private record Insertion(int equipe, int position, int trajetEquipeApres, int surcout) {
    }

    /** État de la recherche (un objet par appel, donc pas de partage entre deux calculs). */
    private final class Recherche {

        private final List<EquipeDisponible> equipes;
        private final List<CollecteAPlanifier> collectes;
        private final List<List<CollecteAPlanifier>> sequences = new ArrayList<>();
        private final int[] trajetEquipe;
        private final boolean[] traitee; // placée, ou laissée non planifiée dans la branche courante
        private final long echeance;
        private int nombrePlacees;
        private int trajetTotal;

        private List<List<CollecteAPlanifier>> meilleur;
        private int meilleurNombre;
        private int meilleurTrajet;
        private long noeuds;
        private boolean interrompue;

        Recherche(List<EquipeDisponible> equipes, List<CollecteAPlanifier> collectes,
                List<List<CollecteAPlanifier>> solutionGloutonne) {
            this.equipes = equipes;
            this.collectes = collectes;
            this.trajetEquipe = new int[equipes.size()];
            this.traitee = new boolean[collectes.size()];
            equipes.forEach(e -> sequences.add(new ArrayList<>()));
            this.echeance = System.nanoTime() + limite.toNanos();
            retenir(solutionGloutonne);
        }

        void explorer() {
            noeuds++;
            if ((noeuds & 0xFF) == 0 && System.nanoTime() > echeance) {
                interrompue = true;
            }
            if (interrompue) {
                return;
            }
            int restantes = 0;
            for (boolean t : traitee) {
                restantes += t ? 0 : 1;
            }
            // Élagage : même en plaçant toutes les restantes, on ne battrait pas le meilleur.
            // (Le trajet ne fait que grandir quand on insère : inégalité triangulaire.)
            if (nombrePlacees + restantes < meilleurNombre
                    || nombrePlacees + restantes == meilleurNombre && trajetTotal >= meilleurTrajet) {
                return;
            }
            if (restantes == 0) {
                retenirEtatCourant();
                return;
            }
            int choisie = -1;
            List<Insertion> possibilites = null;
            for (int i = 0; i < collectes.size(); i++) {
                if (traitee[i]) {
                    continue;
                }
                List<Insertion> options = insertions(collectes.get(i));
                if (choisie < 0 || options.size() < possibilites.size()
                        || options.size() == possibilites.size() && marge(i) < marge(choisie)) {
                    choisie = i;
                    possibilites = options;
                }
                if (options.isEmpty()) {
                    break; // aucune place possible : inutile de chercher plus contraint
                }
            }
            CollecteAPlanifier collecte = collectes.get(choisie);
            traitee[choisie] = true;
            possibilites.sort(Comparator.comparingInt(Insertion::surcout)
                    .thenComparingInt(Insertion::equipe).thenComparingInt(Insertion::position));
            for (Insertion insertion : possibilites) {
                List<CollecteAPlanifier> sequence = sequences.get(insertion.equipe());
                int trajetAvant = trajetEquipe[insertion.equipe()];
                sequence.add(insertion.position(), collecte);
                trajetEquipe[insertion.equipe()] = insertion.trajetEquipeApres();
                trajetTotal += insertion.surcout();
                nombrePlacees++;

                explorer();

                nombrePlacees--;
                trajetTotal -= insertion.surcout();
                trajetEquipe[insertion.equipe()] = trajetAvant;
                sequence.remove(insertion.position());
                if (interrompue) {
                    break;
                }
            }
            explorer(); // dernière branche : la collecte reste non planifiée
            traitee[choisie] = false;
        }

        /**
         * Toutes les insertions possibles d'une collecte. Deux équipes encore vides avec le même dépôt et les mêmes
         * horaires sont interchangeables : on n'essaie que la première (on évite d'explorer deux fois la même chose).
         */
        private List<Insertion> insertions(CollecteAPlanifier collecte) {
            List<Insertion> options = new ArrayList<>();
            Set<String> equipesVidesEssayees = new HashSet<>();
            for (int e = 0; e < equipes.size(); e++) {
                List<CollecteAPlanifier> sequence = sequences.get(e);
                if (sequence.isEmpty() && !equipesVidesEssayees.add(signature(equipes.get(e)))) {
                    continue;
                }
                for (int position = 0; position <= sequence.size(); position++) {
                    List<CollecteAPlanifier> essai = new ArrayList<>(sequence);
                    essai.add(position, collecte);
                    Optional<JourneeEquipe.Horaires> horaires = JourneeEquipe.calculer(equipes.get(e), essai, trajet);
                    if (horaires.isPresent()) {
                        int apres = horaires.get().trajetMin();
                        options.add(new Insertion(e, position, apres, apres - trajetEquipe[e]));
                    }
                }
            }
            return options;
        }

        private String signature(EquipeDisponible equipe) {
            return equipe.depot() + "|" + equipe.debut() + "|" + equipe.fin();
        }

        /** Marge du créneau : temps libre une fois le service fait. Moins de marge = plus contrainte. */
        private int marge(int indice) {
            CollecteAPlanifier c = collectes.get(indice);
            return c.fermetureMin() - c.ouvertureMin() - c.dureeServiceMin();
        }

        private void retenirEtatCourant() {
            if (nombrePlacees > meilleurNombre || nombrePlacees == meilleurNombre && trajetTotal < meilleurTrajet) {
                retenir(sequences);
            }
        }

        private void retenir(List<List<CollecteAPlanifier>> solution) {
            meilleur = new ArrayList<>();
            int nombre = 0;
            int total = 0;
            for (int e = 0; e < equipes.size(); e++) {
                List<CollecteAPlanifier> copie = List.copyOf(solution.get(e));
                meilleur.add(copie);
                nombre += copie.size();
                if (!copie.isEmpty()) {
                    total += JourneeEquipe.calculer(equipes.get(e), copie, trajet).orElseThrow().trajetMin();
                }
            }
            meilleurNombre = nombre;
            meilleurTrajet = total;
        }
    }
}
