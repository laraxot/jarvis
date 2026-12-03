---
title: "Guida all'installazione di Jarvis"
fase: indice
milestone: "tutte"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Guida all'installazione

Ogni comando dice dove va lanciato:

- **PC**: il computer di Marco.
- **root**: il server, come root.
- **jarvis**: il server, entrando con ssh direttamente come utente dell'assistente (mai con `su`).

I parametri (IP, utente, ID Telegram, fuso) stanno in `config/jarvis.env`, copiato da `config/jarvis.env.example`.

| Fase | Documento | Milestone | Obbligatoria |
| --- | --- | --- | --- |
| 1 | [Server](01-server.md) | M02 | sì |
| 2 | [OpenClaw](02-openclaw.md) | M03 | sì |
| 3 | [Modello](03-modello.md) | M04 | sì |
| 4 | [Telegram](04-telegram.md) | M05 | sì |
| 5 | [Pannello privato](05-tailscale.md) | M06 | sì |
| 6 | [Identità e regole](06-identita.md) | M07 | sì |
| 7 | [Battito e automazioni](07-automazioni.md) | M08 | sì |
| 8 | [Backup](08-backup.md) | M09 | sì |
| 9 | [Memoria locale](09-memoria.md) | M07 | no |
| 10-11 | [Vocali, browser e altro](10-estensioni.md) | M10 | no |

Da tenere a portata: [problemi noti](../problemi-noti.md), [manutenzione](../manutenzione.md),
[collaudo finale](../collaudo.md).

Regola d'oro: allarga i permessi uno alla volta, solo quando ti servono, con una issue.
