---
title: "Fase 6 · Identità e regole"
fase: 6
milestone: "M07 · Identità, regole e memoria"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 6 · Identità e regole

Obiettivo: dare a Jarvis nome, carattere e linee rosse, versionati nel repo.

| File | Contenuto | Chi è la fonte |
| --- | --- | --- |
| `SOUL.md` | Carattere | repository |
| `AGENTS.md` | Regole di lavoro e linee rosse | repository |
| `USER.md` | Chi è Marco | server (il template parte dal repo) |
| `MEMORY.md` | Fatti duraturi | server |

## Comandi · jarvis

```bash
source ~/jarvis/config/jarvis.env
openclaw agents set-identity --agent main --name "$JARVIS_NAME"
~/jarvis/scripts/deploy-workspace.sh
nano ~/.openclaw/workspace/USER.md
```

`deploy-workspace.sh` sostituisce `SOUL.md` e `AGENTS.md` (con copia `.bak` se diversi) e crea
`USER.md` e `MEMORY.md` solo se mancano. Rimuove `BOOTSTRAP.md`.

`HEARTBEAT.md` non si usa più: le istruzioni del battito vanno nello scratch dell'automazione (fase 7).

## Verifica

Su Telegram manda `/new`, poi chiedi: «Quali sono le tue linee rosse?».

Parti corto: aggiungi una regola quando ne senti il bisogno, con una issue.
