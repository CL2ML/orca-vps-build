#!/usr/bin/env bash
set -Eeuo pipefail

: "${ORCA_PAIRING_ADDRESS:?ORCA_PAIRING_ADDRESS must be set to the client-reachable hostname}"
: "${ORCA_PORT:=6768}"
: "${ORCA_BIND_ADDRESS:=0.0.0.0}"

ORCA_BIN="$(find /opt/orca -type f -perm -u+x | sort | head -n 1)"
if [ -z "$ORCA_BIN" ]; then
  echo "No executable found in the official Orca server archive" >&2
  exit 1
fi

exec "$ORCA_BIN" serve \
  --bind "$ORCA_BIND_ADDRESS" \
  --port "$ORCA_PORT" \
  --pairing-address "$ORCA_PAIRING_ADDRESS"
