package fr.miage.revive.socle.application.service;

import static fr.miage.revive.socle.application.service.VerificationsReferences.exister;
import static fr.miage.revive.socle.application.service.VerificationsReferences.referenceLibre;

import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.out.AssociationRepository;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Association;
import java.util.List;

public class AssociationService implements GererAssociations {

    private final AssociationRepository associations;
    private final ReferentielRepository referentiel;

    public AssociationService(AssociationRepository associations, ReferentielRepository referentiel) {
        this.associations = associations;
        this.referentiel = referentiel;
    }

    @Override
    public List<Association> lister() {
        return associations.lister();
    }

    @Override
    public Association trouver(Long id) {
        return associations.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Association", id));
    }

    @Override
    public Association creer(Association association) {
        exister(referentiel.zoneExiste(association.adresse().zoneId()), "Zone", association.adresse().zoneId());
        referenceLibre(associations.referenceExiste(association.reference()), association.reference());
        return associations.enregistrer(association);
    }
}
