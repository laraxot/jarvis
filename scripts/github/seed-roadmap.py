#!/usr/bin/env python3
"""Carica su GitHub label, milestone e issue descritte in .github/.

Idempotente: crea solo ciò che manca, confrontando i nomi e i titoli.
Usa la CLI `gh` già autenticata e solo l'API REST.

Uso:
    scripts/github/seed-roadmap.py [--repo laraxot/jarvis] [--dry-run]
"""

from __future__ import annotations

import argparse
import json
import subprocess
import sys
import time
from pathlib import Path

ROOT = Path(__file__).resolve().parents[2]
PAUSE_SECONDS = 1.2  # resta sotto i limiti secondari di GitHub sulla creazione di contenuti


def gh_api(path: str, method: str = "GET", payload: dict | None = None) -> object:
    cmd = ["gh", "api", "-X", method, path]
    if method == "GET":
        # una riga JSON per elemento, su tutte le pagine
        cmd += ["--paginate", "--jq", ".[]"]
    if payload is not None:
        cmd += ["--input", "-"]
    result = subprocess.run(
        cmd,
        input=json.dumps(payload) if payload is not None else None,
        capture_output=True,
        text=True,
        check=False,
    )
    if result.returncode != 0:
        raise RuntimeError(f"gh api {method} {path}: {result.stderr.strip()}")
    out = result.stdout.strip()
    if method == "GET":
        return [json.loads(line) for line in out.splitlines() if line]
    return json.loads(out) if out else None


def issue_body(milestone: dict, issue: dict) -> str:
    criteria = "\n".join(f"- [ ] {c}" for c in issue.get("criteria", []))
    return (
        f"## Obiettivo\n\n{issue['title']}.\n\n"
        f"## Criteri di accettazione\n\n{criteria}\n\n"
        f"## Riferimenti\n\n"
        f"- Milestone: {milestone['title']}\n"
        f"- Documento: [`{milestone['doc']}`](../blob/dev/{milestone['doc']})\n"
    )


def create(repo: str, path: str, payload: dict, dry_run: bool) -> dict | None:
    label = payload.get("name") or payload.get("title")
    if dry_run:
        print(f"[dry-run] crea {path}: {label}")
        return None
    created = gh_api(f"repos/{repo}/{path}", "POST", payload)
    print(f"creato {path}: {label}")
    time.sleep(PAUSE_SECONDS)
    return created  # type: ignore[return-value]


def main() -> int:
    parser = argparse.ArgumentParser(description=__doc__.splitlines()[0])
    parser.add_argument("--repo", default="laraxot/jarvis")
    parser.add_argument("--dry-run", action="store_true")
    args = parser.parse_args()

    labels = json.loads((ROOT / ".github/labels.json").read_text(encoding="utf-8"))
    roadmap = json.loads((ROOT / ".github/roadmap.json").read_text(encoding="utf-8"))

    existing_labels = {item["name"] for item in gh_api(f"repos/{args.repo}/labels") or []}
    for label in labels:
        if label["name"] not in existing_labels:
            create(args.repo, "labels", label, args.dry_run)

    existing_ms = {
        item["title"]: item["number"]
        for item in gh_api(f"repos/{args.repo}/milestones?state=all") or []
    }
    existing_issues = {
        item["title"]
        for item in gh_api(f"repos/{args.repo}/issues?state=all&per_page=100") or []
        if "pull_request" not in item
    }

    for milestone in roadmap["milestones"]:
        number = existing_ms.get(milestone["title"])
        if number is None:
            created = create(
                args.repo,
                "milestones",
                {"title": milestone["title"], "description": milestone["description"]},
                args.dry_run,
            )
            number = created["number"] if created else 0
        for issue in milestone["issues"]:
            if issue["title"] in existing_issues:
                continue
            payload = {
                "title": issue["title"],
                "body": issue_body(milestone, issue),
                "labels": issue["labels"],
            }
            if number:
                payload["milestone"] = number
            create(args.repo, "issues", payload, args.dry_run)
    return 0


if __name__ == "__main__":
    sys.exit(main())
