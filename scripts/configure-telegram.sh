#!/usr/bin/env bash
# Fase 4 (docs/guida/04-telegram.md): collega il bot Telegram in modo stretto.
#
#   scripts/configure-telegram.sh pairing     # primo passo: chiede il token, risponde con l'ID
#   scripts/configure-telegram.sh allowlist   # secondo passo: solo JARVIS_TELEGRAM_ID
set -Eeuo pipefail
# shellcheck source=lib.sh
source "$(dirname "$0")/lib.sh"

require_not_root
TOKEN_FILE=$HOME/.openclaw/secrets/telegram_token

case ${1:-} in
  pairing)
    install -d -m 700 "$HOME/.openclaw/secrets"
    if [[ ! -s $TOKEN_FILE ]]; then
      read -rsp "Token del bot (non viene mostrato): " TOKEN
      echo
      [[ -n $TOKEN ]] || die "token vuoto"
      (umask 077 && printf '%s' "$TOKEN" >"$TOKEN_FILE")
      unset TOKEN
    fi
    chmod 600 "$TOKEN_FILE"
    openclaw config set channels.telegram.enabled true --strict-json
    openclaw config set channels.telegram.tokenFile "$TOKEN_FILE"
    openclaw config set channels.telegram.groupPolicy disabled
    openclaw config set channels.telegram.dmPolicy pairing
    openclaw gateway restart
    openclaw channels status --probe
    info "Scrivi al bot: ti risponde con il tuo ID. Mettilo in JARVIS_TELEGRAM_ID e lancia: $0 allowlist"
    ;;
  allowlist)
    load_config JARVIS_TELEGRAM_ID
    [[ $JARVIS_TELEGRAM_ID =~ ^[0-9]+$ ]] || die "JARVIS_TELEGRAM_ID deve essere numerico"
    openclaw config set channels.telegram.allowFrom "[\"$JARVIS_TELEGRAM_ID\"]" --strict-json
    openclaw config set channels.telegram.dmPolicy allowlist
    openclaw config set commands.ownerAllowFrom "[\"telegram:$JARVIS_TELEGRAM_ID\"]" --strict-json
    openclaw config set bindings '[{"agentId":"main","match":{"channel":"telegram","accountId":"default"}}]' --strict-json
    openclaw gateway restart
    openclaw channels status --probe
    info "Prova da un altro account Telegram: il bot deve restare muto."
    ;;
  *)
    die "uso: $0 pairing|allowlist"
    ;;
esac
