package fr.miage.revive.itineraire.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.socle.domain.model.Coordonnees;

/**
 * Sommet du réseau routier : un carrefour (ou une extrémité de voie) issu d'OpenStreetMap.
 * L'identifiant est celui du nœud OSM, ce qui permet de retrouver le point sur openstreetmap.org.
 */
public record Noeud(long id, Coordonnees position) {

    public Noeud {
        obligatoire(position, "la position du nœud");
    }
}
