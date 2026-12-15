package fr.miage.revive.appariement.application.service;

import fr.miage.revive.appariement.application.port.out.AppariementRepository;
import fr.miage.revive.appariement.domain.model.Appariement;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererBesoins;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Adresse;
import fr.miage.revive.socle.domain.model.Association;
import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.Creneau;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.time.LocalDate;
import java.time.LocalTime;
import java.util.ArrayList;
import java.util.LinkedHashMap;
import java.util.List;
import java.util.Map;
import java.util.Optional;

/**
 * Faux adaptateurs en mémoire pour tester AppariementService sans base ni Spring.
 * Toutes les collectes et associations sont au même endroit : seuls la priorité et le délai départagent.
 */
final class FauxSocleF02 {

    static final Coordonnees PARIS = new Coordonnees(48.8566, 2.3522);

    private FauxSocleF02() {
    }

    static Adresse adresse() {
        return new Adresse("1 rue de Rivoli", "75001", "Paris", PARIS, 1L);
    }

    static final class FauxLots implements GererLotsObjets {
        final Map<Long, LotObjet> parId = new LinkedHashMap<>();

        FauxLots avec(LotObjet... lots) {
            for (LotObjet lot : lots) {
                parId.put(lot.id(), lot);
            }
            return this;
        }

        @Override
        public List<LotObjet> lister(StatutLot statut) {
            return parId.values().stream().filter(l -> statut == null || l.statut() == statut).toList();
        }

        @Override
        public List<LotObjet> listerParCollecte(Long collecteId) {
            return parId.values().stream().filter(l -> l.collecteId().equals(collecteId)).toList();
        }

        @Override
        public LotObjet trouver(Long id) {
            return Optional.ofNullable(parId.get(id)).orElseThrow(() -> new RessourceIntrouvableException("Lot", id));
        }

        @Override
        public LotObjet creer(LotObjet lot) {
            throw new UnsupportedOperationException("non utilisé par F02");
        }

        @Override
        public LotObjet changerStatut(Long id, StatutLot statut) {
            LotObjet modifie = trouver(id).avecStatut(statut);
            parId.put(id, modifie);
            return modifie;
        }
    }

    static final class FauxBesoins implements GererBesoins {
        final Map<Long, Besoin> parId = new LinkedHashMap<>();

        FauxBesoins avec(Besoin... besoins) {
            for (Besoin besoin : besoins) {
                parId.put(besoin.id(), besoin);
            }
            return this;
        }

        @Override
        public List<Besoin> lister(StatutBesoin statut) {
            return parId.values().stream().filter(b -> statut == null || b.statut() == statut).toList();
        }

        @Override
        public List<Besoin> listerParAssociation(Long associationId) {
            return parId.values().stream().filter(b -> b.associationId().equals(associationId)).toList();
        }

        @Override
        public Besoin trouver(Long id) {
            return Optional.ofNullable(parId.get(id)).orElseThrow(() -> new RessourceIntrouvableException("Besoin", id));
        }

        @Override
        public Besoin creer(Besoin besoin) {
            throw new UnsupportedOperationException("non utilisé par F02");
        }

        @Override
        public Besoin changerStatut(Long id, StatutBesoin statut) {
            Besoin modifie = trouver(id).avecStatut(statut);
            parId.put(id, modifie);
            return modifie;
        }
    }

    /** Une association par identifiant demandé, toutes à Paris. */
    static final class FaussesAssociations implements GererAssociations {
        private final List<Long> ids;

        FaussesAssociations(List<Long> ids) {
            this.ids = ids;
        }

        @Override
        public List<Association> lister() {
            return ids.stream().map(id -> new Association(id, "ASSO-" + id, "Association " + id, adresse())).toList();
        }

        @Override
        public Association trouver(Long id) {
            return lister().stream().filter(a -> a.id().equals(id)).findFirst()
                    .orElseThrow(() -> new RessourceIntrouvableException("Association", id));
        }

        @Override
        public Association creer(Association association) {
            throw new UnsupportedOperationException("non utilisé par F02");
        }
    }

    /** Une collecte par identifiant demandé, toutes à Paris. */
    static final class FaussesCollectes implements GererCollectes {
        private final List<Long> ids;

        FaussesCollectes(List<Long> ids) {
            this.ids = ids;
        }

        @Override
        public List<Collecte> lister(StatutCollecte statut) {
            return ids.stream().map(id -> new Collecte(id, "COL-" + id, 1L, adresse(), LocalDate.of(2026, 12, 1),
                    new Creneau(LocalTime.of(9, 0), LocalTime.of(10, 0)), 20, 0, StatutCollecte.EFFECTUEE)).toList();
        }

        @Override
        public List<Collecte> listerParCampagne(Long campagneId) {
            return lister(null);
        }

        @Override
        public Collecte trouver(Long id) {
            return lister(null).stream().filter(c -> c.id().equals(id)).findFirst()
                    .orElseThrow(() -> new RessourceIntrouvableException("Collecte", id));
        }

        @Override
        public Collecte creer(Collecte collecte) {
            throw new UnsupportedOperationException("non utilisé par F02");
        }

        @Override
        public Collecte changerStatut(Long id, StatutCollecte statut) {
            throw new UnsupportedOperationException("non utilisé par F02");
        }
    }

    static final class FauxAppariements implements AppariementRepository {
        final Map<Long, Appariement> parId = new LinkedHashMap<>();
        private long prochainId = 1;

        @Override
        public Appariement enregistrer(Appariement appariement) {
            Long id = appariement.id() == null ? prochainId++ : appariement.id();
            Appariement enregistre = new Appariement(id, appariement.dateCalcul(), appariement.statut(),
                    appariement.affectations(), appariement.lotsNonAttribues());
            parId.put(id, enregistre);
            return enregistre;
        }

        @Override
        public List<Appariement> lister() {
            return new ArrayList<>(parId.values());
        }

        @Override
        public Optional<Appariement> trouver(Long id) {
            return Optional.ofNullable(parId.get(id));
        }
    }
}
