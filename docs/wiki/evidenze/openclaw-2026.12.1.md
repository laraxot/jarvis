---
title: "Evidenze: OpenClaw 2026.12.1 installato davvero"
type: investigation
tags: [second-brain, bmad, openclaw, verifica]
aggiornato: 2026-12-03
qmd: "openclaw 2026.12.1 errori installazione verificati"
---

# Evidenze: OpenClaw 2026.12.1 installato davvero

Fascicolo in stile BMAD *investigate*. Ambiente: Ubuntu 26.04 su un PC senza GPU dedicata, utente
dedicato senza sudo, Node 24 nella home dell'utente. Non è un VPS: SSH, firewall, Tailscale,
Telegram e R2 **non** sono stati provati.

Gradi: **A** riprodotto, **B** letto in `--help` o nella documentazione del pacchetto, **C** ipotesi.

## Funziona

| Cosa | Esito | Grado |
| --- | --- | --- |
| Onboarding senza domande (`--non-interactive --accept-risk --gateway-bind loopback --gateway-auth token`) | Gateway in ascolto solo su loopback | A |
| Embedding via Ollama (`embeddinggemma`, provider `openai-compatible`) | Ricerca vettoriale pronta, 768 dimensioni | A |
| `faster-whisper` con `large-v3-turbo` su CPU | Trascritto un audio sintetico breve | A |
| Chromium di Playwright con profilo AppArmor, senza `--no-sandbox` | Pagina aperta e letta in headless | A |
| Modello locale `gemma4:12b` solo CPU | Risposta di una parola dopo circa 207 s: non adatto all'uso quotidiano | A |

## Si rompe

| Sintomo | Rimedio | Grado |
| --- | --- | --- |
| `skills.workshop...`: `Unrecognized key: "workshop"` | `plugins.entries.skill-workshop.config.autonomous.mode off` (default `auto`) | A |
| `unsafe-permissions` su `~/.config/systemd/user` creata con umask 002 | `chmod go-w`, poi `openclaw gateway install` | A |
| `memory index` e `memory status --deep` con Gateway attivo | `openclaw gateway stop --force` prima, `start` dopo | A |
| `faster-whisper` 1.2.1 con `av` 19 | `pip install 'av<17'` (provato con 16.1.0) | A |
| `gateway auth-token` senza `--show` | Aggiungi `--show` | A |
| `security audit` critico con modello piccolo e web attivo | `tools.byProvider` che nega `group:web` e `browser` | A |
| Seconda installazione sullo stesso host: `Port 18789 is already in use`, `gateway token mismatch` | Una sola installazione per host, oppure `gateway.port` diverso (rimedio non provato) | A il sintomo, C il rimedio |
| `doctor`: `Different installations` con OpenClaw installato sotto più versioni di Node | Una sola copia usata sia dalla shell sia dal servizio (rimedio non provato) | A il sintomo, C il rimedio |
| Node di distribuzione troppo vecchio | Serve `>=24.16 <25` o `>=26.1` | B |

## Non ancora verificato

- Il plugin Telegram risultava `disabled` nell'elenco dei plugin. Non è stato provato se basti
  `channels.telegram.enabled true` o serva `openclaw plugins enable telegram` (C).

## Backup

Nello script di partenza root creava l'archivio cifrato dentro una cartella dell'assistente e poi la
cancellava. Un processo dell'assistente poteva metterci un link simbolico con il nome previsto e far
sovrascrivere a root un file di sistema.

Correzione: l'archivio in chiaro si legge con i permessi dell'assistente, quello cifrato nasce in una
cartella di root, la cartella di lavoro si cancella come assistente. `scripts/test-jarvis-backup.sh`
fallisce con la versione precedente e passa con la nuova. Un backup creato con questo metodo è stato
decifrato e ripristinato in una cartella di prova (A). L'invio a R2 resta da provare.

Una revisione di sicurezza ha trovato altri due difetti, corretti nello stesso script: il segreto R2
passato con `curl --user` era visibile nell'elenco dei processi (ora passa da stdin; **se lo script
precedente è già stato usato, rigenera il token R2**), e un collegamento a `/dev/zero` poteva far
riempire il disco (ora c'è un tetto di 20 GB, `BACKUP_MAX_KB`).
