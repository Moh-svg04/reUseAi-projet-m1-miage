/**
 * F09 — Réapprovisionnement intelligent du stock (Politique à seuil).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/reapprovisionnements}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererLotsObjets (stock = lots EN_STOCK par catégorie)</li>
 *   <li>GererBesoins (demande ouverte)</li>
 * </ul>
 * Migrations réservées : {@code V109__f09_<nom>.sql}, puis {@code V109_1__…}, {@code V109_2__…}
 * Fiche : doc/features/F09-reapprovisionnement.md
 */
package fr.miage.revive.reapprovisionnement;
