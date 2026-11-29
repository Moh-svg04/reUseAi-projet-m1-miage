package fr.miage.revive.socle.application.service;

import static fr.miage.revive.socle.application.service.VerificationsReferences.referenceLibre;

import fr.miage.revive.socle.application.port.in.GererCampagnes;
import fr.miage.revive.socle.application.port.out.CampagneRepository;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Campagne;
import java.util.List;

public class CampagneService implements GererCampagnes {

    private final CampagneRepository campagnes;

    public CampagneService(CampagneRepository campagnes) {
        this.campagnes = campagnes;
    }

    @Override
    public List<Campagne> lister() {
        return campagnes.lister();
    }

    @Override
    public Campagne trouver(Long id) {
        return campagnes.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Campagne", id));
    }

    @Override
    public Campagne creer(Campagne campagne) {
        referenceLibre(campagnes.referenceExiste(campagne.reference()), campagne.reference());
        return campagnes.enregistrer(campagne);
    }
}
