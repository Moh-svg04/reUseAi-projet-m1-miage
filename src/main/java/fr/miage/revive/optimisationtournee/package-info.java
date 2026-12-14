/**
 * F06 — Optimisation d'une tournée multi-étapes (Heuristique + 2-opt).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/optimisations-tournee}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererCollectes, ConsulterReferentiel (coordonnées des collectes et du dépôt)</li>
 *   <li>GererTournees.creer (origine « F06 »)</li>
 * </ul>
 * Migrations réservées : {@code V106__f06_<nom>.sql}, puis {@code V106_1__…}, {@code V106_2__…}
 * Fiche : doc/features/v0.2.0-F06-optimisationtournee.md
 */
package fr.miage.revive.optimisationtournee;
