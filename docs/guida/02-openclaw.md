---
title: "Fase 2 · OpenClaw"
fase: 2
milestone: "M03 · Gateway OpenClaw"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 2 · OpenClaw

Obiettivo: Gateway OpenClaw installato nell'home dell'utente, in ascolto solo su `127.0.0.1`,
autenticato a token, avviato da systemd utente.

## 1. Installazione · jarvis

```bash
ssh -i ~/.ssh/jarvis jarvis@IP_DEL_SERVER          # PC
git clone https://github.com/laraxot/jarvis.git ~/jarvis
~/jarvis/scripts/bootstrap-user.sh
source ~/.profile
```

Lo script imposta il prefisso npm in `~/.npm-global`, aggiunge a `~/.profile`
`NODE_COMPILE_CACHE` e `OPENCLAW_NO_RESPAWN=1` (consigliati dalla documentazione per i VPS),
installa `openclaw@latest` e l'override systemd con `TimeoutStartSec=90`.

Con npm 11.15 o precedente togli `--allow-scripts=openclaw` dallo script. Gli avvisi su script
bloccati di altri pacchetti sono normali.

## 2. Configurazione guidata · jarvis

```bash
openclaw onboard --install-daemon
~/jarvis/scripts/bootstrap-user.sh     # rilancialo: ora applica l'override e riavvia
```

Durante l'onboarding:

- percorso rapido, Gateway su **loopback**, autenticazione a **token**;
- modello: vedi la fase 3 (puoi saltarlo e farlo dopo);
- canali: saltali, Telegram si configura a mano nella fase 4;
- lascia l'agente con id `main`; il nome si dà nella fase 6.

## Verifica

```bash
openclaw gateway status --require-rpc
openclaw security audit
```

Documentazione: [Linux server](https://docs.openclaw.ai/vps), [Gateway](https://docs.openclaw.ai/gateway).
