# Sicurezza

Jarvis ha accesso a shell, canali di chat e, in prospettiva, posta e repository.
Un errore o un testo malevolo letto dall'assistente può fare danni reali.

## Modello di minaccia

| Superficie | Rischio | Difesa |
| --- | --- | --- |
| Testo di terzi (mail, pagine, issue) | Prompt injection | Linee rosse in `workspace/AGENTS.md`; conferma per ogni azione esterna |
| Telegram | Estranei che scrivono al bot | `dmPolicy allowlist`, gruppi disattivati, `ownerAllowFrom` |
| Pannello di controllo | Esposizione su internet | Gateway su loopback, solo Tailscale Serve, Funnel spento |
| Server | Accesso SSH, escalation | Solo chiave, ufw, utente senza sudo, aggiornamenti automatici |
| Token e chiavi | Furto o pubblicazione | File con permessi 600 fuori dal workspace; mai nel repo |
| Backup | Archivio rubato | Cifratura age; la chiave privata non lascia il PC di Marco |
| Regole dell'assistente | L'agente le modifica | Controllo di integrità con timer di root (issue in M07) |
| Browser | Fuga dalla sandbox | Profilo AppArmor, mai `--no-sandbox` |

## Regole

- Il repository è pubblico: nessun segreto, nessun dato personale compilato (`USER.md`, `MEMORY.md` restano sul server).
- Permessi minimi: ogni token esterno è limitato al singolo progetto o bucket e ha una scadenza.
- Ogni allargamento dei permessi dell'assistente passa da una issue con etichetta `type:security`.

## Segnalare un problema

Non aprire una issue pubblica per una vulnerabilità: usa
[Security advisories](https://github.com/laraxot/jarvis/security/advisories/new).
