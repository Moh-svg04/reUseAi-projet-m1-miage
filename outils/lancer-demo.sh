#!/usr/bin/env bash
# Lance Revive sans Docker : base H2 en mémoire + jeu de démonstration, puis ouvrir http://localhost:8080
set -euo pipefail
cd "$(dirname "$0")/.."
./gradlew bootRun --args='--spring.profiles.active=h2,demo'
