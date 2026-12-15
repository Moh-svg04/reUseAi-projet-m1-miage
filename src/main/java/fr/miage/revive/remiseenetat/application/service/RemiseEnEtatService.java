package fr.miage.revive.remiseenetat.application.service;

import fr.miage.revive.remiseenetat.application.port.in.*;
import fr.miage.revive.remiseenetat.application.port.out.*;
import fr.miage.revive.remiseenetat.domain.model.*;
import fr.miage.revive.remiseenetat.domain.algo.SacADos;
import fr.miage.revive.socle.application.port.in.GererLotsObjets;
import fr.miage.revive.socle.domain.model.EtatObjet;

import java.time.LocalDateTime;
import java.util.ArrayList;
import java.util.HashSet;
import java.util.List;
import java.util.NoSuchElementException;

public class RemiseEnEtatService implements GererRemisesEnEtat {

    private final SelectionReparationRepository repository;
    private final GererLotsObjets lots;
    private final SacADos algorithme = new SacADos();

    public RemiseEnEtatService(
            SelectionReparationRepository repository,
            GererLotsObjets lots) {
        this.repository = repository;
        this.lots = lots;
    }

    @Override
    public SelectionReparation generer(
            int budgetEuros,
            List<CoutReparation> couts) {

        if (budgetEuros < 0 || couts == null
                || (couts.size() + 1L) * (budgetEuros + 1L) > 5000000L) {
            throw new IllegalArgumentException("Budget ou taille invalide");
        }

        var candidats = new ArrayList<LigneSelection>();
        var ids = new HashSet<Long>();

        for (var cout : couts) {
            if (!ids.add(cout.lotId())) {
                throw new IllegalArgumentException("Lot duplique");
            }

            var lot = lots.trouver(cout.lotId());

            if (lot.etat() != EtatObjet.A_REPARER) {
                throw new IllegalArgumentException("Lot non eligible");
            }

            if (cout.coutEuros() <= lot.valeurEstimeeEuros()) {
                candidats.add(new LigneSelection(
                    lot.id(),
                    cout.coutEuros(),
                    lot.valeurEstimeeEuros()
                ));
            }
        }

        var selection = algorithme.optimiser(candidats, budgetEuros);

        for (var cout : couts) {
            repository.sauvegarderCout(cout);
        }

        return repository.sauvegarder(
            new SelectionReparation(
                null,
                budgetEuros,
                LocalDateTime.now(),
                selection
            )
        );
    }

    @Override
    public SelectionReparation trouver(Long id) {
        return repository.trouver(id)
            .orElseThrow(() ->
                new NoSuchElementException("Selection introuvable"));
    }

    @Override
    public List<SelectionReparation> lister() {
        return repository.lister();
    }
}
