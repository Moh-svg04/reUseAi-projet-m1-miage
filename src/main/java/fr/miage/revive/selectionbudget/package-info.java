/**
 * F14 — Sélection des collectes sous contraintes de budget (Sac à dos 0/1 / PLNE).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/selections-budget}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererCollectes (coutEstimeEuros)</li>
 *   <li>GererLotsObjets (valeur = somme des valeurEstimeeEuros des lots de la collecte)</li>
 * </ul>
 * Migrations réservées : {@code V114__f14_<nom>.sql}, puis {@code V114_1__…}, {@code V114_2__…}
 * Fiche : doc/features/F14-selectionbudget.md
 */
package fr.miage.revive.selectionbudget;
