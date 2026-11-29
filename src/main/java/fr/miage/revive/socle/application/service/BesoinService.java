package fr.miage.revive.socle.application.service;

import static fr.miage.revive.socle.application.service.VerificationsReferences.exister;

import fr.miage.revive.socle.application.port.in.GererBesoins;
import fr.miage.revive.socle.application.port.out.AssociationRepository;
import fr.miage.revive.socle.application.port.out.BesoinRepository;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Besoin;
import fr.miage.revive.socle.domain.model.StatutBesoin;
import java.util.List;

public class BesoinService implements GererBesoins {

    private final BesoinRepository besoins;
    private final AssociationRepository associations;
    private final ReferentielRepository referentiel;

    public BesoinService(BesoinRepository besoins, AssociationRepository associations, ReferentielRepository referentiel) {
        this.besoins = besoins;
        this.associations = associations;
        this.referentiel = referentiel;
    }

    @Override
    public List<Besoin> lister(StatutBesoin statut) {
        return statut == null ? besoins.lister() : besoins.listerParStatut(statut);
    }

    @Override
    public List<Besoin> listerParAssociation(Long associationId) {
        exister(associations.trouver(associationId).isPresent(), "Association", associationId);
        return besoins.listerParAssociation(associationId);
    }

    @Override
    public Besoin trouver(Long id) {
        return besoins.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Besoin", id));
    }

    @Override
    public Besoin creer(Besoin besoin) {
        exister(associations.trouver(besoin.associationId()).isPresent(), "Association", besoin.associationId());
        exister(referentiel.categorieExiste(besoin.categorieId()), "Catégorie", besoin.categorieId());
        return besoins.enregistrer(besoin);
    }

    @Override
    public Besoin changerStatut(Long id, StatutBesoin statut) {
        return besoins.enregistrer(trouver(id).avecStatut(statut));
    }
}
