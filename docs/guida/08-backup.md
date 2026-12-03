---
title: "Fase 8 · Backup cifrato"
fase: 8
milestone: "M09 · Backup e ripristino"
verificato_su: "OpenClaw 2026.12.1 (documentazione)"
aggiornato: 2026-12-03
---

# Fase 8 · Backup cifrato

Lo stato di OpenClaw contiene conversazioni e credenziali. Il server conosce solo la chiave
**pubblica** age: un archivio rubato resta illeggibile.

## 1. Chiave · PC

```bash
age-keygen -o jarvis-backup.key   # conservala offline: senza, i backup non si aprono più
```

## 2. Cloudflare R2 · PC (azione di Marco)

Crea un bucket, una regola che cancella gli oggetti più vecchi di 30 giorni e un token R2 limitato
a quel bucket.

## 3. Configura · root

```bash
install -d -m 700 /etc/jarvis
echo "age1...chiave-pubblica" > /etc/jarvis/age-recipient.txt
install -m 600 /root/jarvis/config/backup.env.example /etc/jarvis/backup.env
nano /etc/jarvis/backup.env
/root/jarvis/scripts/bootstrap-root.sh          # ora attiva anche il timer
systemctl start jarvis-backup.service
journalctl -t jarvis-backup -n 5
```

Lo script `jarvis-backup`:

1. crea l'archivio con `openclaw backup create --verify`;
2. lo cifra con age;
3. lo carica su R2 tramite l'endpoint S3 (l'API normale rifiuta gli archivi grandi con 413);
4. in caso di errore avvisa su Telegram.

## 4. Prova il ripristino · PC

Un backup mai ripristinato è solo una speranza.

```bash
age -d -i jarvis-backup.key -o ripristino.tar.gz jarvis-AAAA-MM-GG_HHMM.tar.gz.age
openclaw backup restore ripristino.tar.gz --target ./ripristino-prova
```

## Da valutare

OpenClaw 2026.12 ha backup offsite nativi (`openclaw backup enable --to offsite --every 24h`).
Prima di sostituire lo script serve verificare cifratura e destinazioni supportate (issue in M09).
