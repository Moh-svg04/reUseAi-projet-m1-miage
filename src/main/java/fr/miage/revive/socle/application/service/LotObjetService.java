package fr.miage.revive.socle.application.service;

import static fr.miage.revive.socle.application.service.VerificationsReferences.exister;
import static fr.miage.revive.socle.application.service.VerificationsReferences.referenceLibre;

import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.application.port.out.CollecteRepository;
import fr.miage.revive.socle.application.port.out.LotObjetRepository;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.LotObjet;
import fr.miage.revive.socle.domain.model.StatutLot;
import java.util.List;

public class LotObjetService implements GererLotsObjets {

    private final LotObjetRepository lots;
    private final CollecteRepository collectes;
    private final ReferentielRepository referentiel;

    public LotObjetService(LotObjetRepository lots, CollecteRepository collectes, ReferentielRepository referentiel) {
        this.lots = lots;
        this.collectes = collectes;
        this.referentiel = referentiel;
    }

    @Override
    public List<LotObjet> lister(StatutLot statut) {
        return statut == null ? lots.lister() : lots.listerParStatut(statut);
    }

    @Override
    public List<LotObjet> listerParCollecte(Long collecteId) {
        exister(collectes.trouver(collecteId).isPresent(), "Collecte", collecteId);
        return lots.listerParCollecte(collecteId);
    }

    @Override
    public LotObjet trouver(Long id) {
        return lots.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Lot d'objets", id));
    }

    @Override
    public LotObjet creer(LotObjet lot) {
        exister(collectes.trouver(lot.collecteId()).isPresent(), "Collecte", lot.collecteId());
        exister(referentiel.categorieExiste(lot.categorieId()), "Catégorie", lot.categorieId());
        referenceLibre(lots.referenceExiste(lot.reference()), lot.reference());
        return lots.enregistrer(lot);
    }

    @Override
    public LotObjet changerStatut(Long id, StatutLot statut) {
        return lots.enregistrer(trouver(id).avecStatut(statut));
    }
}
