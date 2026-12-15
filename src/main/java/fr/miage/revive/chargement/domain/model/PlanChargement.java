package fr.miage.revive.chargement.domain.model;

import java.time.LocalDateTime;
import java.util.List;
import java.util.HashSet;

public record PlanChargement(
        Long id,
        LocalDateTime dateCreation,
        List<LigneChargement> lignes) {

    public PlanChargement {
        if (dateCreation == null || lignes == null) {
            throw new IllegalArgumentException("Plan invalide");
        }

        lignes = List.copyOf(lignes);

        var lots = new HashSet<Long>();
        for (var ligne : lignes) {
            if (!lots.add(ligne.lotId())) {
                throw new IllegalArgumentException("Lot duplique");
            }
        }
    }

    public long nombreVehiculesUtilises() {
        return lignes.stream()
                .filter(LigneChargement::estAffectee)
                .map(LigneChargement::vehiculeId)
                .distinct()
                .count();
    }

    public List<LigneChargement> lotsNonAffectes() {
        return lignes.stream()
                .filter(ligne -> !ligne.estAffectee())
                .toList();
    }
}
