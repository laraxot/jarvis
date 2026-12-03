# Project Context — jarvis

> The project **constitution**. This document is loaded by every BMAD planning skill
> so they all share the same ground truth. Keep it tight, current, and authoritative.
> When a major decision changes scope, update this file and append the change to
> `decision-log.md`.

- **Track:** enterprise  _(quick-flow | bmad-method | enterprise)_
- **Created:** 2026-12-03T15:59:36Z

---

## Project Goal

Jarvis is a private, auditable personal automation platform: a Telegram-facing gateway that coordinates an assistant workspace, model access, scheduled automations, extensions, backups, and secure server operations. Done means the repository contains a traceable roadmap and the platform can be evolved safely through small, testable stories.

## Primary Users

- The owner/operator, who needs reliable personal automation and observability.
- Contributors, who need explicit boundaries, acceptance criteria, and reproducible operations.
- Administrators, who need secure access, backups, recovery, and least-privilege controls.

## Scope

Gateway and runtime, Telegram interaction, model/authentication/quota, workspace and memory, automation, extensions, backups/recovery, server hardening, Tailscale networking, repository quality, and documentation/operations.

## Core Constraints

- The existing repository is the source of truth; changes must remain small and reviewable.
- Secrets must never be committed or exposed in issues, discussions, logs, or examples.
- The default branch is `dev`; production-impacting changes require explicit review.
- Delivery is count-based and story-sized; no story points, velocity, or burndown.
- Security, backup, recovery, and operability are first-class requirements.

## Non-Goals

Building a general-purpose SaaS assistant, replacing Telegram, training foundation models, collecting unnecessary personal data, or adding infrastructure without an operational owner and recovery path.

## Key Stakeholders / Roles

The repository owner is product owner and security approver. Contributors implement scoped stories. Reviewers validate acceptance criteria, operational safety, and documentation. Automation may prepare changes but must not silently deploy them.

## Glossary

- **Gateway:** the long-running entry point coordinating channels and services.
- **Workspace:** Jarvis's instruction, identity, agent, and memory files.
- **Extension:** an integration such as voice, browser, mail, or code tooling.
- **Second brain:** durable project memory and decision context maintained through Hindsight.
- **Recovery point:** a verified backup that can be restored and tested.

---

## Decision Thread

Running decisions live in [`decision-log.md`](./decision-log.md). The first entry is
the track choice from initialization. Consult it before making decisions that might
contradict earlier ones.

## Planning Status (count-based)

- **Track:** enterprise
- **Stories defined:** Ten canonical BMAD epics; GitHub backlog is being reconciled across all active milestones.
- **Stories remaining:** Track open issues per active milestone and keep at least ten issues and ten associated Discussions in each; no points or velocity.

_This document plans the work. Implementation is handed to external dev tools via
ready-for-dev story files; the planning plugin never writes or tests application code._
