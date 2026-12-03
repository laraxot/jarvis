# Epics and roadmap mapping

Each epic maps to one GitHub milestone. Each milestone receives ten issues and ten discussions: issues are executable work; discussions capture design, evidence, decisions, and operator feedback. Stories remain small enough for one agent session and are tracked by count.

1. **Gateway and runtime** — lifecycle, health, logging, configuration, failure handling. Requirements: FR-001–003, NFR-002.
2. **Telegram interaction** — authorization, commands, responses, rate limits, safety. Requirements: FR-004–005, NFR-001, NFR-007.
3. **Models and quota** — provider adapters, credentials, fallback, quotas, diagnostics. Requirements: FR-006, NFR-002, NFR-006.
4. **Workspace and memory** — identity, agents, precedence, Hindsight capture, privacy. Requirements: FR-007, FR-009, NFR-007.
5. **Automation and heartbeat** — schedules, idempotency, retries, timeouts, failure signals. Requirements: FR-008, NFR-004.
6. **Extensions and permissions** — browser, voice, mail, code adapters and tool policy. Requirements: FR-005, NFR-001.
7. **Backup and recovery** — encryption, retention, integrity checks, restore drill. Requirements: FR-010–011, NFR-003.
8. **Server and Tailscale security** — SSH, firewall, private access, hardening, incident response. Requirements: FR-012, NFR-001.
9. **Repository quality and CI** — structure, checks, release flow, dependency and change hygiene. Requirements: FR-013–014, NFR-005.
10. **Documentation and observability** — runbooks, metrics, dashboards, operator UX, audit trail. Requirements: FR-002, FR-013–014, NFR-002, NFR-004.

## Dependency order

Milestones 1–3 establish runtime and interaction; 4–6 depend on their contracts; 7–8 harden recovery and infrastructure; 9–10 make delivery and operation repeatable. Cross-cutting security and privacy acceptance criteria apply to every milestone.
