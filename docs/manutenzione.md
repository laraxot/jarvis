---
title: "Manutenzione"
aggiornato: 2026-12-03
---

# Manutenzione

## Aggiornare OpenClaw · jarvis

Prima di ogni aggiornamento: backup verificato e note di rilascio lette.

```bash
mkdir -p ~/Backups/openclaw
openclaw backup create --verify --output ~/Backups/openclaw
openclaw update --dry-run
openclaw update
openclaw doctor
openclaw security audit
openclaw gateway status --require-rpc
```

Annota la nuova versione in `docs/fonti.md` e verifica i comandi cambiati.

## Diagnosi · jarvis

```bash
openclaw status --all
openclaw logs --follow
openclaw channels status --probe
openclaw models status --check
openclaw automations list --all
```

## Calendario

| Quando | Cosa |
| --- | --- |
| Ogni notte | Backup automatico, aggiornamenti di sistema |
| Ogni settimana | `openclaw security audit`, consumi del modello |
| Ogni mese | Prova di ripristino di un backup, revisione dei dispositivi approvati |
| A ogni rilascio | Aggiornamento con la procedura sopra |
