# Decision Log — jarvis

A threaded, append-only record of decisions made across BMAD planning workflows.
Every later skill (brief, PRD, architecture, stories) appends here so the reasoning
behind the plan stays visible and consistent.

**How to use:** add a new entry at the top of the log (newest first). Never rewrite
or delete past entries — supersede them with a new entry that references the old one.

## Entry format

```text
### YYYY-MM-DD — <short title>
- **Decision:** <what was decided>
- **Rationale:** <why; alternatives considered>
- **Made by:** <skill/workflow, e.g. bmad-init, prd, architecture>
- **Supersedes:** <link to prior entry, if any>
```

---

### 2026-12-03 — Track selected: enterprise

- **Decision:** Initialized this project on the **enterprise** track.
- **Rationale:** The requested roadmap spans at least 100 issue-sized work items and includes server, security, backup, network, and operations concerns; explicit security and DevOps planning is therefore required even with a single primary builder.
- **Made by:** bmad-init
- **Supersedes:** none

### 2026-12-03 — Reconcile every active GitHub milestone

- **Decision:** Preserve active milestones and ensure each has at least ten issues
  and ten substantive Discussions; do not close or delete additional milestone
  work while other contributors are adding to the roadmap.
- **Rationale:** The live repository is changing concurrently and the owner chose
  to include all active milestones. A count-based check after concurrent work
  settles avoids duplicate creation and preserves in-flight decisions.
- **Made by:** roadmap reconciliation
- **Supersedes:** none
