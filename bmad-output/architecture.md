# Architecture — Jarvis

## System Overview

Telegram and scheduled jobs enter through the gateway. The gateway applies workspace context and tool permissions, calls channel/model/extension adapters, emits structured diagnostics, and delegates recovery and infrastructure checks to operational modules. External state and secrets remain outside the repository.

## Architecture Pattern

Modular monolith with explicit ports and adapters around one gateway process.

## Shape

Use a modular monolith around a single gateway process, with adapters for Telegram, model providers, tools, storage, scheduled jobs, and operational checks. Keep integration boundaries explicit so a capability can be disabled without breaking the core runtime.

## Components

- **Gateway:** lifecycle, request context, routing, health, and structured logging.
- **Channel adapter:** Telegram transport, authorization, rate limits, and response formatting.
- **Model adapter:** provider selection, credentials, quotas, retries, and redaction.
- **Workspace/memory:** deterministic file loading, second-brain capture, and decision context.
- **Automation:** scheduler, heartbeat, job state, timeout, retry, and idempotency.
- **Extension boundary:** permission-checked adapters for browser, voice, mail, and code.
- **Recovery/operations:** backup, restore verification, server checks, Tailscale, and runbooks.

## Data Model

The initial domain records are `RequestContext` (actor, correlation ID, permissions), `Job` (schedule, state, timeout, retry policy), `ProviderAccount` (provider reference and external secret handle), `WorkspaceDocument` (versioned path and precedence), `ToolInvocation` (requested capability, approval, result, redacted audit data), and `RecoveryPoint` (encrypted artifact, integrity status, restore evidence). Runtime secrets are references only; secret values never enter these records or Git.

## ADRs

### ADR-001: Modular monolith first

**Context:** the repository is a small seed and operational complexity is a risk. **Decision:** keep one deployable gateway with narrow internal adapters. **Consequences:** simpler deployment and tracing; module boundaries must be enforced by convention and tests. **Alternative rejected:** microservices, because it adds failure modes before product behavior exists.

### ADR-002: JSON-shaped contracts and structured errors

**Context:** Telegram, jobs, and external providers need consistent diagnostics. **Decision:** use explicit JSON-shaped internal results with stable error codes and redacted details. **Consequences:** easier automation and logs; adapters must translate provider-specific failures.

### ADR-003: Files are the initial workspace source of truth

**Context:** the current project is repository/document centered. **Decision:** keep instructions, configuration templates, and durable operational notes in versioned files; keep secrets external. **Consequences:** reviewable changes and easy bootstrap; large mutable runtime state must not be committed.

### ADR-004: Least privilege at every tool boundary

**Context:** an assistant can cause external side effects. **Decision:** every tool declares permissions and the gateway checks them before execution. **Consequences:** safer defaults and clearer approval flows; new tools require explicit policy work.

### ADR-005: Verified encrypted backups

**Context:** personal automation is only useful if recoverable. **Decision:** encrypt backups, verify integrity, and run restore drills. **Consequences:** recovery is measurable; backup success without restore verification is not considered done.

## Security and DevOps

Use external secret injection, redaction at logging boundaries, SSH key-only access where possible, host firewall defaults, Tailscale for private administration, pinned/reviewed dependencies, CI checks, health probes, and documented rollback. No deployment story is complete without an operator runbook.

## Coverage matrix

| Requirements | Design coverage |
| --- | --- |
| FR-001–003, FR-013 | Gateway, repository quality, ADR-001/002 |
| FR-004–006 | Channel/model adapters, ADR-002/004 |
| FR-007–009 | Workspace/memory/automation, ADR-003 |
| FR-010–012 | Recovery/operations, ADR-005 and security plan |
| FR-014 | GitHub roadmap and traceability conventions |
| NFR-001, NFR-007 | ADR-003/004, redaction and privacy policies |
| NFR-002, NFR-004 | Gateway health and automation contracts |
| NFR-003 | ADR-005 and restore drill |
| NFR-005, NFR-006 | Modular boundaries, structured contracts, CI verification |
