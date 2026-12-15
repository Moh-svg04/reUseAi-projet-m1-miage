package fr.miage.revive.planification.adapter.out.persistence;

import fr.miage.revive.planification.application.port.out.HorairesEquipes;
import fr.miage.revive.planification.domain.model.HoraireEquipe;
import java.util.Optional;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
class HorairesEquipesAdapter implements HorairesEquipes {

    private final HoraireEquipeJpaRepository horaires;

    HorairesEquipesAdapter(HoraireEquipeJpaRepository horaires) {
        this.horaires = horaires;
    }

    @Override
    @Transactional(readOnly = true)
    public Optional<HoraireEquipe> horaire(Long equipeId) {
        return horaires.findById(equipeId).map(HoraireEquipeEntity::versDomaine);
    }
}
