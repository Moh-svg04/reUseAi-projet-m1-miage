/**
 * F03 — Regroupement géographique des collectes (DBSCAN).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/regroupements}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererCollectes (collectes A_PLANIFIER, adresse.coordonnees)</li>
 *   <li>Coordonnees.distanceKm (distance à vol d'oiseau)</li>
 * </ul>
 * Migrations réservées : {@code V103__f03_<nom>.sql}, puis {@code V103_1__…}, {@code V103_2__…}
 * Fiche : doc/features/F03-regroupement.md
 */
package fr.miage.revive.regroupement;
