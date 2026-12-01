package fr.miage.revive.chargement.adapter.out.persistence;

import fr.miage.revive.chargement.application.port.out.ChargementRepository;
import fr.miage.revive.chargement.domain.model.*;

import org.springframework.stereotype.Repository;
import org.springframework.transaction.annotation.Transactional;

import java.util.List;
import java.util.Optional;

@Repository
@Transactional
public class ChargementPersistenceAdapter
        implements ChargementRepository {

    private final PlanChargementJpaRepository jpa;

    public ChargementPersistenceAdapter(
            PlanChargementJpaRepository jpa) {
        this.jpa = jpa;
    }

    @Override
    public PlanChargement sauvegarder(PlanChargement plan) {

        var entity = new PlanChargementEntity();
        entity.dateCreation = plan.dateCreation();

        for (var ligne : plan.lignes()) {
            var e = new LigneChargementEntity();
            e.plan = entity;
            e.lotId = ligne.lotId();
            e.vehiculeId = ligne.vehiculeId();
            e.poidsKg = ligne.poidsKg();
            e.volumeM3 = ligne.volumeM3();
            entity.lignes.add(e);
        }

        return versDomaine(jpa.save(entity));
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<PlanChargement> trouver(Long id) {
        return jpa.findById(id).map(this::versDomaine);
    }

    @Override
    @Transactional(readOnly = true)
    public List<PlanChargement> lister() {
        return jpa.findAll().stream()
                .map(this::versDomaine)
                .toList();
    }

    private PlanChargement versDomaine(
            PlanChargementEntity entity) {

        var lignes = entity.lignes.stream()
                .map(e -> new LigneChargement(
                    e.lotId,
                    e.vehiculeId,
                    e.poidsKg,
                    e.volumeM3))
                .toList();

        return new PlanChargement(
                entity.id,
                entity.dateCreation,
                lignes);
    }
}
