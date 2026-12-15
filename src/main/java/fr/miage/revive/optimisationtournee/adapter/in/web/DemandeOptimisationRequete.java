package fr.miage.revive.optimisationtournee.adapter.in.web;

import jakarta.validation.constraints.NotNull;

/** Corps de POST /api/v1/optimisations-tournee : {"tourneeId": 12}. */
public record DemandeOptimisationRequete(@NotNull Long tourneeId) {
}
