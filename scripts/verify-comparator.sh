#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
[[ $# -le 1 ]] || exit 2
case "${1:-standard}" in
  standard) config=comparators/comparator.json ;;
  independent|--independent) config=comparators/comparator-independent.json ;;
  *) echo "Usage: $0 [standard|independent|--independent]" >&2; exit 2 ;;
esac
[[ $(uname -s) == Linux ]] || { echo 'Linux is required.' >&2; exit 2; }
python3 verification/check.py
# Use the pinned toolchain's bundled comparator and independent checker.
toolchain_bin="$(lean --print-prefix)/bin"
export PATH="$toolchain_bin:$PATH"
unset COMPARATOR_BWRAP
command -v bwrap >/dev/null
bwrap --unshare-all --ro-bind / / --dev /dev --proc /proc -- /bin/true
bash scripts/verify.sh
mkdir -p .lake/verification
log=$(mktemp .lake/verification/comparator.XXXXXX.log)
set +e
timeout "${COMPARATOR_TIMEOUT:-90m}" lake comparator --config "$config" 2>&1 | tee "$log"
status=${PIPESTATUS[0]}
set -e
printf '%s\n' "$status" > "$log.exit-status"
exit "$status"
