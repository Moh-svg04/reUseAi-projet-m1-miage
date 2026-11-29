/**
 * F15 — Comparaison de plans selon leur impact environnemental (Front de Pareto).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/comparaisons-plans}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererTournees (plans candidats)</li>
 *   <li>GererVehicules (emissionCo2GKm)</li>
 *   <li>GererCollectes (coordonnées → distances)</li>
 * </ul>
 * Migrations réservées : {@code V115__f15_<nom>.sql}, puis {@code V115_1__…}, {@code V115_2__…}
 * Fiche : doc/features/F15-comparaisonplans.md
 */
package fr.miage.revive.comparaisonplans;
