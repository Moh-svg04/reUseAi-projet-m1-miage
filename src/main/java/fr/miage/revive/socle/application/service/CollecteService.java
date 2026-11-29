package fr.miage.revive.socle.application.service;

import static fr.miage.revive.socle.application.service.VerificationsReferences.exister;
import static fr.miage.revive.socle.application.service.VerificationsReferences.referenceLibre;

import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.application.port.out.CampagneRepository;
import fr.miage.revive.socle.application.port.out.CollecteRepository;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.StatutCollecte;
import java.util.List;

public class CollecteService implements GererCollectes {

    private final CollecteRepository collectes;
    private final CampagneRepository campagnes;
    private final ReferentielRepository referentiel;

    public CollecteService(CollecteRepository collectes, CampagneRepository campagnes, ReferentielRepository referentiel) {
        this.collectes = collectes;
        this.campagnes = campagnes;
        this.referentiel = referentiel;
    }

    @Override
    public List<Collecte> lister(StatutCollecte statut) {
        return statut == null ? collectes.lister() : collectes.listerParStatut(statut);
    }

    @Override
    public List<Collecte> listerParCampagne(Long campagneId) {
        return collectes.listerParCampagne(campagneId);
    }

    @Override
    public Collecte trouver(Long id) {
        return collectes.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Collecte", id));
    }

    @Override
    public Collecte creer(Collecte collecte) {
        exister(campagnes.trouver(collecte.campagneId()).isPresent(), "Campagne", collecte.campagneId());
        exister(referentiel.zoneExiste(collecte.adresse().zoneId()), "Zone", collecte.adresse().zoneId());
        referenceLibre(collectes.referenceExiste(collecte.reference()), collecte.reference());
        return collectes.enregistrer(collecte);
    }

    @Override
    public Collecte changerStatut(Long id, StatutCollecte statut) {
        return collectes.enregistrer(trouver(id).avecStatut(statut));
    }
}
