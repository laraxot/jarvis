---
title: "Fasi 10-11 · Vocali, browser e integrazioni"
fase: 10-11
milestone: "M10 · Estensioni e integrazioni"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fasi 10-11 · Vocali, browser e integrazioni (facoltative)

## Vocali

Prima prova senza configurare nulla: se il provider trascrive, funziona già. Se dà errori:

```bash
# jarvis
python3 -m venv ~/.local/share/trascrizione/venv
# av<17: con av 19 faster-whisper 1.2.1 fallisce (open() ... 'metadata_errors')
~/.local/share/trascrizione/venv/bin/pip install faster-whisper 'av<17'
install -m 700 ~/jarvis/server/user/.local/bin/trascrivi-vocale ~/.local/bin/trascrivi-vocale
PY=~/.local/share/trascrizione/venv/bin/python
openclaw config set tools.media.models \
  "[{\"type\":\"cli\",\"command\":\"$PY\",\"args\":[\"$HOME/.local/bin/trascrivi-vocale\",\"{{AttachmentPath}}\"],\"capabilities\":[\"audio\"],\"timeoutSeconds\":180}]" \
  --strict-json
```

`large-v3-turbo` su CPU riconosce bene l'italiano; i modelli piccoli sbagliano troppo.
La frase di contesto (`initial_prompt`) evita che i vocali brevi vengano presi per un'altra lingua.

## Browser

Il profilo AppArmor è già installato da `bootstrap-root.sh`. **Mai `--no-sandbox`.**

```bash
# root: librerie di Chromium
apt-get install -y libnss3 libnspr4 libatk1.0-0t64 libatk-bridge2.0-0t64 libcups2t64 libasound2t64 \
  libgbm1 libdrm2 libxkbcommon0 libxcomposite1 libxdamage1 libxfixes3 libxrandr2 libxext6 \
  libx11-xcb1 libxshmfence1 libpango-1.0-0 libcairo2 libatspi2.0-0t64 fonts-liberation
# jarvis
npx -y playwright install chromium
openclaw browser doctor
```

## Altre integrazioni

| Cosa | Come | Attenzione |
| --- | --- | --- |
| Posta | Prima sola lettura con password per app | Invio solo con conferma; SMTP sulla 587 (la 465 è spesso bloccata) |
| Agente per il codice | Claude Code con l'utente dell'assistente, un repo alla volta con lock | Solo branch `dev`; token GitHub fine-grained a permessi minimi |
| BMAD | Jarvis legge le story e apre issue | Non modifica codice senza richiesta |
| Secondo agente | Per un'altra persona | Sullo stesso Gateway c'è un solo confine di fiducia: per chi non si fida, server separati |
