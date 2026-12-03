---
title: "Fase 3 · Modello"
fase: 3
milestone: "M04 · Modelli e quota"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 3 · Modello

Obiettivo: un modello forte per la chat e uno economico per battito e automazioni.

## Scelta (issue in M04)

| Opzione | Pro | Contro |
| --- | --- | --- |
| Abbonamento con login (es. ChatGPT, codice dispositivo) | Costo fisso | Condivide la quota con l'uso personale; embedding e trascrizione possono dare 401 |
| Chiave API (es. Anthropic) | Prevedibile per le automazioni | Paghi a consumo |

## Abbonamento ChatGPT · jarvis

Prima attiva, nelle impostazioni di sicurezza di ChatGPT, l'accesso con codice dispositivo per Codex.

```bash
openclaw models auth login --provider openai --method device-code --set-default
openclaw models list --provider openai
openclaw models status
```

## Chiave API · jarvis

Rilancia `openclaw onboard` e scegli il provider con chiave.

## Modelli

I nomi cambiano spesso: prendili **dall'elenco reale** e scrivili in `config/jarvis.env`
(`JARVIS_MODEL_MAIN`, `JARVIS_MODEL_CHEAP`).

```bash
openclaw models set "$JARVIS_MODEL_MAIN"
openclaw agent --session-id prova -m "Rispondi solo con: funziono"
```
