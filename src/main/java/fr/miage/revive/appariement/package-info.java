/**
 * F02 — Correspondance entre objets disponibles et demandes (Algorithme hongrois).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/appariements}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererLotsObjets (lots EN_STOCK ; changerStatut → AFFECTE)</li>
 *   <li>GererBesoins (besoins OUVERT)</li>
 *   <li>GererAssociations (adresse → Coordonnees.distanceKm)</li>
 * </ul>
 * Migrations réservées : {@code V102__f02_<nom>.sql}, puis {@code V102_1__…}, {@code V102_2__…}
 * Fiche : doc/features/v0.1.0-F02-appariement.md
 */
package fr.miage.revive.appariement;
