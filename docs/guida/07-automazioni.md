---
title: "Fase 7 · Battito e automazioni"
fase: 7
milestone: "M08 · Battito e automazioni"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 7 · Battito e automazioni

Il battito è un controllo periodico. Sul modello principale consuma molta quota: va su quello
economico e solo nelle ore attive.

## Battito · jarvis

```bash
source ~/jarvis/config/jarvis.env
openclaw automations list --all
ID=ID_DEL_CONTROLLO_PERIODICO
openclaw automations edit "$ID" --model "$JARVIS_MODEL_CHEAP" \
  --active-hours-start "$JARVIS_ACTIVE_START" --active-hours-end "$JARVIS_ACTIVE_END" \
  --active-hours-timezone "$JARVIS_TZ"
openclaw automations scratch "$ID" --file ~/jarvis/config/battito.md
```

## Due impostazioni di sicurezza

```bash
openclaw config set tools.exec.notifyOnExit false --strict-json   # evita lavori e messaggi doppi
openclaw config set plugins.entries.skill-workshop.config.autonomous.mode off  # niente skill scritte di nascosto (default: auto)
```

## Prima automazione

Gli esempi pronti sono in `config/automations/`. Nella versione 2026.12 la sintassi è
`openclaw automations create "<cron>" "<messaggio>" [opzioni]`.

```bash
bash ~/jarvis/config/automations/buongiorno.sh
openclaw automations runs ID
```

Una alla volta: aggiungi, controlla che giri, poi passa alla successiva.

Documentazione: [Automazioni](https://docs.openclaw.ai/automation/cron-jobs),
[Heartbeat](https://docs.openclaw.ai/gateway/heartbeat).
