---
title: "Un solo scrittore sulla roadmap"
type: rule
tags: [second-brain, agenti, github, coordinamento]
aggiornato: 2026-12-03
qmd: "jarvis doppioni milestone issue discussion agenti paralleli"
---

# Un solo scrittore sulla roadmap

## Cosa è successo

La stessa richiesta è arrivata a più agenti insieme. Ognuno ha creato la sua roadmap: milestone con
lo stesso codice e nomi diversi, milestone rimaste vuote, issue e discussion segnaposto con titoli
generati («work item N») e `\n` visibili nel testo.

## Regole

1. La fonte è `.github/roadmap.json`; si carica solo con `scripts/github/seed-roadmap.py`.
   Niente script di popolamento paralleli.
2. Prima di scrivere in massa controlla chi altro sta lavorando:
   `pgrep -af 'populate|seed-roadmap'` e gli ultimi elementi creati con `gh issue list`.
3. Se qualcun altro sta scrivendo, scegli un lavoro diverso. Non cancellare il lavoro altrui:
   segnalalo in una issue.
4. Una issue deve dire un risultato verificabile. Un titolo che cambia solo per il numero non lo è.
5. Nei corpi passati a `gh` usa un file (`--body-file`) o `$'...'`: tra virgolette normali `\n`
   resta scritto così com'è.

## Pulizia (solo quando nessuno sta scrivendo)

- Chiudi (non cancellare) issue e discussion segnaposto.
- Elimina le milestone rimaste vuote.
- Tieni lo schema `M01`...`M10` di `roadmap.json`.
