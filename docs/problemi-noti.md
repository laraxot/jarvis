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
| `Unrecognized key: "workshop"` | La chiave delle skill è cambiata in 2026.12.1 | `plugins.entries.skill-workshop.config.autonomous.mode off` |
| `Gateway service install failed: unsafe-permissions` | `~/.config/systemd/user` scrivibile dal gruppo (umask 002) | `chmod go-w ~/.config ~/.config/systemd ~/.config/systemd/user`, poi `openclaw gateway install` |
| `Cannot admit memory.cli ... exclusive offline state ownership` | I comandi `memory` richiedono il Gateway fermo | `openclaw gateway stop --force`, comando, `openclaw gateway start` |
| Vocali: `open() got an unexpected keyword argument 'metadata_errors'` | `faster-whisper` 1.2.1 con `av` 19 | `pip install 'av<17'` nel venv |
| `security audit` critico `models.small_params` | Modello piccolo con web e browser attivi | `openclaw config set tools.byProvider '{"ollama":{"deny":["group:web","browser"]}}' --strict-json` (esempio per Ollama) |
| `gateway token mismatch` e `Port 18789 is already in use` su un host con già un Gateway | Una seconda installazione, di un altro utente, usa la stessa porta | Usa l'installazione esistente, oppure nella seconda: `openclaw config set gateway.port 18889` prima di `openclaw gateway install` |
| `openclaw doctor`: `service-ownership-unverified`, `Different installations` | Più copie di OpenClaw, una per ogni versione di Node di nvm, e servizio creato da un'altra | Scegli una versione (`nvm alias default`), ferma il servizio, `openclaw gateway install --force` da quella, poi `openclaw doctor --fix` |
| `OpenClaw couldn't finish this reply` | Il motivo è nei log: di solito quota esaurita (`rate_limit`), riserva senza credito (`402`) o modello locale troppo lento | `openclaw logs --follow` e `openclaw models status`: aspetta il reset, ricarica il credito o cambia modello |
| `CLI backend claude-cli executable cannot be bound to one durable absolute owner` | Probabile: il comando `claude` sul `PATH` è uno script che avvolge il programma vero | Non verificato: fai trovare al Gateway il programma originale, o usa un altro provider |
| La dashboard non si apre da un altro computer | Il link usa `127.0.0.1` del server | Tunnel: `ssh -N -L 18789:127.0.0.1:18789 utente@server`, poi apri il link sul tuo computer |
| OpenClaw non parte con il Node della distribuzione | 2026.12.1 richiede Node `>=24.16 <25` o `>=26.1` | Node 24 da NodeSource o nella home dell'utente |
