#!/bin/bash
# agent-edit.sh RUN_DIR   an agent renames a box over MCP while the window is open; the window shows it by itself.
set -euo pipefail
here=$(cd "$(dirname "$0")" && pwd); run=$(cd "$1" && pwd)
name=agent-edit; i=2; while [ -e "$run/$name" ]; do name=agent-edit-$i; i=$((i + 1)); done
printf 'click shop-web #1\nsee Cart\nshot before.png\nwait 5000\nsee Basket\ngone Cart\nshot after.png\n' | "$here/drive.sh" "$run" "$name" & pid=$!
for _ in $(seq 100); do [ -s "$run/$name/before.png" ] && break; sleep 0.1; done
printf '%s\n' '{"jsonrpc":"2.0","id":1,"method":"tools/call","params":{"name":"atlas_write","arguments":{"repo":"shop-web","lines":"box cart | Basket"}}}' \
  | ATLAS_HOME="$run/$name/home" "$run/atlas" mcp | tee "$run/$name/mcp.json"
echo
wait $pid
cp "$run/$name/home/shop-web.map" "$run/$name/"
cat "$run/$name/shop-web.map"
