#!/usr/bin/env bash

set -euo pipefail

script_dir="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
project_root="$(cd "$script_dir/.." && pwd)"
audit_source="$project_root/LeanProof/LeanProof/AxiomAudit.lean"
audit_output="$(mktemp)"
trap 'rm -f "$audit_output"' EXIT

if rg -n '(^|[^[:alnum:]_])(sorry|admit|axiom)[[:space:]]' \
    "$project_root/LeanProof" --glob '*.lean'; then
  printf 'error: forbidden proof placeholder or user axiom found\n' >&2
  exit 1
fi

(cd "$project_root/LeanProof" && lake env lean -Dweak.pp.width=1000 "$audit_source") \
  2>&1 | tee "$audit_output"

if rg -n 'sorryAx|declaration uses .sorry.' "$audit_output"; then
  printf 'error: sorryAx detected in axiom audit\n' >&2
  exit 1
fi

remaining="$(tr '\n' ' ' < "$audit_output")"
audit_count=0
while [[ $remaining =~ depends[[:space:]]+on[[:space:]]+axioms:[[:space:]]+\[([^]]*)\] ]]; do
  axioms="${BASH_REMATCH[1]}"
  remaining="${remaining#*]}"
  audit_count=$((audit_count + 1))
  IFS=',' read -ra names <<< "$axioms"
  for name in "${names[@]}"; do
    name="${name#"${name%%[![:space:]]*}"}"
    name="${name%"${name##*[![:space:]]}"}"
    case "$name" in
      propext|Classical.choice|Quot.sound) ;;
      *)
        printf 'error: unapproved axiom in audit output: %s\n' "$name" >&2
        exit 1
        ;;
    esac
  done
done

expected_count="$(rg -c '^#print axioms ' "$audit_source")"
if [[ "$audit_count" -ne "$expected_count" ]]; then
  printf 'error: parsed %s of %s expected axiom reports\n' \
    "$audit_count" "$expected_count" >&2
  exit 1
fi

printf 'Axiom audit passed: no sorryAx or unapproved user axioms.\n'
