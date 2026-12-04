/**
 * F08 — Planification des collectes avec créneaux horaires (Programmation par contraintes).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/planifications}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererCollectes (creneau, dureeServiceMin ; changerStatut → PLANIFIEE)</li>
 *   <li>GererEquipes</li>
 *   <li>GererTournees</li>
 * </ul>
 * Migrations réservées : {@code V108__f08_<nom>.sql}, puis {@code V108_1__…}, {@code V108_2__…}
 * Fiche : doc/features/v0.2.0-F08-planification.md
 */
package fr.miage.revive.planification;
