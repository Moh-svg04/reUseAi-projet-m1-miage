package fr.miage.revive.socle.application.service;

import static fr.miage.revive.socle.application.service.VerificationsReferences.exister;
import static fr.miage.revive.socle.application.service.VerificationsReferences.referenceLibre;

import fr.miage.revive.socle.application.port.in.GererVehicules;
import fr.miage.revive.socle.application.port.out.ReferentielRepository;
import fr.miage.revive.socle.application.port.out.VehiculeRepository;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import fr.miage.revive.socle.domain.model.Vehicule;
import java.util.List;

public class VehiculeService implements GererVehicules {

    private final VehiculeRepository vehicules;
    private final ReferentielRepository referentiel;

    public VehiculeService(VehiculeRepository vehicules, ReferentielRepository referentiel) {
        this.vehicules = vehicules;
        this.referentiel = referentiel;
    }

    @Override
    public List<Vehicule> lister(boolean disponiblesSeulement) {
        return disponiblesSeulement ? vehicules.listerDisponibles() : vehicules.lister();
    }

    @Override
    public Vehicule trouver(Long id) {
        return vehicules.trouver(id).orElseThrow(() -> new RessourceIntrouvableException("Véhicule", id));
    }

    @Override
    public Vehicule creer(Vehicule vehicule) {
        exister(referentiel.depot(vehicule.depotId()).isPresent(), "Dépôt", vehicule.depotId());
        referenceLibre(vehicules.referenceExiste(vehicule.reference()), vehicule.reference());
        if (vehicules.immatriculationExiste(vehicule.immatriculation())) {
            throw new ConflitException("L'immatriculation « " + vehicule.immatriculation() + " » est déjà utilisée");
        }
        return vehicules.enregistrer(vehicule);
    }
}
