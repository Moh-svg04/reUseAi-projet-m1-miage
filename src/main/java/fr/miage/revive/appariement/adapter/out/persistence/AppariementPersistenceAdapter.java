package fr.miage.revive.appariement.adapter.out.persistence;

import fr.miage.revive.appariement.application.port.out.AppariementRepository;
import fr.miage.revive.appariement.domain.model.Affectation;
import fr.miage.revive.appariement.domain.model.Appariement;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

/** Un plan est stocké sur trois tables : appariement (en-tête), affectation et lot_non_attribue. */
@Component
class AppariementPersistenceAdapter implements AppariementRepository {

    private final AppariementJpaRepository appariements;
    private final AffectationJpaRepository affectations;
    private final LotNonAttribueJpaRepository lotsNonAttribues;

    AppariementPersistenceAdapter(AppariementJpaRepository appariements, AffectationJpaRepository affectations,
            LotNonAttribueJpaRepository lotsNonAttribues) {
        this.appariements = appariements;
        this.affectations = affectations;
        this.lotsNonAttribues = lotsNonAttribues;
    }

    /** Enregistre l'en-tête puis remplace les lignes du plan (simple et sûr : un plan a peu de lignes). */
    @Override
    @Transactional
    public Appariement enregistrer(Appariement appariement) {
        AppariementEntity entete = appariements.save(AppariementEntity.depuis(appariement));
        affectations.deleteByAppariementId(entete.id);
        lotsNonAttribues.deleteByAppariementId(entete.id);
        affectations.flush();
        lotsNonAttribues.flush();
        affectations.saveAll(appariement.affectations().stream().map(a -> new AffectationEntity(entete.id, a)).toList());
        lotsNonAttribues.saveAll(appariement.lotsNonAttribues().stream()
                .map(lotId -> new LotNonAttribueEntity(entete.id, lotId)).toList());
        return entete.versDomaine(appariement.affectations(), appariement.lotsNonAttribues());
    }

    @Override
    @Transactional(readOnly = true)
    public List<Appariement> lister() {
        return appariements.findAll(Sort.by("id")).stream().map(this::versDomaine).toList();
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Appariement> trouver(Long id) {
        return appariements.findById(id).map(this::versDomaine);
    }

    private Appariement versDomaine(AppariementEntity entete) {
        List<Affectation> lignes = affectations.findByAppariementIdOrderById(entete.id).stream()
                .map(AffectationEntity::versDomaine).toList();
        List<Long> nonAttribues = lotsNonAttribues.findByAppariementIdOrderById(entete.id).stream()
                .map(e -> e.lotId).toList();
        return entete.versDomaine(lignes, nonAttribues);
    }
}
