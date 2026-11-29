package fr.miage.revive.socle.application.service;

import static fr.miage.revive.socle.application.service.VerificationsReferences.exister;
import static fr.miage.revive.socle.application.service.VerificationsReferences.referenceLibre;

import fr.miage.revive.socle.application.port.in.GererEquipes;
import fr.miage.revive.socle.application.port.out.EquipeRepository;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Equipe;
import java.util.List;

public class EquipeService implements GererEquipes {

    private final EquipeRepository equipes;
    private final ReferentielRepository referentiel;

    public EquipeService(EquipeRepository equipes, ReferentielRepository referentiel) {
        this.equipes = equipes;
        this.referentiel = referentiel;
    }

    @Override
    public List<Equipe> lister() {
        return equipes.lister();
    }

    @Override
    public Equipe trouver(Long id) {
        return equipes.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Équipe", id));
    }

    @Override
    public Equipe creer(Equipe equipe) {
        exister(referentiel.depot(equipe.depotId()).isPresent(), "Dépôt", equipe.depotId());
        referenceLibre(equipes.referenceExiste(equipe.reference()), equipe.reference());
        return equipes.enregistrer(equipe);
    }
}
