package fr.miage.revive.chargement.adapter.in.web;

import fr.miage.revive.chargement.domain.model.*;
import fr.miage.revive.socle.application.port.in.GererVehicules;

import java.time.LocalDateTime;
import java.util.List;
import java.util.Objects;

public record ChargementReponse(
        Long id,
        LocalDateTime dateCreation,
        long nombreVehiculesUtilises,
        List<LigneChargement> lignes,
        List<LigneChargement> lotsNonAffectes,
        List<Remplissage> remplissages,
        long contraintesRespectees) {

    public record Remplissage(
            Long vehiculeId,
            String nom,
            double poidsUtilise,
            double volumeUtilise,
            double capacitePoids,
            double capaciteVolume,
            double tauxPoids,
            double tauxVolume) {
    }

    public static ChargementReponse depuis(
            PlanChargement plan,
            GererVehicules vehicules) {

        var remplissages = plan.lignes().stream()
                .map(LigneChargement::vehiculeId)
                .filter(Objects::nonNull)
                .distinct()
                .map(id -> {
                    var v = vehicules.trouver(id);

                    double poids = plan.lignes().stream()
                            .filter(l -> id.equals(l.vehiculeId()))
                            .mapToDouble(LigneChargement::poidsKg)
                            .sum();

                    double volume = plan.lignes().stream()
                            .filter(l -> id.equals(l.vehiculeId()))
                            .mapToDouble(LigneChargement::volumeM3)
                            .sum();

                    return new Remplissage(
                            id, v.nom(), poids, volume,
                            v.capacite().poidsKg(),
                            v.capacite().volumeM3(),
                            100 * poids / v.capacite().poidsKg(),
                            100 * volume / v.capacite().volumeM3());
                })
                .toList();

        long contraintes = remplissages.stream()
                .mapToLong(r ->
                    (r.poidsUtilise() <= r.capacitePoids() ? 1 : 0)
                    + (r.volumeUtilise() <= r.capaciteVolume() ? 1 : 0))
                .sum();

        return new ChargementReponse(
                plan.id(),
                plan.dateCreation(),
                plan.nombreVehiculesUtilises(),
                plan.lignes(),
                plan.lotsNonAffectes(),
                remplissages,
                contraintes);
    }
}
