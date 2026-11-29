package fr.miage.revive.socle.adapter.out.persistence;

import fr.miage.revive.socle.domain.model.CategorieObjet;
import jakarta.persistence.Column;
import jakarta.persistence.Entity;
import jakarta.persistence.GeneratedValue;
import jakarta.persistence.GenerationType;
import jakarta.persistence.Id;
import jakarta.persistence.Table;

@Entity
@Table(name = "categorie_objet")
public class CategorieObjetEntity {

    @Id
    @GeneratedValue(strategy = GenerationType.IDENTITY)
    Long id;
    @Column(name = "code", nullable = false)
    String code;
    @Column(name = "libelle", nullable = false)
    String libelle;

    protected CategorieObjetEntity() {
        // requis par JPA
    }

    CategorieObjet versDomaine() {
        return new CategorieObjet(id, code, libelle);
    }
}
