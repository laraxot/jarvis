---
title: "Registro del second brain"
type: log
tags: [second-brain, registro]
aggiornato: 2026-12-03
---

# Registro del second brain

## 2026-12-03

- Nata la wiki: indice, mappa dei trigger, regola dello scrittore unico.
- Registrate le [evidenze](evidenze/openclaw-2026.12.1.md) di un'installazione reale di OpenClaw 2026.12.1.
- Corretti i comandi di fasi 5, 7, 9 e 10 e un difetto di sicurezza in `jarvis-backup`, ora coperto da un test.
- Pulita la roadmap GitHub: chiuse 93 issue e 103 discussion segnaposto di `populate_github_roadmap.sh`, eliminate 14 milestone non canoniche. Restano le 10 milestone M01–M10 di `roadmap.json` (100 issue reali) e 100 discussion di progetto, una per work item. Verificato con `gh api` il 2026-12-03 (grado A, conteggi verificati via API).
- Seconda installazione di OpenClaw su un host che ne aveva già una: Gateway spostato sulla porta 18790. Due insidie risolte: cartelle di configurazione scrivibili dal gruppo (`chmod go-w`) e definizione del servizio che mescolava due versioni di Node (allineata con `--runtime-path`). La dashboard non va esposta sulla rete in HTTP: si usa un tunnel SSH.
- Verificato il requisito della roadmap: 10 milestone, ciascuna con 10 issue e 10 discussion dai titoli distinti. Le discussion hanno un testo di partenza a modello, da riempire.
- Diagnosticato «couldn't finish this reply»: quota del modello principale esaurita e modello di riserva senza credito.
