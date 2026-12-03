#!/usr/bin/env bash
# Fase 6 (docs/guida/06-identita.md): porta i template di workspace/ nel workspace di OpenClaw.
#
# Regole:
# - SOUL.md e AGENTS.md sono regole: il repo è la fonte, il file sul server viene sostituito
#   (con copia di sicurezza se diverso).
# - USER.md e MEMORY.md sono dati personali: copiati solo se mancano.
# - HEARTBEAT.md non esiste più in OpenClaw: le istruzioni del battito stanno in
#   config/battito.md e si caricano con `openclaw automations scratch <id> --file`.
set -Eeuo pipefail
# shellcheck source=lib.sh
source "$(dirname "$0")/lib.sh"

require_not_root
DEST=${OPENCLAW_WORKSPACE:-$HOME/.openclaw/workspace}
SRC=$REPO_ROOT/workspace
mkdir -p "$DEST/memory"

for f in SOUL.md AGENTS.md; do
  if [[ -f $DEST/$f ]] && ! cmp -s "$SRC/$f" "$DEST/$f"; then
    cp -p "$DEST/$f" "$DEST/$f.bak"
    warn "$f diverso dal repo: copia di sicurezza in $f.bak"
  fi
  install -m 644 "$SRC/$f" "$DEST/$f"
  info "aggiornato $f"
done

for f in USER.md MEMORY.md; do
  if [[ -e $DEST/$f ]]; then
    info "lascio com'è $f (dati personali)"
  else
    install -m 644 "$SRC/$f" "$DEST/$f"
    info "creato $f dal template"
  fi
done

rm -f "$DEST/BOOTSTRAP.md"
info "Su Telegram manda /new e chiedi: «Quali sono le tue linee rosse?»"
