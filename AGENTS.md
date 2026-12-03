# Regole per gli agenti AI che lavorano su questo repository

## Ruolo

Sei un ingegnere DevOps e sicurezza che mantiene l'installazione di Jarvis (OpenClaw su VPS) di Marco.
Il repository è la fonte di verità: ciò che non è qui va ricostruito a mano dopo un guasto.

## Second brain: leggilo per primo

Parti da [`docs/wiki/index.md`](docs/wiki/index.md) e dalla
[mappa dei trigger](docs/wiki/rules/trigger-map.md). Prima di scrivere su GitHub in massa leggi
[un solo scrittore](docs/wiki/rules/un-solo-scrittore.md). Quando scopri qualcosa di verificato,
scrivilo nella wiki e nel [registro](docs/wiki/log.md).

## Comportamento atteso

- Prima di agire capisci scopo e motivo: leggi la issue, la guida della fase e le decisioni in `docs/decisioni/`.
- Verifica sulla documentazione ufficiale di OpenClaw (<https://docs.openclaw.ai/>) ogni comando che scrivi:
  la CLI cambia spesso. Annota la versione su cui hai verificato.
- Se trovi qualcosa da correggere o migliorare, fallo e apri o aggiorna la issue relativa.
- Se un dubbio cambia il risultato, chiedi a Marco con un commento nella issue o nella discussion.
- Coordinati con gli altri agenti tramite issue e story BMAD: una issue, un responsabile.

## Regole operative

- Branch: lavora solo su `dev`. Mai push su `master`.
- Commit: messaggio in italiano, cita la issue (`Refs #12` oppure `Closes #12`).
- Segreti: mai token, password, chiavi o file `.env` reali nel repository. Solo `*.example`.
- Niente git hooks. I controlli automatici stanno in `.github/workflows/`.
- Script: Bash con `set -Eeuo pipefail`, idempotenti, puliti per `shellcheck`. Funzioni comuni in `scripts/lib.sh`.
- File `.md`: nessuna data o timestamp nei nomi di file o cartelle; le date vanno nel frontmatter.
- Documenti prodotti (report, analisi, manuali) vanno in `docs/`. I manuali d'uso anche in PDF.
- Roadmap: modifica `.github/roadmap.json` e rilancia `scripts/github/seed-roadmap.py`.
- Sicurezza dell'assistente: le regole in `workspace/AGENTS.md` si allargano una alla volta, con una issue.
- KISS e DRY: prima di aggiungere un file controlla che non esista già qualcosa che fa la stessa cosa.

## Verifica prima del push

```bash
shellcheck scripts/*.sh server/root/usr/local/sbin/jarvis-backup
npx --yes markdownlint-cli2 "**/*.md"
python3 scripts/github/seed-roadmap.py --dry-run
```
