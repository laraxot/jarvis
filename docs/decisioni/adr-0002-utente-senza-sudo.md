---
title: "ADR 0002 · Utente dell'assistente senza sudo"
stato: accettata
aggiornato: 2026-12-03
---

# ADR 0002 · Utente dell'assistente senza sudo

## Contesto

Un agente con shell può sbagliare o essere ingannato da testo di terzi.

## Decisione

OpenClaw gira con un utente dedicato senza sudo, con linger per il servizio utente. Ciò che deve restare fisso gira come root.

## Conseguenze

Installare pacchetti di sistema richiede un intervento di Marco come root; è voluto.
