#!/usr/bin/env bash
# shellcheck disable=SC2016 # nelle query GraphQL il $ deve restare letterale
set -euo pipefail

repo="laraxot/jarvis"
declare -a names=(
  "01 Gateway e runtime"
  "02 Interazione Telegram"
  "03 Modelli e quota"
  "04 Workspace e memoria"
  "05 Automazioni e heartbeat"
  "06 Estensioni e permessi"
  "07 Backup e recovery"
  "08 Sicurezza server e Tailscale"
  "09 Repository e CI"
  "10 Documentazione e osservabilità"
)
declare -a areas=(gateway telegram model workspace automation extensions backup server repo repo)

repo_id=$(gh api "repos/${repo}" --jq '.node_id')
category_id=$(gh api graphql -f query='query($owner:String!,$name:String!){repository(owner:$owner,name:$name){discussionCategories(first:20){nodes{id,name}}}}' -F owner=laraxot -F name=jarvis --jq '.data.repository.discussionCategories.nodes[] | select(.name == "General") | .id')
test -n "$category_id"
existing_titles=$(gh api graphql -f query='query($owner:String!,$name:String!){repository(owner:$owner,name:$name){discussions(first:100){nodes{title}}}}' -F owner=laraxot -F name=jarvis --jq '.data.repository.discussions.nodes[].title')

for i in "${!names[@]}"; do
  n=$((i + 1))
  title="${names[$i]}"
  milestone_number=$(gh api --paginate "repos/${repo}/milestones?state=all&per_page=100" --jq ".[] | select(.title == \"${title}\") | .number" | head -n1)
  if test -z "$milestone_number"; then
    milestone_number=$(gh api --method POST "repos/${repo}/milestones" -f title="$title" -f description="BMAD Epic ${n}: ${title}. Ten executable issues and ten evidence/decision discussions." --jq '.number')
  fi

  for j in $(seq 1 10); do
    issue_title="M${n} / I${j}: ${title} — work item ${j}"
    issue_exists=$(gh api --method GET search/issues -f q="repo:${repo} is:issue in:title \"${issue_title}\"" --jq '.total_count')
    if test "$issue_exists" = 0; then
      gh api --method POST "repos/${repo}/issues" \
        -f title="$issue_title" \
        -f body="## Outcome\nDeliver work item ${j} for **${title}**.\n\n## Acceptance criteria\n- Scope is implemented or documented without secrets.\n- Failure behavior and rollback are explicit.\n- Verification evidence is attached to this issue.\n\n## BMAD traceability\nSee \`bmad-output/epics.md\`, \`bmad-output/prd.md\`, and \`bmad-output/architecture.md\`.\n\n## Safety\nDo not paste tokens, credentials, private keys, or personal data." \
        -f "milestone=${milestone_number}" \
        -f "labels[]=type:task" \
        -f "labels[]=area:${areas[$i]}" >/dev/null
    fi
  done

  for j in $(seq 1 10); do
    discussion_title="M${n} / D${j}: ${title} — design and evidence ${j}"
    if ! printf '%s\n' "$existing_titles" | grep -F -x -q "$discussion_title"; then
      body="## Topic\nCapture the design, evidence, open questions, or operator feedback for **${title}**, item ${j}.\n\n## Prompt\nWhat decision or observation should shape the corresponding issue?\n\n## Guardrails\nNo secrets or sensitive personal data. Link to reproducible evidence where possible.\n\n## Roadmap\nMilestone: ${title}."
      gh api graphql -f query='mutation($repositoryId:ID!,$categoryId:ID!,$title:String!,$body:String!){createDiscussion(input:{repositoryId:$repositoryId,categoryId:$categoryId,title:$title,body:$body}){discussion{url}}}' \
        -F repositoryId="$repo_id" -F categoryId="$category_id" -f title="$discussion_title" -f body="$body" >/dev/null
      sleep 10
    fi
  done
done

milestones=$(gh api --paginate "repos/${repo}/milestones?state=all&per_page=100" --jq '[.[] | select(.title | test("^[0-9]{2} "))] | length')
issues=$(gh api --paginate "repos/${repo}/issues?state=all&per_page=100" --jq '[.[] | select(.pull_request == null)] | length')
discussions=$(gh api graphql -f query='query($owner:String!,$name:String!){repository(owner:$owner,name:$name){discussions(first:1){totalCount}}}' -F owner=laraxot -F name=jarvis --jq '.data.repository.discussions.totalCount')
test "$milestones" -ge 10
test "$issues" -ge 100
test "$discussions" -ge 100
printf 'Roadmap ready: %s milestones, %s issues, %s discussions\n' "$milestones" "$issues" "$discussions"
