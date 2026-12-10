#!/usr/bin/env bash
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."
flags=()
case "${1:-}" in
 "") ;;
 --independent) flags=(--paranoid) ;;
 *) echo "Usage: $0 [--independent]" >&2; exit 2 ;;
esac
python3 verification/check.py
export LEAN_NUM_THREADS=2
cpu_list=$(python3 -c 'import os; print(",".join(map(str, sorted(os.sched_getaffinity(0))[:2])))')
if [[ ! -d /run/user ]]; then
 export COMPARATOR_BWRAP="$PWD/comparators/cloud-bwrap.sh"
fi
mkdir -p .lake/verification
logs=$(mktemp -d .lake/verification/run.XXXXXX)
echo "Logs: $logs"
for suite in arrays analytic; do
 status=0
 timeout 45m taskset --cpu-list "$cpu_list" lake comparator --config "comparators/$suite.json" "${flags[@]}" > "$logs/$suite.log" 2>&1 || status=$?
 printf '%s\t%s\n' "$suite" "$status" >> "$logs/status.tsv"
 tail -n 12 "$logs/$suite.log"
 [[ "$status" == 0 ]] || exit "$status"
done
