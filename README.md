# Jarvis

Assistente personale di Marco, sempre acceso su un VPS, raggiungibile da Telegram e da un pannello privato.
Il motore è [OpenClaw](https://docs.openclaw.ai/); questo repository contiene tutto ciò che serve per
ricostruirlo da zero: configurazione di sistema, script, regole dell'assistente, guida e roadmap.

## Come è fatto

| Livello | Cosa | Dove nel repo |
| --- | --- | --- |
| Canali | Telegram dal telefono, pannello web dal PC | `docs/guida/04-telegram.md`, `05-tailscale.md` |
| Gateway | OpenClaw su `127.0.0.1`, utente Linux senza sudo | `scripts/bootstrap-user.sh`, `server/user/` |
| Cervello | Modello principale + modello economico per il lavoro di fondo | `docs/guida/03-modello.md` |
| Memoria | `SOUL.md`, `USER.md`, `AGENTS.md`, `MEMORY.md` | `workspace/` |
| Iniziativa | Battito e automazioni a orario | `config/battito.md`, `config/automations/` |
| Protezione | Firewall, Tailscale, backup cifrato con age su R2 | `server/root/`, `docs/guida/08-backup.md` |

Lo schema completo è in [docs/architettura.md](docs/architettura.md).

## Struttura

```text
config/      esempi di parametri (i file reali .env non vanno mai in git)
docs/        guida per fasi, architettura, decisioni (ADR), problemi noti
scripts/     installazione idempotente e strumenti per GitHub
server/      file di sistema da installare: root/ come root, user/ nell'home dell'assistente
workspace/   template del workspace OpenClaw
.github/     CI, template, label e roadmap come dati
```

## Avvio rapido

1. Leggi [docs/guida/README.md](docs/guida/README.md): ogni fase dice su quale macchina va lanciato ogni comando.
2. Sul server, come root: `scripts/bootstrap-root.sh`.
3. Con l'utente dell'assistente: `scripts/bootstrap-user.sh`, poi `openclaw onboard --install-daemon`.
4. Telegram: `scripts/configure-telegram.sh pairing`, poi `allowlist`.
5. Regole: `scripts/deploy-workspace.sh`.

## Roadmap

10 milestone, 100 issue: [milestone](https://github.com/laraxot/jarvis/milestones).
Sono generate da [.github/roadmap.json](.github/roadmap.json) con `scripts/github/seed-roadmap.py`.

## Regole del repository

- Si lavora sul branch `dev`; ogni commit cita la issue di riferimento.
- Nessun segreto nel repository: solo file `.example`.
- Niente git hooks: i controlli girano in GitHub Actions.
- Regole complete per agenti AI: [AGENTS.md](AGENTS.md). Sicurezza: [SECURITY.md](SECURITY.md).

## Fonti

- Documentazione ufficiale di OpenClaw: <https://docs.openclaw.ai/>
- Guida di partenza «Il tuo Jarvis»: <https://claude.ai/artifact/KPZNUCgfNrtb4WFZXWgx78>
- Verifica dei comandi su OpenClaw 2026.12.1: [docs/fonti.md](docs/fonti.md)

## Confini
Assistente personale OpenClaw: guida, script e second brain; nessun dato applicativo Laraxot.

## Documentazione
Manuali per tipo di utente in [`docs/manuals/`](docs/manuals/).
