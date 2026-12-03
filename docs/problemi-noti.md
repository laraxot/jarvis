---
title: "Problemi noti"
aggiornato: 2026-12-03
---

# Problemi noti

| Sintomo | Causa | Soluzione |
| --- | --- | --- |
| Il Gateway non parte e il bot tace | `gateway.tailscale.mode serve` senza Serve abilitato nella tailnet | `openclaw config set gateway.tailscale.mode off`, riavvia, abilita Serve, riattiva |
| Chat ok, memoria o vocali danno 401 | Il login dell'abbonamento non copre sempre embedding e trascrizione | Fase 9 e vocali locali, oppure chiave API dedicata |
| Lo stesso messaggio arriva più volte | La fine di un comando in sottofondo sveglia il battito | `tools.exec.notifyOnExit false` e regola in `AGENTS.md` |
| La quota finisce in fretta | Battito sul modello principale | Modello economico, ore attive, lavori lunghi in automazioni isolate |
| Memoria non aggiornata dopo aver tolto un plugin | Stato vecchio in uso | Riavvia il Gateway, poi `openclaw memory status --index --agent main` |
| Gateway chiuso per memoria esaurita | Picchi oltre 4 GB senza swap | 8 GB di RAM e 4 GB di swap |
| Il browser non si avvia | Librerie mancanti, namespace bloccati da Ubuntu 24.04 | Librerie e profilo AppArmor della fase 10, mai `--no-sandbox` |
| Il backup non si carica (413) | L'API normale di R2 rifiuta gli archivi grandi | Caricamento tramite endpoint S3, come in `jarvis-backup` |
| SSH rifiutato dopo molti tentativi | `ufw limit` | Aspetta, entra via Tailscale, raggruppa i comandi |
| Le mail non partono | Porta 465 bloccata dal fornitore | SMTP con STARTTLS sulla 587 |
| L'agente cambia una regola importante | I file del workspace sono suoi | Controllo di integrità con timer di root (M07) |
| Dopo `su - jarvis` i servizi utente non rispondono | Manca la sessione systemd | Entra con `ssh jarvis@...` |
