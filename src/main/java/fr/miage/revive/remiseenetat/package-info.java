/**
 * F10 — Priorisation des objets à remettre en état (Sac à dos 0/1 (programmation dynamique)).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/remises-en-etat}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererLotsObjets (lots A_REPARER, valeurEstimeeEuros)</li>
 * </ul>
 * Migrations réservées : {@code V110__f10_<nom>.sql}, puis {@code V110_1__…}, {@code V110_2__…}
 * Fiche : doc/features/F10-remiseenetat.md
 */
package fr.miage.revive.remiseenetat;
