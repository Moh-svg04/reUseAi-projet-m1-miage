package fr.miage.revive.itineraire.adapter.in.web;

import fr.miage.revive.itineraire.domain.model.EtatReseau;
import fr.miage.revive.itineraire.domain.model.Itineraire;
import fr.miage.revive.itineraire.domain.model.Lieu;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.List;

/** Réponses de l'API F04. Distances en km et durées en minutes, arrondies pour l'affichage. */
public final class ItineraireDtos {

    private ItineraireDtos() {
    }

    private static double arrondi(double valeur, int decimales) {
        double facteur = Math.pow(10, decimales);
        return Math.round(valeur * facteur) / facteur;
    }

    public record PointReponse(double latitude, double longitude) {
        static PointReponse depuis(Coordonnees c) {
            return new PointReponse(c.latitude(), c.longitude());
        }
    }

    public record LieuReponse(String reference, String nom, String type, double latitude, double longitude) {
        static LieuReponse depuis(Lieu l) {
            return new LieuReponse(l.reference(), l.nom(), l.type().name(), l.position().latitude(), l.position().longitude());
        }
    }

    public record ItineraireReponse(
            LieuReponse depart,
            LieuReponse arrivee,
            String critere,
            String algorithme,
            double distanceKm,
            double dureeMin,
            double accesDepartM,
            double accesArriveeM,
            int nombreTroncons,
            int noeudsExplores,
            List<PointReponse> trace) {

        static ItineraireReponse depuis(Itineraire i) {
            return new ItineraireReponse(
                    LieuReponse.depuis(i.depart()),
                    LieuReponse.depuis(i.arrivee()),
                    i.critere().name(),
                    i.algorithme().name(),
                    arrondi(i.distanceM() / 1000, 3),
                    arrondi(i.dureeS() / 60, 1),
                    arrondi(i.accesDepartM(), 0),
                    arrondi(i.accesArriveeM(), 0),
                    i.chemin().nombreTroncons(),
                    i.noeudsExplores(),
                    i.trace().stream().map(PointReponse::depuis).toList());
        }
    }

    public record EtatReseauReponse(boolean charge, int nombreNoeuds, int nombreTroncons) {
        static EtatReseauReponse depuis(EtatReseau e) {
            return new EtatReseauReponse(e.charge(), e.nombreNoeuds(), e.nombreTroncons());
        }
    }
}
