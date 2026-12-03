# Product Brief — Jarvis

## Problem

Jarvis currently has an initial repository seed but no executable product plan, delivery structure, or operational backlog. The owner needs a private assistant platform whose automation is useful without becoming opaque, fragile, or unsafe to recover.

## Vision

Make personal automation feel like a dependable system: conversational at the edge, explicit in the workspace, observable in operation, and recoverable when infrastructure or credentials fail.

## Users and outcomes

The owner can ask for work through Telegram, inspect what happened, safely extend capabilities, and restore the system from a verified backup. Contributors can pick one small story, understand its boundaries, and verify it without rediscovering architecture.

## Initial product slices

1. Gateway and runtime lifecycle
2. Telegram channel and interaction safety
3. Model providers, authentication, and quota
4. Workspace, agents, and durable memory
5. Scheduled automation and heartbeat
6. Extensions and tool permissions
7. Backup and disaster recovery
8. Server and Tailscale security
9. Repository quality, CI, and release process
10. Documentation, observability, and operator experience

## Success measures

- Every roadmap slice has acceptance criteria and an ownerable next action.
- A fresh operator can understand setup, health checks, backup, and recovery from repository documentation.
- Secrets are excluded from source, generated artifacts, GitHub content, and logs.
- At least one restore drill and one failure-mode runbook exist before production claims.

## Risks

The artifact supplied by the user could not be fetched because Claude returned HTTP 403. The plan therefore treats `docs/01.md` and the repository labels as the current evidence and leaves implementation-specific details as explicit follow-up decisions.
