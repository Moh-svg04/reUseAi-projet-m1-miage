package fr.miage.revive.prevision.domain.algo;

import fr.miage.revive.prevision.domain.model.MethodePrevision;
import fr.miage.revive.prevision.domain.model.SerieHebdomadaire;
import java.util.List;

/**
 * Stratégie de prévision (pattern Strategy) : la régression et la moyenne mobile implémentent ce même contrat,
 * ce qui permet de les évaluer avec le même code et d'en ajouter une troisième (Holt-Winters…) sans rien modifier d'autre.
 * <p>
 * Contrat commun (vérifié par PreviseurContratTest pour chaque implémentation) :
 * <ul>
 *   <li>renvoie exactement {@code horizon} valeurs : semaines n, n+1, … n+horizon-1 si la série a n semaines ;</li>
 *   <li>chaque valeur est finie et positive ou nulle ;</li>
 *   <li>{@code horizon} < 1 lève une DonneeInvalideException ;</li>
 *   <li>ne modifie pas la série reçue (elle est de toute façon immuable).</li>
 * </ul>
 */
public interface Previseur {

    List<Double> prevoir(SerieHebdomadaire historique, int horizon);

    MethodePrevision methode();
}
