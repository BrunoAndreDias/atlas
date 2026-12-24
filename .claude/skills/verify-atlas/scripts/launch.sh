#!/bin/bash
# Builds this checkout's atlas into a folder of its own and prints RUN_DIR.
set -euo pipefail
root=$(git -C "$(dirname "$0")" rev-parse --show-toplevel)
export PATH="$HOME/.blood/bin:$PATH"
mkdir -p "$root/.verify"
run=$(mktemp -d "$root/.verify/$(date +%Y%m%d-%H%M%S)-XXXX")
cd "$root"
blood build atlas.main --release -o "$run/atlas" >&2
echo "RUN_DIR=$run"
