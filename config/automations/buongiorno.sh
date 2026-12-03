#!/usr/bin/env bash
# Automazione «Buongiorno»: riepilogo alle 08:00 su Telegram, sessione isolata, modello economico.
# Sintassi verificata su OpenClaw 2026.12.1: `automations create "<cron>" "<messaggio>" [opzioni]`.
set -Eeuo pipefail
# shellcheck source=../../scripts/lib.sh
source "$(dirname "$0")/../../scripts/lib.sh"
load_config JARVIS_TZ JARVIS_TELEGRAM_ID JARVIS_MODEL_CHEAP

openclaw automations create "0 8 * * *" \
  "Scrivimi un buongiorno breve con le tre cose più utili da sapere oggi." \
  --name "Buongiorno" \
  --tz "$JARVIS_TZ" \
  --session isolated \
  --model "$JARVIS_MODEL_CHEAP" \
  --announce --channel telegram --to "$JARVIS_TELEGRAM_ID"

openclaw automations list
