#!/usr/bin/env bash
# Fase 2 (docs/guida/02-openclaw.md): installa OpenClaw con l'utente dell'assistente.
# Entra direttamente con ssh come quell'utente: con `su` i servizi utente di systemd non funzionano.
set -Eeuo pipefail
# shellcheck source=lib.sh
source "$(dirname "$0")/lib.sh"

require_not_root
SRC=$REPO_ROOT/server/user

info "Prefisso npm nell'home e variabili d'ambiente"
mkdir -p "$HOME/.npm-global" /var/tmp/openclaw-compile-cache "$HOME/.local/bin"
npm config set prefix "$HOME/.npm-global"
MARK='# jarvis: openclaw'
if ! grep -qF "$MARK" "$HOME/.profile"; then
  cat >>"$HOME/.profile" <<EOF
$MARK
export PATH="\$HOME/.npm-global/bin:\$HOME/.local/bin:\$PATH"
export NODE_COMPILE_CACHE=/var/tmp/openclaw-compile-cache
export OPENCLAW_NO_RESPAWN=1
EOF
fi
export PATH="$HOME/.npm-global/bin:$HOME/.local/bin:$PATH"

info "Installo o aggiorno OpenClaw"
# --allow-scripts serve da npm 11.16 in poi; con versioni precedenti va omesso
npm install -g openclaw@latest --allow-scripts=openclaw
openclaw --version

info "Override del servizio systemd"
install -D -m 644 "$SRC/.config/systemd/user/openclaw-gateway.service.d/override.conf" \
  "$HOME/.config/systemd/user/openclaw-gateway.service.d/override.conf"
systemctl --user daemon-reload

if systemctl --user cat openclaw-gateway.service >/dev/null 2>&1; then
  openclaw gateway restart
  openclaw gateway status --require-rpc
else
  warn "Servizio non ancora installato. Lancia ora: openclaw onboard --install-daemon"
  warn "Scegli loopback + token, salta i canali, lascia l'agente 'main'."
fi
