package fr.miage.revive.itineraire.adapter.out.persistence;

import fr.miage.revive.itineraire.application.port.out.ReseauRoutierRepository;
import fr.miage.revive.itineraire.domain.model.GrapheRoutier;
import org.springframework.stereotype.Component;
import org.springframework.transaction.annotation.Transactional;

@Component
class ReseauRoutierPersistenceAdapter implements ReseauRoutierRepository {

    private final NoeudRoutierJpaRepository noeuds;
    private final TronconRoutierJpaRepository troncons;

    ReseauRoutierPersistenceAdapter(NoeudRoutierJpaRepository noeuds, TronconRoutierJpaRepository troncons) {
        this.noeuds = noeuds;
        this.troncons = troncons;
    }

    @Override
    @Transactional(readOnly = true)
    public GrapheRoutier charger() {
        return new GrapheRoutier(
                noeuds.findAll().stream().map(NoeudRoutierEntity::versDomaine).toList(),
                troncons.findAll().stream().map(TronconRoutierEntity::versDomaine).toList());
    }
}
