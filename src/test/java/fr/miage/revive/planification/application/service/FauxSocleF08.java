package fr.miage.revive.planification.application.service;

import fr.miage.revive.planification.application.port.out.HorairesEquipes;
import fr.miage.revive.planification.application.port.out.PlanificationRepository;
import fr.miage.revive.planification.domain.model.HoraireEquipe;
import fr.miage.revive.planification.domain.model.Planification;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererEquipes;
import fr.miage.revive.socle.application.port.in.GererTournees;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Equipe;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import fr.miage.revive.socle.domain.model.Zone;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/** Faux adaptateurs en mémoire pour tester PlanificationService sans base ni Spring. Tout est au même endroit. */
final class FauxSocleF08 {

    static final Coordonnees PARIS = new Coordonnees(48.8566, 2.3522);
    static final LocalDate JOUR = LocalDate.of(2026, 12, 15);

    private FauxSocleF08() {
    }

    static Collecte collecte(long id, LocalDate jour, String debut, String fin, int dureeMin, StatutCollecte statut) {
        return new Collecte(id, "COL-" + id, 1L, new Adresse("1 rue de Rivoli", "75001", "Paris", PARIS, 1L), jour,
                new Creneau(LocalTime.parse(debut), LocalTime.parse(fin)), dureeMin, 20, statut);
    }

    static Equipe equipe(long id, boolean disponible) {
        return new Equipe(id, "EQ-0" + id, "Équipe " + id, 3, disponible, 1L);
    }

    static final class FaussesCollectes implements GererCollectes {
        final Map<Long, Collecte> parId = new LinkedHashMap<>();

        FaussesCollectes avec(Collecte... collectes) {
            for (Collecte c : collectes) {
                parId.put(c.id(), c);
            }
            return this;
        }

        @Override
        public List<Collecte> lister(StatutCollecte statut) {
            return parId.values().stream().filter(c -> statut == null || c.statut() == statut).toList();
        }

        @Override
        public List<Collecte> listerParCampagne(Long campagneId) {
            return List.copyOf(parId.values());
        }

        @Override
        public Collecte trouver(Long id) {
            return Optional.ofNullable(parId.get(id)).orElseThrow(() -> new RessourceIntrouvableException("Collecte", id));
        }

        @Override
        public Collecte creer(Collecte collecte) {
            throw new UnsupportedOperationException("non utilisé par F08");
        }

        @Override
        public Collecte changerStatut(Long id, StatutCollecte statut) {
            Collecte modifiee = trouver(id).avecStatut(statut);
            parId.put(id, modifiee);
            return modifiee;
        }
    }

    static final class FaussesEquipes implements GererEquipes {
        final Map<Long, Equipe> parId = new LinkedHashMap<>();

        FaussesEquipes avec(Equipe... equipes) {
            for (Equipe e : equipes) {
                parId.put(e.id(), e);
            }
            return this;
        }

        @Override
        public List<Equipe> lister() {
            return List.copyOf(parId.values());
        }

        @Override
        public Equipe trouver(Long id) {
            return Optional.ofNullable(parId.get(id)).orElseThrow(() -> new RessourceIntrouvableException("Équipe", id));
        }

        @Override
        public Equipe creer(Equipe equipe) {
            throw new UnsupportedOperationException("non utilisé par F08");
        }
    }

    /** Un seul dépôt (id 1), à Paris. */
    static final class FauxReferentiel implements ConsulterReferentiel {
        @Override
        public List<CategorieObjet> categories() {
            return List.of();
        }

        @Override
        public List<Zone> zones() {
            return List.of();
        }

        @Override
        public List<Depot> depots() {
            return List.of(depot(1L));
        }

        @Override
        public Depot depot(Long id) {
            return new Depot(id, "DEP-0" + id, "Dépôt", new Adresse("1 rue de Rivoli", "75001", "Paris", PARIS, 1L));
        }
    }

    static final class FaussesTournees implements GererTournees {
        final List<Tournee> creees = new ArrayList<>();

        @Override
        public List<Tournee> lister() {
            return List.copyOf(creees);
        }

        @Override
        public Tournee trouver(Long id) {
            throw new UnsupportedOperationException("non utilisé par F08");
        }

        @Override
        public Tournee creer(Tournee tournee) {
            creees.add(tournee);
            return tournee;
        }

        @Override
        public Tournee changerStatut(Long id, StatutTournee statut) {
            throw new UnsupportedOperationException("non utilisé par F08");
        }
    }

    static final class FauxPlannings implements PlanificationRepository {
        final Map<Long, Planification> parId = new LinkedHashMap<>();
        private long prochainId = 1;

        @Override
        public Planification enregistrer(Planification p) {
            Planification avecId = p.id() != null ? p
                    : new Planification(prochainId++, p.jour(), p.dateCalcul(), p.statut(), p.methode(), p.dureeCalculMs(), p.resultat());
            parId.put(avecId.id(), avecId);
            return avecId;
        }

        @Override
        public List<Planification> lister() {
            return List.copyOf(parId.values());
        }

        @Override
        public Optional<Planification> trouver(Long id) {
            return Optional.ofNullable(parId.get(id));
        }
    }

    static final class FauxHoraires implements HorairesEquipes {
        final Map<Long, HoraireEquipe> parEquipe = new LinkedHashMap<>();

        @Override
        public Optional<HoraireEquipe> horaire(Long equipeId) {
            return Optional.ofNullable(parEquipe.get(equipeId));
        }
    }
}
