#!/bin/bash
# doctor.sh RUN_DIR   is this build worth driving, and does it stay hidden?
set -uo pipefail
here=$(cd "$(dirname "$0")" && pwd); run=$1; root=$(git -C "$here" rev-parse --show-toplevel)
[ -x "$run/atlas" ] || { echo "no build in $run, run launch.sh"; exit 1; }
newer=$(find "$root/src" "$root/lib" "$root/main.blood" "$root/package.blood" "$root/workspace.blood" -name '*.blood' -newer "$run/atlas" | head -3)
[ -z "$newer" ] || { echo "the code changed after this build, run launch.sh again: $newer"; exit 1; }
home=$(mktemp -d); trap 'rm -rf "$home"' EXIT
printf 'see No repositories on the map yet\nwait 1500\n' | ATLAS_HOME="$home" "$run/atlas" drive > "$home/log" & pid=$!
sleep 1.2
type=$(lsappinfo info -only ApplicationType "$pid" 2>/dev/null)
wait "$pid" || { cat "$home/log"; exit 1; }
case "$type" in *Foreground*|*UIElement*) echo "atlas drive showed itself as an app: $type"; exit 1;; esac
echo "ok: current build, draws, and has no window"
