/**
 * F12 — Détection des annonces d'objets en double (TF-IDF + similarité cosinus).
 * <p>
 * Module réservé à cette feature. À créer ici, en architecture hexagonale :
 * {@code domain/} (modèle et algorithme en Java pur), {@code application/port/in|out}, {@code application/service/},
 * {@code adapter/in/web/} (endpoints sous {@code /api/v1/doublons}), {@code adapter/out/persistence/} et {@code config/}.
 * <p>
 * Données du socle commun, à lire UNIQUEMENT par ses ports d'entrée (fr.miage.revive.socle.application.port.in) :
 * <ul>
 *   <li>GererLotsObjets (titre, description, catégorie). Le jeu de démo contient des quasi-doublons (LOT-001/LOT-011, LOT-010/LOT-037).</li>
 * </ul>
 * Migrations réservées : {@code V112__f12_<nom>.sql}, puis {@code V112_1__…}, {@code V112_2__…}
 * Fiche : doc/features/F12-doublons.md
 */
package fr.miage.revive.doublons;
