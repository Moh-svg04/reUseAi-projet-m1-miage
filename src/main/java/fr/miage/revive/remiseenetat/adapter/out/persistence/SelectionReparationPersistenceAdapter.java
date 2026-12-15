package fr.miage.revive.remiseenetat.adapter.out.persistence;

import fr.miage.revive.remiseenetat.application.port.out.SelectionReparationRepository;
import fr.miage.revive.remiseenetat.domain.model.*;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Repository
@Transactional
public class SelectionReparationPersistenceAdapter
        implements SelectionReparationRepository {

    private final SelectionReparationJpaRepository selections;
    private final CoutReparationJpaRepository couts;

    public SelectionReparationPersistenceAdapter(
            SelectionReparationJpaRepository selections,
            CoutReparationJpaRepository couts) {
        this.selections = selections;
        this.couts = couts;
    }

    @Override
    public SelectionReparation sauvegarder(
            SelectionReparation selection) {

        var entity = new SelectionReparationEntity();

        entity.id = selection.id();
        entity.budgetEuros = selection.budgetEuros();
        entity.dateCreation = selection.dateCreation();

        for (var ligne : selection.lignes()) {
            var enfant = new LigneSelectionEntity();

            enfant.selection = entity;
            enfant.lotId = ligne.lotId();
            enfant.coutEuros = ligne.coutEuros();
            enfant.valeurEuros = ligne.valeurEuros();

            entity.lignes.add(enfant);
        }

        return convertir(selections.save(entity));
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<SelectionReparation> trouver(Long id) {
        return selections.findById(id)
                .map(this::convertir);
    }

    @Override
    @Transactional(readOnly = true)
    public List<SelectionReparation> lister() {
        return selections.findAll().stream()
                .map(this::convertir)
                .toList();
    }

    @Override
    public void sauvegarderCout(CoutReparation cout) {
        couts.save(new CoutReparationEntity(
                cout.lotId(),
                cout.coutEuros()));
    }

    private SelectionReparation convertir(
            SelectionReparationEntity entity) {

        var lignes = entity.lignes.stream()
                .map(ligne -> new LigneSelection(
                        ligne.lotId,
                        ligne.coutEuros,
                        ligne.valeurEuros))
                .toList();

        return new SelectionReparation(
                entity.id,
                entity.budgetEuros,
                entity.dateCreation,
                lignes);
    }
}
