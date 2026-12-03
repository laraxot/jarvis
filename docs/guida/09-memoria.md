---
title: "Fase 9 · Memoria locale"
fase: 9
milestone: "M07 · Identità, regole e memoria"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 9 · Memoria locale (facoltativa)

La ricerca in memoria usa gli embedding. Con il login di un abbonamento possono dare 401 a periodi.
Soluzione: embedding locali, senza chiavi né scadenze.

## Opzione consigliata: provider `local` · jarvis

Dalla versione 2026.12 OpenClaw gestisce da solo un server llama.cpp per gli embedding.

```bash
openclaw onboard          # una volta: configura il plugin llama.cpp
openclaw config set memory.search.provider local
openclaw gateway stop --force   # i comandi `memory` richiedono il Gateway fermo
openclaw memory index --force --agent main
openclaw memory status --deep --agent main
openclaw gateway start
```

## Alternativa: llama-server dedicato

Se il provider `local` non basta, si può usare un `llama-server` con un modello piccolo
(es. EmbeddingGemma 300M, circa 400 MB di RAM) esposto su `127.0.0.1` e collegato come
`openai-compatible` (`memory.search.remote.baseUrl`). Il confronto è una issue in M07.

Senza alcun provider di embedding la memoria usa solo la ricerca per parole chiave.

Documentazione: [Memoria](https://docs.openclaw.ai/concepts/memory).
