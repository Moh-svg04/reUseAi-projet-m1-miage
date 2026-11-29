/**
 * F13 — Allocation équitable des objets rares (Flot de coût minimum + équité).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/allocations-equitables}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererLotsObjets</li>
 *   <li>GererBesoins (priorite 1 à 5)</li>
 *   <li>GererAssociations</li>
 * </ul>
 * Migrations réservées : {@code V113__f13_<nom>.sql}, puis {@code V113_1__…}, {@code V113_2__…}
 * Fiche : doc/features/F13-allocationequitable.md
 */
package fr.miage.revive.allocationequitable;
