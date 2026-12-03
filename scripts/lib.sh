#!/usr/bin/env bash
# Funzioni comuni agli script di Jarvis. Da includere con: source "$(dirname "$0")/lib.sh"

REPO_ROOT=$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)
export REPO_ROOT

info() { printf '\033[1;32m==>\033[0m %s\n' "$*"; }
warn() { printf '\033[1;33m!!\033[0m %s\n' "$*" >&2; }
die() {
  printf '\033[1;31mxx\033[0m %s\n' "$*" >&2
  exit 1
}

# Carica config/jarvis.env e controlla che le variabili richieste ci siano.
load_config() {
  local conf=${JARVIS_CONF:-$REPO_ROOT/config/jarvis.env}
  [[ -f $conf ]] || die "manca $conf: copia config/jarvis.env.example e compilalo"
  # shellcheck source=/dev/null
  source "$conf"
  local var
  for var in "$@"; do
    [[ -n ${!var:-} ]] || die "manca $var in $conf"
  done
}

require_root() { [[ $EUID -eq 0 ]] || die "lancia questo script come root"; }
require_not_root() { [[ $EUID -ne 0 ]] || die "lancia questo script con l'utente dell'assistente, non come root"; }
