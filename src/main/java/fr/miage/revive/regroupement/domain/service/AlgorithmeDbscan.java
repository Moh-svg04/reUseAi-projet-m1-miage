package fr.miage.revive.regroupement.domain.service;

import static fr.miage.revive.socle.domain.model.Verifications.obligatoire;

import fr.miage.revive.regroupement.domain.model.GroupeCollectes;
import fr.miage.revive.regroupement.domain.model.ParametresDbscan;
import fr.miage.revive.regroupement.domain.model.ResultatRegroupement;
import fr.miage.revive.socle.domain.model.Collecte;
import fr.miage.revive.socle.domain.model.Coordonnees;
import java.util.ArrayDeque;
import java.util.ArrayList;
import java.util.Deque;
import java.util.HashMap;
import java.util.List;
import java.util.Map;

public class AlgorithmeDbscan {

    private enum Etat {
        NON_VISITE,
        BRUIT,
        CLASSE
    }

    public ResultatRegroupement regrouper(List<Collecte> collectes, ParametresDbscan parametres) {
        obligatoire(collectes, "la liste des collectes");
        obligatoire(parametres, "les paramètres DBSCAN");

        Map<Collecte, Etat> etats = new HashMap<>();
        for (Collecte collecte : collectes) {
            etats.put(collecte, Etat.NON_VISITE);
        }

        List<GroupeCollectes> groupes = new ArrayList<>();
        int numeroGroupe = 1;

        for (Collecte collecte : collectes) {
            if (etats.get(collecte) != Etat.NON_VISITE) {
                continue;
            }

            List<Collecte> voisins = trouverVoisins(collecte, collectes, parametres.rayonKm());

            if (voisins.size() < parametres.minPoints()) {
                etats.put(collecte, Etat.BRUIT);
            } else {
                List<Collecte> membres = etendreGroupe(collecte, voisins, collectes, parametres, etats);
                groupes.add(new GroupeCollectes(numeroGroupe++, membres));
            }
        }

        List<Collecte> collectesIsolees = collectes.stream()
                .filter(c -> etats.get(c) == Etat.BRUIT)
                .toList();

        return new ResultatRegroupement(groupes, collectesIsolees);
    }

    private List<Collecte> trouverVoisins(Collecte cible, List<Collecte> toutes, double rayonKm) {
        Coordonnees positionCible = coordonneesDe(cible);
        return toutes.stream()
                .filter(candidate -> positionCible.distanceKm(coordonneesDe(candidate)) <= rayonKm)
                .toList();
    }

    private List<Collecte> etendreGroupe(
            Collecte noyau,
            List<Collecte> voisinsInitiaux,
            List<Collecte> toutes,
            ParametresDbscan parametres,
            Map<Collecte, Etat> etats) {

        List<Collecte> membres = new ArrayList<>();
        Deque<Collecte> file = new ArrayDeque<>(voisinsInitiaux);

        etats.put(noyau, Etat.CLASSE);
        membres.add(noyau);

        while (!file.isEmpty()) {
            Collecte courante = file.poll();
            Etat etatCourant = etats.get(courante);

            if (etatCourant == Etat.NON_VISITE) {
                etats.put(courante, Etat.CLASSE);
                membres.add(courante);

                List<Collecte> sesVoisins = trouverVoisins(courante, toutes, parametres.rayonKm());
                if (sesVoisins.size() >= parametres.minPoints()) {
                    file.addAll(sesVoisins);
                }
            } else if (etatCourant == Etat.BRUIT) {
                // Un point d'abord jugé isolé devient un point bordure s'il est proche d'un noyau
                etats.put(courante, Etat.CLASSE);
                membres.add(courante);
            }
        }

        return membres;
    }

    private Coordonnees coordonneesDe(Collecte collecte) {
        return collecte.adresse().coordonnees();
    }
}