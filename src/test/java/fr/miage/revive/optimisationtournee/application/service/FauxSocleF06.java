package fr.miage.revive.optimisationtournee.application.service;

import fr.miage.revive.optimisationtournee.application.port.out.OptimisationTourneeRepository;
import fr.miage.revive.optimisationtournee.application.port.out.TrajetsRoutiers;
import fr.miage.revive.optimisationtournee.domain.model.OptimisationTournee;
import fr.miage.revive.optimisationtournee.domain.model.Trajet;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererTournees;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.Depot;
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

/** Faux adaptateurs en mémoire pour tester OptimisationTourneeService sans base, sans Spring et sans carte. */
final class FauxSocleF06 {

    static final LocalDate JOUR = LocalDate.of(2026, 12, 9);
    static final Coordonnees PARIS = new Coordonnees(48.8566, 2.3522);

    private FauxSocleF06() {
    }

    static Adresse adresse(Coordonnees position) {
        return new Adresse("1 rue de Rivoli", "75001", "Paris", position, 1L);
    }

    static Collecte collecte(long id, Coordonnees position, StatutCollecte statut) {
        return new Collecte(id, "COL-" + id, 1L, adresse(position), JOUR, new Creneau(LocalTime.of(9, 0), LocalTime.of(10, 0)),
                15, 0, statut);
    }

    static final class FaussesTournees implements GererTournees {
        final Map<Long, Tournee> parId = new LinkedHashMap<>();
        private long prochainId = 1;

        @Override
        public List<Tournee> lister() {
            return new ArrayList<>(parId.values());
        }

        @Override
        public Tournee trouver(Long id) {
            return Optional.ofNullable(parId.get(id)).orElseThrow(() -> new RessourceIntrouvableException("Tournée", id));
        }

        @Override
        public Tournee creer(Tournee t) {
            Tournee creee = new Tournee(prochainId++, t.reference(), t.dateTournee(), t.depotId(), t.vehiculeId(),
                    t.equipeId(), t.statut(), t.origine(), t.collectesOrdonnees());
            parId.put(creee.id(), creee);
            return creee;
        }

        @Override
        public Tournee changerStatut(Long id, StatutTournee statut) {
            Tournee modifiee = trouver(id).avecStatut(statut);
            parId.put(id, modifiee);
            return modifiee;
        }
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
            return lister(null);
        }

        @Override
        public Collecte trouver(Long id) {
            return Optional.ofNullable(parId.get(id)).orElseThrow(() -> new RessourceIntrouvableException("Collecte", id));
        }

        @Override
        public Collecte creer(Collecte collecte) {
            throw new UnsupportedOperationException("non utilisé par F06");
        }

        @Override
        public Collecte changerStatut(Long id, StatutCollecte statut) {
            throw new UnsupportedOperationException("non utilisé par F06");
        }
    }

    /** Un seul dépôt, d'id 1, à Paris. */
    static final class FauxReferentiel implements ConsulterReferentiel {
        static final Depot DEPOT = new Depot(1L, "DEP-01", "Dépôt central", adresse(PARIS));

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
            return List.of(DEPOT);
        }

        @Override
        public Depot depot(Long id) {
            if (!DEPOT.id().equals(id)) {
                throw new RessourceIntrouvableException("Dépôt", id);
            }
            return DEPOT;
        }
    }

    /** Carte non chargée : tout est estimé à vol d'oiseau, et la route n'est jamais demandée. */
    static final class CarteNonChargee implements TrajetsRoutiers {
        int appels;

        @Override
        public boolean carteChargee() {
            return false;
        }

        @Override
        public Optional<Trajet> entre(Coordonnees depart, Coordonnees arrivee) {
            appels++;
            return Optional.empty();
        }
    }

    static final class FauxHistorique implements OptimisationTourneeRepository {
        final Map<Long, OptimisationTournee> parId = new LinkedHashMap<>();
        private long prochainId = 1;

        @Override
        public OptimisationTournee enregistrer(OptimisationTournee o) {
            OptimisationTournee enregistree = new OptimisationTournee(prochainId++, o.tourneeOrigineId(),
                    o.tourneeOptimiseeId(), o.dateCalcul(), o.kmOrdreSaisi(), o.kmSaisiDeuxOpt(), o.kmVoisinDeuxOpt(),
                    o.methodeGagnante(), o.mesure(), o.trajetsVolOiseau(), o.trajetsTotal(), o.dureeConduiteMin(),
                    o.dureeServiceMin(), o.alerteDuree(), o.alerteDistance());
            parId.put(enregistree.id(), enregistree);
            return enregistree;
        }

        @Override
        public List<OptimisationTournee> lister() {
            return new ArrayList<>(parId.values());
        }

        @Override
        public Optional<OptimisationTournee> trouver(Long id) {
            return Optional.ofNullable(parId.get(id));
        }
    }
}
