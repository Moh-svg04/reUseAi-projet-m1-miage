package fr.miage.revive.socle.application.service;

import static fr.miage.revive.socle.application.service.VerificationsReferences.exister;
import static fr.miage.revive.socle.application.service.VerificationsReferences.referenceLibre;

import fr.miage.revive.socle.application.port.in.GererTournees;
import fr.miage.revive.socle.application.port.out.CollecteRepository;
import fr.miage.revive.socle.application.port.out.EquipeRepository;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.application.port.out.TourneeRepository;
import fr.miage.revive.socle.application.port.out.VehiculeRepository;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.StatutTournee;
import fr.miage.revive.socle.domain.model.Tournee;
import java.util.List;

public class TourneeService implements GererTournees {

    private final TourneeRepository tournees;
    private final CollecteRepository collectes;
    private final VehiculeRepository vehicules;
    private final EquipeRepository equipes;
    private final ReferentielRepository referentiel;

    public TourneeService(TourneeRepository tournees, CollecteRepository collectes, VehiculeRepository vehicules,
            EquipeRepository equipes, ReferentielRepository referentiel) {
        this.tournees = tournees;
        this.collectes = collectes;
        this.vehicules = vehicules;
        this.equipes = equipes;
        this.referentiel = referentiel;
    }

    @Override
    public List<Tournee> lister() {
        return tournees.lister();
    }

    @Override
    public Tournee trouver(Long id) {
        return tournees.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Tournée", id));
    }

    @Override
    public Tournee creer(Tournee tournee) {
        exister(referentiel.depot(tournee.depotId()).isPresent(), "Dépôt", tournee.depotId());
        if (tournee.vehiculeId() != null) {
            exister(vehicules.trouver(tournee.vehiculeId()).isPresent(), "Véhicule", tournee.vehiculeId());
        }
        if (tournee.equipeId() != null) {
            exister(equipes.trouver(tournee.equipeId()).isPresent(), "Équipe", tournee.equipeId());
        }
        tournee.collectesOrdonnees().forEach(id -> exister(collectes.trouver(id).isPresent(), "Collecte", id));
        referenceLibre(tournees.referenceExiste(tournee.reference()), tournee.reference());
        return tournees.enregistrer(tournee);
    }

    @Override
    public Tournee changerStatut(Long id, StatutTournee statut) {
        return tournees.enregistrer(trouver(id).avecStatut(statut));
    }
}
