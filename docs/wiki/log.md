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
- OpenClaw del PC (utente `zorin`) installato e avviato come servizio di sistema su porta 18790, `bind=lan`: la dashboard è raggiungibile su `http://192.168.1.40:18790/`. La porta 18789 resta occupata dal Gateway dell'utente `assistente`. Due insidie risolte: `~/.cache` e `~/.config/systemd/user` erano scrivibili dal gruppo (`chmod go-w`) e la service definition mescolava Node 26.12.1 e 26.14.0 (allineata a 26.14.0 con `--runtime-path`).
