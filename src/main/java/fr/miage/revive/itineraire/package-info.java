/**
 * F04 — Calcul du plus court itinéraire entre deux lieux (Dijkstra / A*) sur le réseau routier OpenStreetMap.
 * <ul>
 *   <li>{@code domain/} : graphe routier, Dijkstra et A* (Java pur) ;</li>
 *   <li>{@code application/} : port d'entrée {@code CalculerItineraire} (utilisable par F06, F11, F15),
 *       port de sortie {@code ReseauRoutierRepository}, service ;</li>
 *   <li>{@code adapter/in/web/} : endpoints sous {@code /api/v1/itineraires} ;</li>
 *   <li>{@code adapter/out/persistence/} : tables {@code noeud_routier} et {@code troncon_routier} ;</li>
 *   <li>{@code config/} : assemblage Spring.</li>
 * </ul>
 * Données du socle lues UNIQUEMENT par ses ports d'entrée : ConsulterReferentiel (dépôts), GererCollectes,
 * GererAssociations. Migration : {@code V104__f04_reseau_routier.sql}. Données : générées par
 * {@code outils/f04-reseau-routier/importer_reseau_osm.py}. Fiche : doc/features/v0.1.0-F04-itineraire.md
 */
package fr.miage.revive.itineraire;
