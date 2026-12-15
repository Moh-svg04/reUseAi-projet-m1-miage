package fr.miage.revive.itineraire.application.service;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;
import static fr.miage.revive.socle.domain.model.Verifications.texteObligatoire;

import fr.miage.revive.itineraire.application.port.in.CalculerItineraire;
import fr.miage.revive.itineraire.application.port.out.ReseauRoutierRepository;
import fr.miage.revive.itineraire.domain.algo.Algorithme;
import fr.miage.revive.itineraire.domain.exception.ItineraireIntrouvableException;
import fr.miage.revive.itineraire.domain.model.Critere;
import fr.miage.revive.itineraire.domain.model.EtatReseau;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import fr.miage.revive.itineraire.domain.model.Itineraire;
import fr.miage.revive.itineraire.domain.model.Lieu;
import fr.miage.revive.itineraire.domain.model.Lieu.TypeLieu;
import fr.miage.revive.itineraire.domain.model.Noeud;
import fr.miage.revive.itineraire.domain.model.ResultatRecherche;
import fr.miage.revive.socle.application.port.in.ConsulterReferentiel;
import fr.miage.revive.socle.application.port.in.GererAssociations;
import fr.miage.revive.socle.application.port.in.GererCollectes;
import fr.miage.revive.socle.domain.exception.ConflitException;
import fr.miage.revive.socle.domain.exception.RessourceIntrouvableException;
import java.util.ArrayList;
import java.util.Comparator;
import java.util.List;
import java.util.Locale;

/**
 * Calcul d'itinéraire entre deux lieux du socle :
 * <ol>
 *   <li>retrouver les deux lieux par leur référence (ports d'entrée du socle uniquement) ;</li>
 *   <li>raccrocher chacun au carrefour le plus proche (refus s'il est à plus de 1 km : hors zone couverte) ;</li>
 *   <li>lancer l'algorithme choisi (Dijkstra ou A*) entre ces deux carrefours ;</li>
 *   <li>assembler l'itinéraire : accès + chemin + accès.</li>
 * </ol>
 * Le réseau routier est chargé une seule fois puis gardé en mémoire (il ne change pas pendant l'exécution) ;
 * un réseau vide n'est pas mémorisé, pour qu'un import fait ensuite soit pris en compte.
 */
public class ItineraireService implements CalculerItineraire {

    private final ConsulterReferentiel referentiel;
    private final GererCollectes collectes;
    private final GererAssociations associations;
    private final ReseauRoutierRepository reseau;
    private volatile GrapheRoutier grapheEnMemoire;

    public ItineraireService(ConsulterReferentiel referentiel, GererCollectes collectes, GererAssociations associations,
            ReseauRoutierRepository reseau) {
        this.referentiel = referentiel;
        this.collectes = collectes;
        this.associations = associations;
        this.reseau = reseau;
    }

    @Override
    public List<Lieu> lieux() {
        List<Lieu> lieux = new ArrayList<>();
        referentiel.depots().forEach(d ->
                lieux.add(new Lieu(d.reference(), d.nom(), TypeLieu.DEPOT, d.adresse().coordonnees())));
        collectes.lister(null).forEach(c ->
                lieux.add(new Lieu(c.reference(), c.adresse().rue(), TypeLieu.COLLECTE, c.adresse().coordonnees())));
        associations.lister().forEach(a ->
                lieux.add(new Lieu(a.reference(), a.nom(), TypeLieu.ASSOCIATION, a.adresse().coordonnees())));
        lieux.sort(Comparator.comparing(Lieu::type).thenComparing(Lieu::reference));
        return lieux;
    }

    @Override
    public Itineraire entreLieux(String referenceDepart, String referenceArrivee, Critere critere, Algorithme algorithme) {
        List<Lieu> lieux = lieux();
        return entre(lieu(lieux, referenceDepart), lieu(lieux, referenceArrivee), critere, algorithme);
    }

    @Override
    public Itineraire entre(Lieu depart, Lieu arrivee, Critere critere, Algorithme algorithme) {
        obligatoire(depart, "le lieu de départ");
        obligatoire(arrivee, "le lieu d'arrivée");
        obligatoire(critere, "le critère");
        obligatoire(algorithme, "l'algorithme");
        GrapheRoutier graphe = graphe();
        if (graphe.estVide()) {
            throw new ConflitException("le réseau routier n'est pas chargé : lancer l'import OpenStreetMap "
                    + "(outils/f04-reseau-routier/importer_reseau_osm.py) puis redémarrer avec le profil demo");
        }
        Noeud noeudDepart = rattacher(graphe, depart);
        Noeud noeudArrivee = rattacher(graphe, arrivee);
        ResultatRecherche resultat = algorithme.implementation()
                .rechercher(graphe, noeudDepart.id(), noeudArrivee.id(), critere);
        if (!resultat.existe()) {
            throw new ItineraireIntrouvableException(depart.reference(), arrivee.reference());
        }
        return Itineraire.assembler(depart, arrivee, critere, algorithme, graphe, resultat);
    }

    @Override
    public EtatReseau etatReseau() {
        return EtatReseau.de(graphe());
    }

    private static Lieu lieu(List<Lieu> lieux, String reference) {
        String cherchee = texteObligatoire(reference, "la référence du lieu");
        return lieux.stream()
                .filter(l -> l.reference().equalsIgnoreCase(cherchee))
                .findFirst()
                .orElseThrow(() -> new RessourceIntrouvableException("Lieu", cherchee));
    }

    private static Noeud rattacher(GrapheRoutier graphe, Lieu lieu) {
        Noeud noeud = graphe.noeudLePlusProche(lieu.position()).orElseThrow();
        double distanceM = noeud.position().distanceKm(lieu.position()) * 1000;
        exiger(distanceM <= DISTANCE_ACCES_MAX_M, String.format(Locale.FRANCE,
                "le lieu %s est à %.1f km de la route la plus proche (maximum %.0f m) : il est hors de la zone couverte",
                lieu.reference(), distanceM / 1000, DISTANCE_ACCES_MAX_M));
        return noeud;
    }

    private GrapheRoutier graphe() {
        GrapheRoutier graphe = grapheEnMemoire;
        if (graphe == null) {
            graphe = reseau.charger();
            if (!graphe.estVide()) {
                grapheEnMemoire = graphe;
            }
        }
        return graphe;
    }
}
