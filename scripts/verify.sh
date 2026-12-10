#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
python3 verification/check.py
[[ $(cat lean-toolchain) == leanprover/lean4:v4.35.0 ]]
[[ $(lean --version) == *"commit eb6cafb7290e8bd5f2937522d8d804f58f02bafc,"* ]]
mkdir -p .lake/verification
logs=$(mktemp -d .lake/verification/run.XXXXXX)
trap 'status=$?; printf "overall\t%s\n" "$status" >> "$logs/status.tsv"' EXIT
run() {
  local name=$1 status=0
  shift
  printf '%q ' "$@" > "$logs/$name.command"
  printf '\n' >> "$logs/$name.command"
  "$@" > "$logs/$name.log" 2>&1 || status=$?
  printf '%s\t%s\n' "$name" "$status" | tee -a "$logs/status.tsv"
  tail -n 10 "$logs/$name.log"
  return "$status"
}
echo "Verification logs: $logs"
run build lake build
run solution lake build Solution
run dependencies python3 verification/check.py --dependencies
run statements-and-axioms lake env lean verification/Check.lean
run axiom-policy python3 verification/check.py --axiom-log "$logs/statements-and-axioms.log"
