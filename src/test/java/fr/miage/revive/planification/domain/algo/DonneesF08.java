package fr.miage.revive.planification.domain.algo;

import fr.miage.revive.planification.domain.model.CollecteAPlanifier;
import fr.miage.revive.planification.domain.model.EquipeDisponible;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.time.LocalTime;

/** Petites fabriques pour écrire les tests de F08 en une ligne. */
final class DonneesF08 {

    static final Coordonnees PARIS = new Coordonnees(48.8566, 2.3522);
    /** Aucun trajet : pour raisonner seulement sur les créneaux. */
    static final TempsTrajet SANS_TRAJET = (a, b) -> 0;

    private DonneesF08() {
    }

    static LocalTime h(String hhmm) {
        return LocalTime.parse(hhmm.length() == 4 ? "0" + hhmm : hhmm);
    }

    static CollecteAPlanifier collecte(long id, String reference, String debut, String fin, int dureeMin) {
        return new CollecteAPlanifier(id, reference, PARIS, h(debut), h(fin), dureeMin);
    }

    static CollecteAPlanifier collecte(long id, String reference, Coordonnees position, String debut, String fin, int dureeMin) {
        return new CollecteAPlanifier(id, reference, position, h(debut), h(fin), dureeMin);
    }

    static EquipeDisponible equipe(long id, String debut, String fin) {
        return new EquipeDisponible(id, "EQ-0" + id, PARIS, h(debut), h(fin));
    }

    static EquipeDisponible equipe(long id, Coordonnees depot, String debut, String fin) {
        return new EquipeDisponible(id, "EQ-0" + id, depot, h(debut), h(fin));
    }
}
