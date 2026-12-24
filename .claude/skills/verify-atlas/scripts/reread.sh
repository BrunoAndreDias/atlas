#!/bin/bash
# reread.sh RUN_DIR   the code gains a file while the window is open; `r` and then the button read it again, and a box under the pointer stays lit.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd); run=$(cd "$1" && pwd)
name=reread; i=2; while [ -e "$run/$name" ]; do name=reread-$i; i=$((i + 1)); done
web="$run/$name/code/shop-web/src/cart"
# Each wait is far below the 30 seconds after which Atlas reads the code by itself.
"$here/drive.sh" "$run" "$name" <<'STEPS' & pid=$!
see 4 files · 3 boxes
shot before.png
wait 3000
see 4 files · 3 boxes
key r
wait 500
see 5 files · 3 boxes
shot after-key.png
wait 3000
see 5 files · 3 boxes
click Read code again
wait 500
see 6 files · 3 boxes
click shop-web #1
point Cart
see Cart uses
shot pointed.png
wait 3000
key r
wait 500
see Cart uses
shot still-pointed.png
click Overview
see 7 files · 3 boxes
STEPS
add() { for _ in $(seq 100); do [ -s "$run/$name/$1" ] && break; sleep 0.1; done; echo "export const $2 = 1" > "$web/$2.ts"; }
add before.png tax
add after-key.png fee
add pointed.png tip
wait $pid
