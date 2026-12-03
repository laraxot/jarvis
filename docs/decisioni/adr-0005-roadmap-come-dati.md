---
title: "ADR 0005 · Roadmap come dati nel repository"
stato: accettata
aggiornato: 2026-12-03
---

# ADR 0005 · Roadmap come dati nel repository

## Contesto

Marco vuole almeno 10 milestone con 10 issue ciascuna; crearle a mano è lento e non riproducibile.

## Decisione

La roadmap vive in `.github/roadmap.json`, le label in `.github/labels.json`; `scripts/github/seed-roadmap.py` crea solo ciò che manca.

## Conseguenze

Le modifiche alla roadmap passano da una PR. Chiudere o modificare issue resta un'operazione su GitHub.
