---
title: "ADR 0004 · Backup cifrato con age su Cloudflare R2"
stato: accettata
aggiornato: 2026-12-03
---

# ADR 0004 · Backup cifrato con age su Cloudflare R2

## Contesto

Lo stato contiene conversazioni e credenziali; un backup sul server stesso non protegge dal guasto del server.

## Decisione

Backup notturno con `openclaw backup create --verify`, cifrato con la chiave pubblica age, caricato su R2 con scadenza a 30 giorni. La chiave privata resta sul PC.

## Conseguenze

Perdere la chiave privata rende inutili tutti i backup. Il backup offsite nativo di OpenClaw 2026.12 va valutato come sostituto (M09).
