package fr.miage.revive.chargement.domain.algo;

import fr.miage.revive.chargement.domain.model.*;
import fr.miage.revive.socle.domain.model.*;

import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.time.LocalDateTime;

public final class FirstFitDecreasing {

    public PlanChargement calculer(
            List<LotObjet> lots,
            List<Vehicule> vehicules) {

        var lotsTries = lots.stream()
                .sorted(Comparator
                    .comparingDouble(LotObjet::poidsKg)
                    .reversed()
                    .thenComparing(LotObjet::id))
                .toList();

        var chargements = vehicules.stream()
                .filter(Vehicule::disponible)
                .sorted(Comparator.comparing(Vehicule::id))
                .map(ChargementVehicule::new)
                .toList();

        var lignes = new ArrayList<LigneChargement>();

        for (LotObjet lot : lotsTries) {
            Long vehiculeId = null;

            for (ChargementVehicule chargement : chargements) {
                if (chargement.peutCharger(lot)) {
                    chargement.charger(lot);
                    vehiculeId = chargement.vehiculeId();
                    break;
                }
            }

            lignes.add(new LigneChargement(
                    lot.id(),
                    vehiculeId,
                    lot.poidsKg(),
                    lot.volumeM3()
            ));
        }

        return new PlanChargement(
                null, LocalDateTime.now(), lignes);
    }
}
