package fr.miage.revive.socle.application.service;

import fr.miage.revive.socle.application.port.out.CampagneRepository;
import fr.miage.revive.socle.application.port.out.CollecteRepository;
import fr.miage.revive.socle.application.port.out.EquipeRepository;
import fr.miage.revive.socle.application.port.out.LotObjetRepository;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.application.port.out.TourneeRepository;
import fr.miage.revive.socle.application.port.out.VehiculeRepository;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.Campagne;
import fr.miage.revive.socle.domain.model.CategorieObjet;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Depot;
import fr.miage.revive.socle.domain.model.Equipe;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.StatutLot;
import fr.miage.revive.socle.domain.model.Tournee;
import fr.miage.revive.socle.domain.model.Vehicule;
import fr.miage.revive.socle.domain.model.Zone;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;
import java.util.function.BiFunction;
import java.util.function.Function;

/**
 * Faux adaptateurs en mémoire branchés sur les ports de sortie : les services se testent sans Spring ni base.
 * Les features peuvent s'en inspirer pour leurs propres tests de services.
 */
final class FauxAdaptateurs {

    private FauxAdaptateurs() {
    }

    /** Stockage générique : attribue un id aux objets créés (id null), comme le ferait la base. */
    static class EnMemoire<T> {
        private final Map<Long, T> objets = new LinkedHashMap<>();
        private final Function<T, Long> id;
        private final BiFunction<T, Long, T> avecId;
        private long prochainId = 1;

        EnMemoire(Function<T, Long> id, BiFunction<T, Long, T> avecId) {
            this.id = id;
            this.avecId = avecId;
        }

        public List<T> lister() {
            return new ArrayList<>(objets.values());
        }

        public Optional<T> trouver(Long cle) {
            return Optional.ofNullable(objets.get(cle));
        }

        public T enregistrer(T objet) {
            T avecSonId = id.apply(objet) == null ? avecId.apply(objet, prochainId++) : objet;
            objets.put(id.apply(avecSonId), avecSonId);
            return avecSonId;
        }

        List<T> filtrer(java.util.function.Predicate<T> critere) {
            return objets.values().stream().filter(critere).toList();
        }
    }

    static class FauxReferentiel implements ReferentielRepository {
        static final Long CATEGORIE = 1L;
        static final Long ZONE = 1L;
        static final Long DEPOT = 1L;

        @Override
        public List<CategorieObjet> categories() {
            return List.of(new CategorieObjet(CATEGORIE, "MOBILIER", "Mobilier"));
        }

        @Override
        public List<Zone> zones() {
            return List.of(new Zone(ZONE, "PARIS_NORD", "Paris Nord"));
        }

        @Override
        public List<Depot> depots() {
            return List.of(new Depot(DEPOT, "DEP-1", "Dépôt", new Adresse("1 rue", "75019", "Paris", new Coordonnees(48.88, 2.37), ZONE)));
        }

        @Override
        public Optional<Depot> depot(Long id) {
            return depots().stream().filter(d -> d.id().equals(id)).findFirst();
        }

        @Override
        public boolean categorieExiste(Long id) {
            return CATEGORIE.equals(id);
        }

        @Override
        public boolean zoneExiste(Long id) {
            return ZONE.equals(id);
        }
    }

    static class FaussesCampagnes extends EnMemoire<Campagne> implements CampagneRepository {
        FaussesCampagnes() {
            super(Campagne::id, (c, id) -> new Campagne(id, c.reference(), c.nom(), c.dateDebut(), c.dateFin(), c.statut()));
        }

        @Override
        public boolean referenceExiste(String reference) {
            return !filtrer(c -> c.reference().equals(reference)).isEmpty();
        }
    }

    static class FaussesCollectes extends EnMemoire<Collecte> implements CollecteRepository {
        FaussesCollectes() {
            super(Collecte::id, (c, id) -> new Collecte(id, c.reference(), c.campagneId(), c.adresse(), c.dateCollecte(), c.creneau(),
                    c.dureeServiceMin(), c.coutEstimeEuros(), c.statut()));
        }

        @Override
        public List<Collecte> listerParStatut(StatutCollecte statut) {
            return filtrer(c -> c.statut() == statut);
        }

        @Override
        public List<Collecte> listerParCampagne(Long campagneId) {
            return filtrer(c -> c.campagneId().equals(campagneId));
        }

        @Override
        public boolean referenceExiste(String reference) {
            return !filtrer(c -> c.reference().equals(reference)).isEmpty();
        }
    }

    static class FauxLots extends EnMemoire<LotObjet> implements LotObjetRepository {
        FauxLots() {
            super(LotObjet::id, (l, id) -> new LotObjet(id, l.reference(), l.collecteId(), l.categorieId(), l.titre(), l.description(),
                    l.etat(), l.quantite(), l.poidsKg(), l.volumeM3(), l.valeurEstimeeEuros(), l.statut()));
        }

        @Override
        public List<LotObjet> listerParStatut(StatutLot statut) {
            return filtrer(l -> l.statut() == statut);
        }

        @Override
        public List<LotObjet> listerParCollecte(Long collecteId) {
            return filtrer(l -> l.collecteId().equals(collecteId));
        }

        @Override
        public boolean referenceExiste(String reference) {
            return !filtrer(l -> l.reference().equals(reference)).isEmpty();
        }
    }

    static class FauxVehicules extends EnMemoire<Vehicule> implements VehiculeRepository {
        FauxVehicules() {
            super(Vehicule::id, (v, id) -> new Vehicule(id, v.reference(), v.nom(), v.immatriculation(), v.capacite(),
                    v.emissionCo2GKm(), v.disponible(), v.depotId()));
        }

        @Override
        public List<Vehicule> listerDisponibles() {
            return filtrer(Vehicule::disponible);
        }

        @Override
        public boolean referenceExiste(String reference) {
            return !filtrer(v -> v.reference().equals(reference)).isEmpty();
        }

        @Override
        public boolean immatriculationExiste(String immatriculation) {
            return !filtrer(v -> v.immatriculation().equals(immatriculation)).isEmpty();
        }
    }

    static class FaussesEquipes extends EnMemoire<Equipe> implements EquipeRepository {
        FaussesEquipes() {
            super(Equipe::id, (e, id) -> new Equipe(id, e.reference(), e.nom(), e.effectif(), e.disponible(), e.depotId()));
        }

        @Override
        public boolean referenceExiste(String reference) {
            return !filtrer(e -> e.reference().equals(reference)).isEmpty();
        }
    }

    static class FaussesTournees extends EnMemoire<Tournee> implements TourneeRepository {
        FaussesTournees() {
            super(Tournee::id, (t, id) -> new Tournee(id, t.reference(), t.dateTournee(), t.depotId(), t.vehiculeId(), t.equipeId(),
                    t.statut(), t.origine(), t.collectesOrdonnees()));
        }

        @Override
        public boolean referenceExiste(String reference) {
            return !filtrer(t -> t.reference().equals(reference)).isEmpty();
        }
    }
}
