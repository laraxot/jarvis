#!/usr/bin/env bash
# Prova jarvis-backup senza root e senza R2: runuser, openclaw, curl e logger sono finti, age è vero.
set -Eeuo pipefail

REPO=$(cd "$(dirname "$0")/.." && pwd)
T=$(mktemp -d)
trap 'rm -rf "$T"' EXIT
mkdir -p "$T/bin" "$T/home"
export T

cat >"$T/bin/runuser" <<'EOF'
#!/usr/bin/env bash
case $1 in
  -u) shift 3; echo "$1" >>"$T/utente"; exec "$@" ;;   # -u utente -- comando
  -l) exec bash -c "$4" ;;    # -l utente -c comando
esac
exit 2
EOF
cat >"$T/bin/openclaw" <<'EOF'
#!/usr/bin/env bash
while (($#)); do [[ $1 == --output ]] && echo "stato-di-prova" >"$2"; shift; done
EOF
cat >"$T/bin/curl" <<'EOF'
#!/usr/bin/env bash
printf '%s\n' "$@" >"$T/argomenti"
cat >"$T/config"
while (($#)); do [[ $1 == -T ]] && { printf '%s' "$2" >"$T/percorso"; cp "$2" "$T/caricato"; }; shift; done
EOF
printf '#!/bin/sh\nexit 0\n' >"$T/bin/logger"
chmod +x "$T"/bin/*

age-keygen -o "$T/chiave" 2>/dev/null
age-keygen -y "$T/chiave" >"$T/destinatario"
cat >"$T/backup.env" <<EOF
JARVIS_USER=prova
JARVIS_HOME=$T/home
JARVIS_TELEGRAM_ID=1
AGE_RECIPIENT_FILE=$T/destinatario
R2_ACCOUNT=a
R2_BUCKET=b
R2_KEY=k
R2_SECRET=segreto-di-prova
EOF

PATH="$T/bin:$PATH" JARVIS_BACKUP_CONF="$T/backup.env" bash "$REPO/server/root/usr/local/sbin/jarvis-backup"

fallito() { echo "FALLITO: $*" >&2; exit 1; }
[[ $(age -d -i "$T/chiave" "$T/caricato") == stato-di-prova ]] || fallito "l'archivio caricato non si decifra"
[[ $(<"$T/percorso") != "$T/home/"* ]] || fallito "root ha scritto l'archivio nella home dell'assistente"
[[ -z $(find "$T/home" -mindepth 1) ]] || fallito "cartella di lavoro non rimossa"
[[ $(sort "$T/utente" | xargs) == "cat mktemp rm" ]] || fallito "lettura o pulizia fatte da root"
! grep -q segreto-di-prova "$T/argomenti" || fallito "il segreto R2 è negli argomenti di curl"
grep -q segreto-di-prova "$T/config" || fallito "curl non riceve le credenziali"
echo "ok: jarvis-backup"
