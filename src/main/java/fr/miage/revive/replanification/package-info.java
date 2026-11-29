/**
 * F11 — Replanification après un imprévu (Insertion au moindre surcoût).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/replanifications}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererTournees (tournée existante ; creer une nouvelle version, origine « F11 »)</li>
 *   <li>GererCollectes</li>
 * </ul>
 * Migrations réservées : {@code V111__f11_<nom>.sql}, puis {@code V111_1__…}, {@code V111_2__…}
 * Fiche : doc/features/F11-replanification.md
 */
package fr.miage.revive.replanification;
