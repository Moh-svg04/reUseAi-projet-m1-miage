package fr.miage.revive.socle.adapter.in.web;

import java.net.URI;
import org.springframework.http.ResponseEntity;
import org.springframework.web.servlet.support.ServletUriComponentsBuilder;

/** Fabrique de réponses HTTP communes aux contrôleurs du socle. */
final class Reponses {

    private Reponses() {
    }

    /** 201 Created avec l'en-tête Location pointant vers la ressource créée. */
    static <T> ResponseEntity<T> creee(Long id, T corps) {
        URI location = ServletUriComponentsBuilder.fromCurrentRequest().path("/{id}").buildAndExpand(id).toUri();
        return ResponseEntity.created(location).body(corps);
    }
}
