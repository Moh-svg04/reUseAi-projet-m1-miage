package fr.miage.revive.itineraire.application.port.out;

import fr.miage.revive.itineraire.domain.model.GrapheRoutier;

/** Accès au réseau routier stocké (tables noeud_routier et troncon_routier, importées d'OpenStreetMap). */
public interface ReseauRoutierRepository {

    /** Charge tout le réseau ; graphe vide si les tables sont vides (import OSM pas encore fait). */
    GrapheRoutier charger();
}
