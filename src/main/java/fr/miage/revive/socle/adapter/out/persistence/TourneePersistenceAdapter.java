package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.application.port.out.TourneeRepository;
import fr.miage.revive.socle.domain.model.Tournee;
import java.util.ArrayList;
import java.util.List;
import java.util.Optional;
import org.springframework.data.domain.Sort;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

/** Une tournée est stockée sur deux tables : tournee et etape_tournee (ordre de passage). */
@Component
class TourneePersistenceAdapter implements TourneeRepository {

    private final TourneeJpaRepository tournees;
    private final EtapeTourneeJpaRepository etapes;

    TourneePersistenceAdapter(TourneeJpaRepository tournees, EtapeTourneeJpaRepository etapes) {
        this.tournees = tournees;
        this.etapes = etapes;
    }

    @Override
    @Transactional(readOnly = true)
    public List<Tournee> lister() {
        return tournees.findAll(Sort.by("id")).stream().map(this::versDomaine).toList();
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<Tournee> trouver(Long id) {
        return tournees.findById(id).map(this::versDomaine);
    }

    /** Enregistre l'en-tête puis remplace toutes les étapes (simple et sûr : une tournée a peu d'étapes). */
    @Override
    @Transactional
    public Tournee enregistrer(Tournee tournee) {
        TourneeEntity enregistree = tournees.save(TourneeEntity.depuis(tournee));
        etapes.deleteByTourneeId(enregistree.id);
        etapes.flush();
        List<EtapeTourneeEntity> nouvellesEtapes = new ArrayList<>();
        List<Long> collectes = tournee.collectesOrdonnees();
        for (int i = 0; i < collectes.size(); i++) {
            nouvellesEtapes.add(new EtapeTourneeEntity(enregistree.id, i + 1, collectes.get(i)));
        }
        etapes.saveAll(nouvellesEtapes);
        return enregistree.versDomaine(collectes);
    }

    @Override
    public boolean referenceExiste(String reference) {
        return tournees.existsByReference(reference);
    }

    private Tournee versDomaine(TourneeEntity entite) {
        List<Long> collectes = etapes.findByTourneeIdOrderByOrdre(entite.id).stream().map(e -> e.collecteId).toList();
        return entite.versDomaine(collectes);
    }
}
