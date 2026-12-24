#!/bin/bash
# flows.sh RUN_DIR [NAME...]   runs flows/*.steps, or only those named, side by side.
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd); run=$1; shift
names=("$@")
[ ${#names[@]} -gt 0 ] || for f in "$here"/../flows/*.steps; do names+=("$(basename "$f" .steps)"); done
pids=(); outs=()
for n in "${names[@]}"; do
  o=$n; i=2; while [ -e "$run/$o" ]; do o=$n-$i; i=$((i + 1)); done; outs+=("$o")
  "$here/drive.sh" "$run" "$o" < "$here/../flows/$n.steps" > "$run/$o.out" 2>&1 & pids+=($!)
done
bad=0
for i in "${!names[@]}"; do
  if wait "${pids[$i]}"; then echo "pass  ${outs[$i]}"; else echo "FAIL  ${outs[$i]}"; tail -4 "$run/${outs[$i]}.out"; bad=1; fi
  rm -f "$run/${outs[$i]}.out"
done
exit $bad
