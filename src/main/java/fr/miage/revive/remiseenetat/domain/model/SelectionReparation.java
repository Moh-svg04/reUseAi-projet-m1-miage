package fr.miage.revive.remiseenetat.domain.model;

import java.time.LocalDateTime;
import java.util.List;
import java.util.HashSet;

public record SelectionReparation(
        Long id,
        int budgetEuros,
        LocalDateTime dateCreation,
        List<LigneSelection> lignes) {

    public SelectionReparation {
        if (budgetEuros < 0 || dateCreation == null || lignes == null) {
            throw new IllegalArgumentException("Selection invalide");
        }

        lignes = List.copyOf(lignes);

        var ids = new HashSet<Long>();
        long total = 0;

        for (var ligne : lignes) {
            if (!ids.add(ligne.lotId())) {
                throw new IllegalArgumentException("Lot duplique");
            }
            total += ligne.coutEuros();
        }

        if (total > budgetEuros) {
            throw new IllegalArgumentException("Budget depasse");
        }
    }

    public int coutTotal() {
        return lignes.stream()
                .mapToInt(LigneSelection::coutEuros).sum();
    }

    public long valeurTotale() {
        return lignes.stream()
                .mapToLong(LigneSelection::valeurEuros).sum();
    }

    public int budgetRestant() {
        return budgetEuros - coutTotal();
    }

    public int nombreLots() {
        return lignes.size();
    }
}
