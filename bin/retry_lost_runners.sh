#!/usr/bin/env bash
#
# Runs the failed jobs of a workflow run again if all they lacked was a runner.
#
# GitHub gives up on a job it finds no runner for within about 15 minutes, which happens to the
# macOS jobs when those runners are short. Such a job says nothing about the formula, unlike one
# that ran and failed: a run with one of those is left alone.
#
# Adapted from scripts/ci-retry-lost-runners.sh in versatiles-rs.
#
# Used by .github/workflows/retry.yml. By hand:
#   ./bin/retry_lost_runners.sh <run-id> [--dry-run]

set -euo pipefail

repo="${GITHUB_REPOSITORY:-versatiles-org/homebrew-versatiles}"
# The first attempt included.
max_attempts=4
lost_runner="was not acquired by Runner"

run_id="${1:?usage: $0 <run-id> [--dry-run]}"
dry_run="${2:-}"

run=$(gh api "repos/$repo/actions/runs/$run_id")
field() { jq -r "$1" <<<"$run"; }

if [ "$(field .status)" != "completed" ]; then
  echo "Run $run_id has not completed, nothing to do."
  exit 0
fi

attempt=$(field .run_attempt)
if [ "$attempt" -ge "$max_attempts" ]; then
  echo "Run $run_id was tried $attempt times already, giving up."
  exit 0
fi

# An old run would publish the formula it made back then, over the one of a newer run.
newest=$(gh api --method GET "repos/$repo/actions/workflows/$(field .workflow_id)/runs" \
  -f branch="$(field .head_branch)" -F per_page=100 --jq '[.workflow_runs[].run_number] | max')
if [ "$newest" != "$(field .run_number)" ]; then
  echo "Run $run_id is not the newest of its workflow, nothing to do."
  exit 0
fi

jobs=$(gh api "repos/$repo/actions/runs/$run_id/attempts/$attempt/jobs?per_page=100" --jq \
  '.jobs[] | select(.conclusion != "success" and .conclusion != "skipped") | "\(.id) \(.name)"')
if [ -z "$jobs" ]; then
  echo "No job of run $run_id failed, nothing to do."
  exit 0
fi

while read -r id name; do
  messages=$(gh api "repos/$repo/check-runs/$id/annotations" --jq '.[].message')
  if [[ "$messages" != *"$lost_runner"* ]]; then
    echo "'$name' did not fail for lack of a runner, nothing to do."
    exit 0
  fi
  echo "'$name' got no runner."
done <<<"$jobs"

echo "Running the failed jobs of run $run_id again, after attempt $attempt of $max_attempts."
if [ "$dry_run" != "--dry-run" ]; then
  gh run rerun "$run_id" --repo "$repo" --failed
fi
