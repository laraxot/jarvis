#!/usr/bin/env bash
# Fase 1 (docs/guida/01-server.md): prepara il VPS come root.
# Idempotente: si può rilanciare. Non chiude la sessione SSH in corso.
#
#   git clone https://github.com/laraxot/jarvis.git /root/jarvis
#   cp /root/jarvis/config/jarvis.env.example /root/jarvis/config/jarvis.env  # e compila
#   /root/jarvis/scripts/bootstrap-root.sh
set -Eeuo pipefail
# shellcheck source=lib.sh
source "$(dirname "$0")/lib.sh"

require_root
load_config JARVIS_USER JARVIS_TZ JARVIS_SWAP_SIZE
SRC=$REPO_ROOT/server/root

info "Aggiorno il sistema e installo i pacchetti di base"
export DEBIAN_FRONTEND=noninteractive
apt-get update -q
apt-get full-upgrade -y -q
apt-get install -y -q ufw unattended-upgrades sqlite3 age ffmpeg curl python3-venv apparmor-utils
timedatectl set-timezone "$JARVIS_TZ"

info "Utente $JARVIS_USER senza sudo"
if ! id "$JARVIS_USER" >/dev/null 2>&1; then
  adduser --disabled-password --gecos "" "$JARVIS_USER"
fi
if id -nG "$JARVIS_USER" | grep -qw sudo; then
  die "$JARVIS_USER è nel gruppo sudo: toglilo prima di continuare"
fi
install -d -m 700 -o "$JARVIS_USER" -g "$JARVIS_USER" "/home/$JARVIS_USER/.ssh"
if [[ ! -s /home/$JARVIS_USER/.ssh/authorized_keys ]]; then
  install -m 600 -o "$JARVIS_USER" -g "$JARVIS_USER" /root/.ssh/authorized_keys "/home/$JARVIS_USER/.ssh/authorized_keys"
fi
loginctl enable-linger "$JARVIS_USER"

info "SSH solo con chiave"
install -m 644 "$SRC/etc/ssh/sshd_config.d/00-jarvis.conf" /etc/ssh/sshd_config.d/00-jarvis.conf
sshd -t
systemctl reload ssh

info "Firewall: tutto chiuso tranne SSH con limite"
ufw default deny incoming
ufw default allow outgoing
ufw limit 22/tcp
ufw --force enable

info "Aggiornamenti automatici"
install -m 644 "$SRC/etc/apt/apt.conf.d/20auto-upgrades" /etc/apt/apt.conf.d/20auto-upgrades
install -m 644 "$SRC/etc/apt/apt.conf.d/52jarvis-unattended" /etc/apt/apt.conf.d/52jarvis-unattended

info "Swap da $JARVIS_SWAP_SIZE"
if ! swapon --show=NAME --noheadings | grep -qx /swapfile; then
  [[ -f /swapfile ]] || fallocate -l "$JARVIS_SWAP_SIZE" /swapfile
  chmod 600 /swapfile
  mkswap /swapfile >/dev/null
  swapon /swapfile
fi
grep -q '^/swapfile ' /etc/fstab || echo '/swapfile none swap sw 0 0' >>/etc/fstab
install -m 644 "$SRC/etc/sysctl.d/99-jarvis-swap.conf" /etc/sysctl.d/99-jarvis-swap.conf
sysctl --system >/dev/null

info "Node 24"
if ! command -v node >/dev/null || [[ $(node --version) != v24.* ]]; then
  curl -fsSL https://deb.nodesource.com/setup_24.x | bash -
  apt-get install -y -q nodejs
fi
node --version

info "Profilo AppArmor per Chromium (fase 11)"
sed "s/@JARVIS_USER@/$JARVIS_USER/g" "$SRC/etc/apparmor.d/jarvis-chromium" >/etc/apparmor.d/jarvis-chromium
apparmor_parser -r /etc/apparmor.d/jarvis-chromium

info "Backup (fase 8): installo script e timer"
install -m 700 "$SRC/usr/local/sbin/jarvis-backup" /usr/local/sbin/jarvis-backup
install -m 644 "$SRC/etc/systemd/system/jarvis-backup.service" /etc/systemd/system/
install -m 644 "$SRC/etc/systemd/system/jarvis-backup.timer" /etc/systemd/system/
install -d -m 700 /etc/jarvis
systemctl daemon-reload
if [[ -f /etc/jarvis/backup.env ]]; then
  systemctl enable --now jarvis-backup.timer
else
  warn "Timer di backup non attivato: manca /etc/jarvis/backup.env (vedi docs/guida/08-backup.md)"
fi

info "Fatto. Prova da un SECONDO terminale: ssh $JARVIS_USER@${JARVIS_IP:-IP}"
warn "Il riavvio serve se il kernel è stato aggiornato: controlla /var/run/reboot-required"
