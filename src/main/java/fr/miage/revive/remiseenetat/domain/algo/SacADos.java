package fr.miage.revive.remiseenetat.domain.algo;

import fr.miage.revive.remiseenetat.domain.model.LigneSelection;
import java.util.ArrayList;
import java.util.List;
import java.util.Collections;

public final class SacADos {

    public List<LigneSelection> optimiser(
            List<LigneSelection> candidats,
            int budget) {

        if (budget < 0) {
            throw new IllegalArgumentException("Budget negatif");
        }

        int n = candidats.size();
        long[][] dp = new long[n + 1][budget + 1];

        // TODO 1 : remplir la matrice de programmation dynamique.
           for (int i = 1; i <= n; i++) {
            LigneSelection candidat = candidats.get(i - 1);
            int cout = candidat.coutEuros();
            int valeur = candidat.valeurEuros();

    for (int b = 0; b <= budget; b++) {
        dp[i][b] = dp[i - 1][b];

        if (cout <= b) {
            dp[i][b] = Math.max(
                dp[i][b],
                valeur + dp[i - 1][b - cout]
            );
        }
    }
} 
        List<LigneSelection> selection = new ArrayList<>();
        int restant = budget;

        // TODO 2 : retrouver les lots selectionnes
        // en remontant dans la matrice.
        for (int i = n; i > 0; i--) {
    if (dp[i][restant] != dp[i - 1][restant]) {
        LigneSelection candidat = candidats.get(i - 1);
        selection.add(candidat);
        restant -= candidat.coutEuros();
    }
}

        Collections.reverse(selection);
        return List.copyOf(selection);
    }
}
