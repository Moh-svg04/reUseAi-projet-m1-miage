/**
 * F01 — Prévision de la demande par zone (Régression / séries temporelles).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/previsions}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererBesoins (historique : date_besoin, catégorie, quantité)</li>
 *   <li>GererAssociations (zone de chaque association)</li>
 *   <li>ConsulterReferentiel (zones, catégories)</li>
 * </ul>
 * Migrations réservées : {@code V101__f01_<nom>.sql}, puis {@code V101_1__…}, {@code V101_2__…}
 * Fiche : doc/features/F01-prevision.md
 */
package fr.miage.revive.prevision;
