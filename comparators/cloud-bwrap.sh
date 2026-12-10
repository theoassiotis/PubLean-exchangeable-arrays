#!/bin/bash
# Lake 4.35 mounts a private /run/user. On images without that mountpoint,
# first cover /run with a private tmpfs so Bubblewrap can create it.
set -euo pipefail
args=()
while (( $# )); do
  if [[ "$1" == -- ]]; then
    args+=("$@")
    break
  fi
  if [[ "$1" == --tmpfs && "${2:-}" == /run/user && ! -d /run/user ]]; then
    args+=(--tmpfs /run)
  fi
  args+=("$1")
  shift
done
exec /usr/bin/bwrap "${args[@]}"
