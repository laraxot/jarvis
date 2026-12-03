---
title: "Architettura di Jarvis"
aggiornato: 2026-12-03
---

# Architettura

```mermaid
flowchart TB
  subgraph Dispositivi di Marco
    TG[Telegram sul telefono]
    PC[Browser sul PC]
  end
  subgraph VPS Ubuntu 24.04
    FW[ufw: solo 22/tcp]
    TS[Tailscale Serve]
    GW[Gateway OpenClaw su 127.0.0.1<br/>utente jarvis senza sudo]
    WS[(Workspace<br/>SOUL, AGENTS, USER, MEMORY)]
    AU[Battito e automazioni]
    EMB[Embedding locali]
    BK[jarvis-backup<br/>timer di root]
  end
  LLM[Provider del modello]
  R2[(Cloudflare R2<br/>archivi cifrati age)]

  TG -- bot API, connessione in uscita --> GW
  PC -- tailnet --> TS --> GW
  GW --> LLM
  GW --- WS
  GW --- AU
  GW --- EMB
  BK -- openclaw backup create --> GW
  BK -- S3 --> R2
```

## Principi

- **Nessuna porta pubblica oltre SSH.** Telegram usa connessioni in uscita, il pannello passa da Tailscale.
- **Privilegi minimi.** L'assistente gira con un utente senza sudo; ciò che deve restare fisso
  (backup, controllo delle regole) gira come root e lui non può toccarlo.
- **Il repository è la fonte.** Configurazione di sistema, script e regole sono qui; i dati personali e i
  segreti restano sul server o sul PC.
- **Un permesso alla volta.** Ogni capacità nuova (posta, codice, browser) passa da una issue `type:security`.

## Dove stanno le cose sul server

| Percorso | Contenuto |
| --- | --- |
| `/home/jarvis/.openclaw/` | Stato di OpenClaw, configurazione, credenziali |
| `/home/jarvis/.openclaw/workspace/` | File di identità e memoria |
| `/home/jarvis/.openclaw/secrets/` | Token (permessi 600) |
| `/etc/jarvis/` | Configurazione del backup (root, 600) |
| `/usr/local/sbin/jarvis-backup` | Script di backup |
