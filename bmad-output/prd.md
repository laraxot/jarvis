# Product Requirements Document — Jarvis

## Executive Summary

Jarvis will be a private, recoverable automation platform with a Telegram edge, explicit tool permissions, durable workspace context, and operator-grade recovery.

## Project Overview

The system starts as a modular monolith around a gateway and grows through adapter-bound capabilities. GitHub milestones, issues, and discussions are the delivery and decision record.

## Product boundary

Jarvis is a private automation platform composed of a gateway, a Telegram interaction layer, model access, a structured workspace/memory, scheduled automation, extensions, and secure operational infrastructure.

## Functional Requirements

### Gateway and runtime

- **FR-001 MUST:** start, stop, restart, and report health for the Jarvis gateway.
- **FR-002 MUST:** expose structured logs and a correlation identifier for each request or job.
- **FR-003 SHOULD:** support safe configuration reload without losing active work.

### Interaction and models

- **FR-004 MUST:** receive Telegram commands/messages and return bounded, attributable responses.
- **FR-005 MUST:** apply explicit tool permissions before executing external actions.
- **FR-006 MUST:** select configured model providers and surface authentication/quota failures clearly.

### Workspace and automation

- **FR-007 MUST:** load workspace identity, agent instructions, and memory using deterministic precedence.
- **FR-008 MUST:** run scheduled jobs and heartbeat checks with idempotent retry behavior.
- **FR-009 SHOULD:** record decisions and durable findings in the second brain without storing secrets.

### Recovery and operations

- **FR-010 MUST:** create encrypted backups and verify their integrity.
- **FR-011 MUST:** document and exercise restoration of a known recovery point.
- **FR-012 MUST:** provide server, SSH, firewall, and Tailscale hardening checks.

### Repository quality

- **FR-013 MUST:** keep setup, configuration, CI, security, and operations documented in the repository.
- **FR-014 SHOULD:** maintain issue/milestone/discussion traceability from requirement to delivery work.

## Non-Functional Requirements

- **NFR-001 Security MUST:** secrets are redacted from logs and excluded from GitHub content; access uses least privilege.
- **NFR-002 Reliability MUST:** health checks distinguish unavailable dependencies from application failure and return actionable diagnostics.
- **NFR-003 Recovery MUST:** a documented restore drill proves that the latest verified backup is usable.
- **NFR-004 Operability MUST:** every scheduled job has an owner, cadence, timeout, retry policy, and failure signal.
- **NFR-005 Maintainability MUST:** each story owns a narrow file/module scope and includes verification guidance.
- **NFR-006 Performance SHOULD:** interactive responses begin streaming or acknowledge receipt within 2 seconds when dependencies are available.
- **NFR-007 Privacy MUST:** retain only data required for the requested automation and document retention behavior.

## Success Metrics

- Ten roadmap epics are represented in GitHub with executable work and decision discussions.
- A new operator can follow setup, health, backup, and restore documentation without tribal knowledge.
- A verified restore drill succeeds from a documented recovery point.

## Assumptions

- The first deployment is single-owner and self-hosted.
- Telegram, model providers, Tailscale, and the host remain external dependencies.
- The repository may evolve from documentation-first planning into implementation as stories are accepted.

## Out of Scope

- Multi-tenant SaaS, foundation-model training, replacing Telegram, or committing secrets.

## User Stories

- As the owner, I want to ask Jarvis for an automation through Telegram so that routine work is handled from one private channel.
- As an operator, I want health, backup, and restore evidence so that failures are recoverable rather than mysterious.
- As a contributor, I want one small story with explicit scope so that changes can be reviewed and merged safely.

## Priority and traceability

FR-001–FR-002, FR-004–FR-005, FR-007–FR-008, FR-010–FR-013, and NFR-001–NFR-005 are Must items for a safe foundation. FR-003, FR-006, FR-009, FR-014, and NFR-006 are Should items. The ten roadmap milestones map one-to-one to the ten product slices in `epics.md`.

## Acceptance strategy

Each issue must state its scope, acceptance criteria, verification method, and rollback or safety note where it can change data, credentials, networking, or runtime behavior.
