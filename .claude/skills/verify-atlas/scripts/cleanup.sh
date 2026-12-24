#!/bin/bash
# cleanup.sh RUN_DIR   removes the build and the sample copies, keeps logs and pictures.
set -euo pipefail
run=$(cd "$1" && pwd)
case "$run" in */.verify/*) ;; *) echo "not a run folder: $run" >&2; exit 2;; esac
rm -rf "$run/atlas" "$run"/*/code "$run"/*/home
find "$run" -type f
