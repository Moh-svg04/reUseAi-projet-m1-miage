package fr.miage.revive.chargement.application.service;

import fr.miage.revive.chargement.application.port.in.GererChargements;
import fr.miage.revive.chargement.application.port.out.ChargementRepository;
import fr.miage.revive.chargement.domain.algo.FirstFitDecreasing;
import fr.miage.revive.chargement.domain.model.PlanChargement;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.application.port.in.GererVehicules;

import java.util.List;
import java.util.HashSet;

public final class ChargementService implements GererChargements {

    private final ChargementRepository repository;
    private final GererLotsObjets lots;
    private final GererVehicules vehicules;
    private final FirstFitDecreasing algorithme;

    public ChargementService(
            ChargementRepository repository,
            GererLotsObjets lots,
            GererVehicules vehicules) {
        this.repository = repository;
        this.lots = lots;
        this.vehicules = vehicules;
        this.algorithme = new FirstFitDecreasing();
    }

    @Override
    public PlanChargement generer(
            List<Long> lotIds,
            List<Long> vehiculeIds) {

        verifierIds(lotIds);
        verifierIds(vehiculeIds);

        var lotsSelectionnes = lotIds.stream()
                .map(lots::trouver)
                .toList();

        var vehiculesSelectionnes = vehiculeIds.stream()
                .map(vehicules::trouver)
                .filter(v -> v.disponible())
                .toList();

        var plan = algorithme.calculer(
                lotsSelectionnes,
                vehiculesSelectionnes);

        return repository.sauvegarder(plan);
    }

    @Override
    public PlanChargement trouver(Long id) {
        return repository.trouver(id)
                .orElseThrow(() ->
                    new java.util.NoSuchElementException(
                        "Plan introuvable : " + id));
    }

    @Override
    public List<PlanChargement> lister() {
        return repository.lister();
    }

    private void verifierIds(List<Long> ids) {
        if (ids == null || ids.isEmpty()
                || ids.stream().anyMatch(
                    id -> id == null || id <= 0)
                || new HashSet<>(ids).size() != ids.size()) {
            throw new IllegalArgumentException(
                    "Identifiants invalides ou dupliques");
        }
    }
}
