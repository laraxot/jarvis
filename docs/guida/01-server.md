---
title: "Fase 1 · Server"
fase: 1
milestone: "M02 · Server e hardening"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 1 · Server

Obiettivo: un VPS Ubuntu 24.04 raggiungibile solo con chiave, con firewall chiuso, aggiornamenti
automatici, swap e Node 24, più un utente senza sudo per l'assistente.

## Taglia

8 GB di RAM: il Gateway può superare i 4 GB nei picchi. 4 vCPU e 80 GB di disco bastano.
Verifica il prezzo sul listino del fornitore prima di ordinare (issue in M02).

## 1. Chiave SSH dedicata · PC

```bash
ssh-keygen -t ed25519 -f ~/.ssh/jarvis -C jarvis
cat ~/.ssh/jarvis.pub   # da incollare nel pannello del fornitore alla creazione del server
ssh -i ~/.ssh/jarvis root@IP_DEL_SERVER
```

## 2. Bootstrap · root

```bash
apt-get update && apt-get install -y git
git clone https://github.com/laraxot/jarvis.git /root/jarvis
cd /root/jarvis
cp config/jarvis.env.example config/jarvis.env && nano config/jarvis.env
scripts/bootstrap-root.sh
```

Lo script, rilanciabile, fa nell'ordine:

1. aggiorna il sistema e installa `ufw unattended-upgrades sqlite3 age ffmpeg curl python3-venv`;
2. crea l'utente dell'assistente **senza sudo**, gli copia la chiave e attiva il *linger*
   (il servizio utente resta acceso senza login);
3. installa `server/root/etc/ssh/sshd_config.d/00-jarvis.conf` (solo chiave), controlla con `sshd -t` e ricarica;
4. firewall: tutto chiuso in ingresso, `ufw limit 22/tcp`;
5. aggiornamenti automatici con riavvio alle 04:30, anche per NodeSource e Tailscale;
6. swap da 4 GB con `vm.swappiness=10`;
7. Node 24 da NodeSource;
8. profilo AppArmor per Chromium (serve alla fase 10) e unità del backup (attivate nella fase 8).

> **Non chiudere la sessione aperta.** Prova prima l'accesso da un secondo terminale:
> `ssh -i ~/.ssh/jarvis jarvis@IP_DEL_SERVER`. `ufw limit` blocca per un po' chi apre molte
> connessioni di fila: negli script raggruppa i comandi in una sola connessione.

## Verifica

```bash
sudo -l -U jarvis          # root: deve dire che jarvis non può usare sudo
ufw status verbose         # root: solo 22/tcp LIMIT
swapon --show; node --version
```
