---
title: "Installare Jarvis su un PC già in uso"
type: how-to
tags: [second-brain, openclaw, pc-locale]
aggiornato: 2026-12-03
qmd: "jarvis installazione locale senza vps"
---

# Installare Jarvis su un PC già in uso

La guida per fasi presume un VPS dedicato. Su un PC che fa già altro cambiano queste cose.

## Prima di iniziare

L'isolamento vale quanto l'account amministratore: se la sua password è debole, un processo
dell'assistente può provare `su` e diventare root. Usa una password robusta e, se SSH è attivo,
solo chiavi.

## Differenze dalla guida

| Fase | Sul PC |
| --- | --- |
| 1 Server | Non applicare le regole di SSH, `ufw`, swap e riavvio automatico: sono pensate per un VPS |
| 1 Utente | Crea comunque un utente dedicato senza sudo, con `loginctl enable-linger` |
| 1 Dischi | Controlla le cartelle scrivibili da tutti e nega l'accesso: `setfacl -m u:jarvis:--- /mnt /media` |
| 1 Node | Non sostituire il Node di sistema: installa Node 24 nella home dell'utente, verificando `SHASUMS256.txt` |
| 5 Tailscale | Serve solo per raggiungere il pannello da altri dispositivi. `--operator=jarvis` permette all'assistente di pubblicare servizi del PC |
| 8 Backup | Senza R2, salva su un altro disco in una cartella di root. Resta nello stesso PC: furto o incendio portano via entrambi |

L'utente dedicato raggiunge comunque i servizi in ascolto su `127.0.0.1`: quelli senza autenticazione
sono usabili anche dall'assistente.

## Entrare come utente dell'assistente

Non usare `su`: i servizi utente di systemd non rispondono. Autorizza una chiave SSH dedicata e usa
`ssh -i ~/.ssh/assistente jarvis@localhost`.

Se il PC non ha una rotta IPv6 e Node non si connette, aggiungi al profilo e all'override del servizio
`NODE_OPTIONS=--dns-result-order=ipv4first`.

## Dopo

Controlli ed errori incontrati: [evidenze 2026.12.1](../evidenze/openclaw-2026.12.1.md).
