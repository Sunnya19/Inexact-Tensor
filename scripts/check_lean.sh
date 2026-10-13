#!/usr/bin/env bash

set -uo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd "$script_dir/.." && pwd)"
run_dir="$(pwd -P)"
runs_root="$project_root/runs"

if [[ "$(dirname "$run_dir")" != "$runs_root" || ! "$(basename "$run_dir")" =~ ^run_[0-9][0-9]+$ ]]; then
  printf 'error: run this script from a runs/run_NN directory\n' >&2
  printf 'example: cd runs/run_01 && ../../scripts/check_lean.sh\n' >&2
  exit 64
fi

attempt=1
while :; do
  printf -v attempt_id '%03d' "$attempt"
  log_file="$run_dir/lean_attempt_${attempt_id}.log"
  exit_file="$run_dir/lean_attempt_${attempt_id}.exit_code"

  if (set -o noclobber; : > "$log_file") 2>/dev/null; then
    break
  fi
  attempt=$((attempt + 1))
done

{
  printf 'Lean build attempt: %s\n' "$attempt_id"
  printf 'Run directory: %s\n' "$run_dir"
  printf 'Command: lake build\n'
  printf 'Started (UTC): %s\n\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
} | tee "$log_file"

(cd "$project_root/LeanProof" && lake build) 2>&1 | tee -a "$log_file"
build_status=${PIPESTATUS[0]}

{
  printf '\nFinished (UTC): %s\n' "$(date -u +%Y-%m-%dT%H:%M:%SZ)"
  printf 'Exit code: %s\n' "$build_status"
} | tee -a "$log_file"

printf '%s\n' "$build_status" > "$exit_file"
exit "$build_status"
