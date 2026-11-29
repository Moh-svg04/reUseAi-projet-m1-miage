/**
 * F05 — Répartition des objets dans les véhicules (First Fit Decreasing).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/chargements}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererLotsObjets (poidsKg, volumeM3 du lot entier)</li>
 *   <li>GererVehicules (véhicules disponibles, Capacite)</li>
 * </ul>
 * Migrations réservées : {@code V105__f05_<nom>.sql}, puis {@code V105_1__…}, {@code V105_2__…}
 * Fiche : doc/features/F05-chargement.md
 */
package fr.miage.revive.chargement;
