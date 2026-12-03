---
title: "Fase 4 · Telegram"
fase: 4
milestone: "M05 · Canale Telegram"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 4 · Telegram

Obiettivo: un bot personale che risponde solo a Marco.

## 1. Crea il bot · telefono

Apri **@BotFather** (controlla che il nome sia esatto), manda `/newbot`, copia il token.

## 2. Abbinamento · jarvis

```bash
~/jarvis/scripts/configure-telegram.sh pairing
```

Chiede il token senza mostrarlo, lo salva in `~/.openclaw/secrets/telegram_token` (permessi 600)
e lo collega con `channels.telegram.tokenFile`. Gruppi disattivati, `dmPolicy pairing`.

Scrivi al bot: risponde con il tuo **ID numerico**. Mettilo in `JARVIS_TELEGRAM_ID`.

## 3. Solo Marco · jarvis

```bash
~/jarvis/scripts/configure-telegram.sh allowlist
```

Imposta `allowFrom` con il tuo ID, `dmPolicy allowlist`, `commands.ownerAllowFrom` e il binding
dell'agente `main` al canale.

## Verifica

- Il bot ti risponde.
- Da un altro account resta muto.
- `openclaw channels status --probe` è verde.

Documentazione: [Telegram](https://docs.openclaw.ai/channels/telegram/setup).
