package fr.miage.revive.itineraire.domain.model;

import static fr.miage.revive.socle.domain.model.Verifications.exiger;
import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.itineraire.domain.algo.Algorithme;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.ArrayList;
import java.util.List;

/**
 * Itinéraire complet entre deux lieux : accès à pied d'œuvre jusqu'au carrefour le plus proche du départ,
 * plus court chemin sur le réseau, puis accès du dernier carrefour jusqu'à l'arrivée.
 *
 * @param trace           points à relier pour dessiner l'itinéraire : lieu de départ, carrefours, lieu d'arrivée
 * @param accesDepartM    distance à vol d'oiseau entre le lieu de départ et son carrefour de rattachement
 * @param accesArriveeM   idem pour l'arrivée
 * @param distanceM       distance totale = accès départ + chemin + accès arrivée
 * @param dureeS          durée totale (les accès sont comptés à {@link #VITESSE_ACCES_KMH} km/h)
 * @param noeudsExplores  nœuds retirés de la file par l'algorithme (pour comparer Dijkstra et A*)
 */
public record Itineraire(
        Lieu depart,
        Lieu arrivee,
        Critere critere,
        Algorithme algorithme,
        Chemin chemin,
        List<Coordonnees> trace,
        double accesDepartM,
        double accesArriveeM,
        double distanceM,
        double dureeS,
        int noeudsExplores) {

    /** Vitesse retenue pour les quelques mètres entre un lieu et son carrefour (rue de desserte, manœuvre). */
    public static final double VITESSE_ACCES_KMH = 15.0;

    public Itineraire {
        obligatoire(depart, "le lieu de départ");
        obligatoire(arrivee, "le lieu d'arrivée");
        obligatoire(critere, "le critère");
        obligatoire(algorithme, "l'algorithme");
        obligatoire(chemin, "le chemin");
        obligatoire(trace, "le tracé");
        exiger(trace.size() >= 2, "le tracé relie au moins le départ et l'arrivée");
        exiger(accesDepartM >= 0 && accesArriveeM >= 0 && distanceM >= 0 && dureeS >= 0,
                "distances et durées sont positives");
        exiger(noeudsExplores >= 0, "le nombre de nœuds explorés est positif");
        trace = List.copyOf(trace);
    }

    /** Assemble l'itinéraire à partir du chemin trouvé sur le graphe et des deux accès. */
    public static Itineraire assembler(Lieu depart, Lieu arrivee, Critere critere, Algorithme algorithme,
            GrapheRoutier graphe, ResultatRecherche resultat) {
        Chemin chemin = resultat.chemin().orElseThrow();
        Coordonnees premier = graphe.noeud(chemin.depart()).position();
        Coordonnees dernier = graphe.noeud(chemin.arrivee()).position();
        double accesDepart = depart.position().distanceKm(premier) * 1000;
        double accesArrivee = arrivee.position().distanceKm(dernier) * 1000;
        double vitesseAccesMs = VITESSE_ACCES_KMH / 3.6;

        List<Coordonnees> trace = new ArrayList<>();
        trace.add(depart.position());
        chemin.noeuds().forEach(id -> trace.add(graphe.noeud(id).position()));
        trace.add(arrivee.position());

        return new Itineraire(depart, arrivee, critere, algorithme, chemin, trace, accesDepart, accesArrivee,
                accesDepart + chemin.longueurM() + accesArrivee,
                (accesDepart + accesArrivee) / vitesseAccesMs + chemin.dureeS(),
                resultat.noeudsExplores());
    }
}
