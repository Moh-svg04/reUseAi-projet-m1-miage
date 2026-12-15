package fr.miage.revive.appariement.adapter.in.web;

import jakarta.validation.constraints.NotBlank;

/** Corps de PATCH /api/v1/appariements/{id}/statut : {"statut": "VALIDE"} ou {"statut": "ANNULE"}. */
public record ChangementStatutAppariementRequete(@NotBlank String statut) {
}
