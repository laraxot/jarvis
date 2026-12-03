---
title: "Fonti e verifiche"
aggiornato: 2026-12-03
---

# Fonti e verifiche

## Fonti

- Documentazione ufficiale di OpenClaw: <https://docs.openclaw.ai/> (indice completo: <https://docs.openclaw.ai/llms.txt>)
- Guida di partenza «Il tuo Jarvis» (OpenClaw 2026.11.5): <https://claude.ai/artifact/KPZNUCgfNrtb4WFZXWgx78>

## Verifica sulla versione 2026.12.1

Il 2026-12-03 i comandi del repository sono stati confrontati con la documentazione inclusa nel
pacchetto npm `openclaw@2026.12.1`. Non sono stati eseguiti su un VPS: ogni fase ha una issue di
verifica sul campo. Una parte è stata poi provata su un PC Linux: vedi
[evidenze dall'installazione reale](wiki/evidenze/openclaw-2026.12.1.md).

| Argomento | Guida di partenza | Versione 2026.12.1 | Scelta nel repo |
| --- | --- | --- | --- |
| Creare un'automazione | `automations create --cron ... --message ...` | `add` e `create` sono lo stesso comando: orario e messaggio posizionali, ma in `--help` compaiono anche `--cron` e `--message` | Sintassi posizionale |
| Istruzioni del battito | File `HEARTBEAT.md` | `HEARTBEAT.md` ritirato; si usa `openclaw automations scratch <id> --file` | `config/battito.md` caricato come scratch |
| Embedding locali | `llama-server` dedicato con systemd | Provider `local` con llama.cpp gestito da OpenClaw | Provider `local`, alternativa documentata |
| Backup fuori dal server | Script con age e R2 | Esistono backup offsite nativi (`backup enable --to offsite`) | Script age + R2; nativo da valutare |
| Installazione npm | `--allow-scripts=openclaw` | Confermato; da omettere con npm 11.15 o precedente | Nota nello script |
| Tailscale | `gateway.tailscale.mode serve` | Confermato; Funnel richiede autenticazione a password | Serve, Funnel spento |
