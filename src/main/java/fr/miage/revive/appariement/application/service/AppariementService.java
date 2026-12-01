package fr.miage.revive.appariement.application.service;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.appariement.application.port.in.ApparierLots;
import fr.miage.revive.appariement.application.port.out.AppariementRepository;
import fr.miage.revive.appariement.domain.algo.AlgorithmeAffectation;
import fr.miage.revive.appariement.domain.algo.Apparieur;
import fr.miage.revive.appariement.domain.model.Affectation;
import fr.miage.revive.appariement.domain.model.Appariement;
import fr.miage.revive.appariement.domain.model.BesoinCandidat;
import fr.miage.revive.appariement.domain.model.LotCandidat;
import fr.miage.revive.appariement.domain.model.ResultatAppariement;
import fr.miage.revive.appariement.domain.model.StatutAppariement;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererBesoins;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Association;
import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.time.Clock;
import java.time.LocalDate;
import java.time.LocalDateTime;
import java.util.List;
import java.util.Map;
import java.util.stream.Collectors;
import java.util.stream.Stream;

/**
 * F02 : lit le socle UNIQUEMENT par ses ports d'entrée, délègue le calcul au domaine ({@link Apparieur}),
 * puis enregistre le plan. À la validation, tous les lots sont vérifiés AVANT toute modification,
 * pour ne pas laisser un plan à moitié appliqué.
 */
public class AppariementService implements ApparierLots {

    private final GererLotsObjets lots;
    private final GererBesoins besoins;
    private final GererAssociations associations;
    private final GererCollectes collectes;
    private final AppariementRepository appariements;
    private final Apparieur apparieur;
    private final Clock horloge;

    /**
     * @param horloge donne « aujourd'hui » : l'heure réelle en production, une date fixe dans les tests
     *                (le critère de délai et l'exclusion des besoins expirés en dépendent).
     */
    public AppariementService(GererLotsObjets lots, GererBesoins besoins, GererAssociations associations,
            GererCollectes collectes, AppariementRepository appariements, AlgorithmeAffectation algorithme, Clock horloge) {
        this.lots = obligatoire(lots, "le port des lots");
        this.besoins = obligatoire(besoins, "le port des besoins");
        this.associations = obligatoire(associations, "le port des associations");
        this.collectes = obligatoire(collectes, "le port des collectes");
        this.appariements = obligatoire(appariements, "le dépôt des appariements");
        this.apparieur = new Apparieur(algorithme);
        this.horloge = obligatoire(horloge, "l'horloge");
    }

    @Override
    public Appariement calculer() {
        Map<Long, Coordonnees> positionsCollectes = collectes.lister(null).stream()
                .collect(Collectors.toMap(Collecte::id, c -> c.adresse().coordonnees()));
        Map<Long, Coordonnees> positionsAssociations = associations.lister().stream()
                .collect(Collectors.toMap(Association::id, a -> a.adresse().coordonnees()));
        List<LotCandidat> lotsEnStock = lots.lister(StatutLot.EN_STOCK).stream()
                .map(lot -> new LotCandidat(lot, positionsCollectes.get(lot.collecteId())))
                .toList();
        List<BesoinCandidat> besoinsOuverts = besoins.lister(StatutBesoin.OUVERT).stream()
                .map(besoin -> new BesoinCandidat(besoin, positionsAssociations.get(besoin.associationId())))
                .toList();

        ResultatAppariement resultat = apparieur.apparier(lotsEnStock, besoinsOuverts, LocalDate.now(horloge));
        return appariements.enregistrer(Appariement.propose(
                LocalDateTime.now(horloge), resultat.affectations(), resultat.lotsNonAttribues()));
    }

    @Override
    public List<Appariement> lister() {
        return appariements.lister();
    }

    @Override
    public Appariement trouver(Long id) {
        return appariements.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Appariement", id));
    }

    @Override
    public Appariement changerStatut(Long id, StatutAppariement statut) {
        Appariement plan = trouver(id);
        Appariement planModifie = plan.avecStatut(statut); // 409 si le plan est déjà validé ou annulé
        if (statut == StatutAppariement.VALIDE) {
            appliquer(plan);
        }
        return appariements.enregistrer(planModifie);
    }

    private void appliquer(Appariement plan) {
        List<LotObjet> lotsDuPlan = plan.affectations().stream().map(a -> lots.trouver(a.lotId())).toList();
        for (LotObjet lot : lotsDuPlan) {
            if (lot.statut() != StatutLot.EN_STOCK) {
                throw new ConflitException("le lot " + lot.reference() + " n'est plus en stock : recalculez un plan");
            }
        }
        lotsDuPlan.forEach(lot -> lots.changerStatut(lot.id(), StatutLot.AFFECTE));
        plan.affectations().forEach(a -> marquerSatisfaitSiCouvert(a.besoinId(), plan));
    }

    /** Un besoin est couvert quand la quantité reçue (plans déjà validés + ce plan) atteint la quantité demandée. */
    private void marquerSatisfaitSiCouvert(Long besoinId, Appariement planEnCoursDeValidation) {
        Besoin besoin = besoins.trouver(besoinId);
        Stream<Appariement> plansValides = appariements.lister().stream()
                .filter(p -> p.statut() == StatutAppariement.VALIDE);
        int quantiteRecue = Stream.concat(plansValides, Stream.of(planEnCoursDeValidation))
                .flatMap(p -> p.affectations().stream())
                .filter(a -> a.besoinId().equals(besoinId))
                .mapToInt(a -> lots.trouver(a.lotId()).quantite())
                .sum();
        if (quantiteRecue >= besoin.quantite()) {
            besoins.changerStatut(besoinId, StatutBesoin.SATISFAIT);
        }
    }
}
