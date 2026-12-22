#!/usr/bin/env bash
# Commits changed previews to master through the GitHub API, so the commit
# carries GitHub's signature and clones with merge.verifySignatures can pull it.
# Requires gh, jq, GH_TOKEN and GITHUB_REPOSITORY.
set -euo pipefail
cd "$(dirname "$0")/.."

if [ -z "$(git status --porcelain previews)" ]; then
  echo "previews unchanged"
  exit 0
fi

# The images go through files and stdin: one argv string is capped near 128 KB.
additions=$(mktemp)
trap 'rm -f "$additions"' EXIT
for f in previews/*.png; do
  jq -n --arg path "$f" --rawfile contents <(base64 -w0 "$f") \
    '{path: $path, contents: $contents}'
done | jq -s . > "$additions"

jq -n --arg repo "$GITHUB_REPOSITORY" --arg oid "$(git rev-parse HEAD)" \
  --slurpfile additions "$additions" '{
    query: "mutation($input: CreateCommitOnBranchInput!) { createCommitOnBranch(input: $input) { commit { oid } } }",
    variables: {input: {
      branch: {repositoryNameWithOwner: $repo, branchName: "master"},
      message: {headline: "chore: regenerate previews"},
      expectedHeadOid: $oid,
      fileChanges: {additions: $additions[0]}
    }}
  }' | gh api graphql --input -
