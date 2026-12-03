---
title: "ADR 0003 · Pannello raggiungibile solo via Tailscale"
stato: accettata
aggiornato: 2026-12-03
---

# ADR 0003 · Pannello raggiungibile solo via Tailscale

## Contesto

Il pannello di controllo permette di cambiare tutto. Esporlo su internet aumenta molto la superficie d'attacco.

## Decisione

Gateway su loopback, accesso dal pannello tramite Tailscale Serve, Funnel sempre spento, nessuna porta aperta oltre SSH.

## Conseguenze

Serve Tailscale su ogni dispositivo da cui si vuole aprire il pannello. Telegram resta raggiungibile perché usa connessioni in uscita.
