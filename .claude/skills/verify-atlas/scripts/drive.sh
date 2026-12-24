#!/bin/bash
# drive.sh RUN_DIR NAME < STEPS   drives a hidden window on a fresh copy of the sample repositories.
# REPOS="/path/a /path/b" reads those instead; Atlas only reads them.
# Evidence lands in RUN_DIR/NAME: steps.log and every `shot`.
set -euo pipefail
[ $# = 2 ] || { sed -n '2,4p' "$0" >&2; exit 2; }
run=$(cd "$1" && pwd); out="$run/$2"
[ ! -e "$out" ] || { echo "$out exists, pick another name" >&2; exit 2; }
mkdir -p "$out/home"
export ATLAS_HOME="$out/home"
if [ -n "${REPOS:-}" ]; then read -ra repos <<< "$REPOS"
else cp -R "$(cd "$(dirname "$0")" && pwd)/../fixture" "$out/code"; repos=("$out/code/shop-web" "$out/code/shop-api"); fi
"$run/atlas" add "${repos[@]}" > /dev/null
cd "$out"
code=0
"$run/atlas" drive > steps.log 2>&1 || code=$?
cat steps.log
exit $code
