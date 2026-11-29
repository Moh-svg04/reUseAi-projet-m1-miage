package fr.miage.revive.socle.adapter.in.web;

import jakarta.validation.constraints.NotBlank;

/** Corps des requêtes PATCH …/{id}/statut, ex. {"statut": "PLANIFIEE"}. */
public record ChangementStatutRequete(@NotBlank String statut) {
}
