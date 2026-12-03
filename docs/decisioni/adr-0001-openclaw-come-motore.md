---
title: "ADR 0001 · OpenClaw come motore"
stato: accettata
aggiornato: 2026-12-03
---

# ADR 0001 · OpenClaw come motore

## Contesto

Serve un assistente sempre acceso, multi-canale, con memoria e automazioni, su un server di Marco.

## Decisione

Usare OpenClaw (Gateway, canali, automazioni, memoria) invece di scrivere un sistema proprio. Jarvis è la configurazione, non un fork.

## Conseguenze

Si segue il ritmo di rilascio di OpenClaw: ogni aggiornamento passa dalla procedura in `docs/manutenzione.md` e i comandi vanno riverificati.
