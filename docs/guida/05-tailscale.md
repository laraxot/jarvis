---
title: "Fase 5 · Pannello privato con Tailscale"
fase: 5
milestone: "M06 · Accesso privato con Tailscale"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 5 · Pannello privato con Tailscale

Obiettivo: pannello di controllo raggiungibile solo dai dispositivi di Marco, nessuna porta aperta.

## 1. Installa · root

```bash
curl -fsSL https://tailscale.com/install.sh | sh
source /root/jarvis/config/jarvis.env
tailscale up --operator="$JARVIS_USER" --hostname="$JARVIS_TS_HOST"
```

## 2. Console di Tailscale · PC (azione di Marco)

1. Attiva **MagicDNS** e i **certificati HTTPS**.
2. Abilita **Serve** per la tailnet.
3. Disattiva la **scadenza della chiave** del nodo del server.
4. Installa Tailscale su PC e telefono.

> **Prima abilita Serve, poi cambia la configurazione.** Se Serve non è attivo il Gateway non
> parte e si spegne anche Telegram. Per tornare indietro:
> `openclaw config set gateway.tailscale.mode off && openclaw gateway restart`.

## 3. Attiva · jarvis

```bash
openclaw config set gateway.tailscale.mode serve
openclaw gateway restart
openclaw gateway status --require-rpc
tailscale serve status
openclaw gateway auth-token --show   # senza --show si rifiuta di stampare il token
```

Apri l'indirizzo mostrato e incolla il token. Se chiede di approvare il dispositivo:

```bash
openclaw devices list
openclaw devices approve ID_RICHIESTA
```

**Funnel resta spento**: pubblicherebbe il pannello su internet.

Documentazione: [Tailscale](https://docs.openclaw.ai/gateway/tailscale).
