/**
 * F07 — Affectation des collectes aux équipes (flot de coût minimum) — Sarah METREF.
 * <ul>
 *   <li>{@code domain/} : collectes, équipes, modèle de coût, réseau de flot, flot de coût minimum et glouton (Java pur) ;</li>
 *   <li>{@code application/} : port d'entrée {@code AffecterCollectes}, ports de sortie {@code DonneesAffectation}
 *       et {@code DistancesRoutieres}, service ;</li>
 *   <li>{@code adapter/in/web/} : endpoints sous {@code /api/v1/affectations-equipes} ;</li>
 *   <li>{@code adapter/out/persistence/} : tables de F07 (JDBC) ; {@code adapter/out/itineraire/} : distances par F04 ;</li>
 *   <li>{@code config/} : assemblage Spring.</li>
 * </ul>
 * Socle lu UNIQUEMENT par ses ports : GererCollectes, GererEquipes, ConsulterReferentiel. Migration :
 * {@code V107__f07_affectation_equipes.sql}. Fiche : doc/features/v0.2.0-F07-affectationequipes.md
 */
package fr.miage.revive.affectationequipes;
