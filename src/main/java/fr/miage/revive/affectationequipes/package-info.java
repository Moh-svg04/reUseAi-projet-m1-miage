/**
 * F07 — Affectation des collectes aux équipes (Flot de coût minimum).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/affectations-equipes}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererCollectes</li>
 *   <li>GererEquipes (effectif, disponibilité, dépôt)</li>
 * </ul>
 * Migrations réservées : {@code V107__f07_<nom>.sql}, puis {@code V107_1__…}, {@code V107_2__…}
 * Fiche : doc/features/F07-affectationequipes.md
 */
package fr.miage.revive.affectationequipes;
