package fr.miage.revive.optimisationtournee.domain.algo;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;

import fr.miage.revive.optimisationtournee.domain.model.MatriceTrajets;
import fr.miage.revive.optimisationtournee.domain.model.MethodeDepart;
import fr.miage.revive.optimisationtournee.domain.model.ResultatOptimisation;
import java.util.Arrays;
import java.util.stream.IntStream;

/**
 * Décision 3 de la fiche : on améliore par 2-opt l'ordre saisi ET le plus proche voisin, puis on garde le plus
 * court. À égalité, on garde l'ordre saisi (le moins de changement pour l'équipe).
 */
public final class OptimiseurTournee {

    private OptimiseurTournee() {
    }

    public static ResultatOptimisation optimiser(MatriceTrajets m) {
        int[] saisi = IntStream.rangeClosed(1, m.nombreCollectes()).toArray();
        int[] saisiAmeliore = verifie(DeuxOpt.ameliorer(saisi, m), m);
        int[] voisinAmeliore = verifie(DeuxOpt.ameliorer(verifie(PlusProcheVoisin.construire(m), m), m), m);

        double kmSaisiDeuxOpt = LongueurCircuit.km(saisiAmeliore, m);
        double kmVoisinDeuxOpt = LongueurCircuit.km(voisinAmeliore, m);
        boolean voisinGagne = kmVoisinDeuxOpt < kmSaisiDeuxOpt - ResultatOptimisation.TOLERANCE_KM;
        int[] meilleur = voisinGagne ? voisinAmeliore : saisiAmeliore;

        return new ResultatOptimisation(Arrays.stream(meilleur).boxed().toList(), LongueurCircuit.km(saisi, m),
                kmSaisiDeuxOpt, kmVoisinDeuxOpt,
                voisinGagne ? MethodeDepart.PLUS_PROCHE_VOISIN : MethodeDepart.ORDRE_SAISI,
                LongueurCircuit.minutes(meilleur, m));
    }

    /** Filet de sécurité : un ordre doit contenir chaque collecte 1 à n exactement une fois. */
    private static int[] verifie(int[] ordre, MatriceTrajets m) {
        int n = m.nombreCollectes();
        exiger(ordre != null && ordre.length == n
                && Arrays.equals(Arrays.stream(ordre).sorted().toArray(), IntStream.rangeClosed(1, n).toArray()),
                "un ordre de visite doit contenir chaque collecte une seule fois");
        return ordre;
    }
}
