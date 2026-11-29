/**
 * F04 — Calcul du plus court itinéraire entre deux lieux (Dijkstra / A*).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/itineraires}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>ConsulterReferentiel (dépôts)</li>
 *   <li>GererCollectes, GererAssociations (lieux à relier)</li>
 * </ul>
 * Migrations réservées : {@code V104__f04_<nom>.sql}, puis {@code V104_1__…}, {@code V104_2__…}
 * Fiche : doc/features/F04-itineraire.md
 */
package fr.miage.revive.itineraire;
