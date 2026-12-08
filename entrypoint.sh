#!/usr/bin/env bash
set -Eeuo pipefail

: "${ORCA_PAIRING_ADDRESS:?ORCA_PAIRING_ADDRESS must be set to the client-reachable hostname}"
: "${ORCA_PORT:=6768}"

ORCA_BIN="$(cat /opt/orca/bin-path)"
exec "$ORCA_BIN" serve \
  --port "$ORCA_PORT" \
  --pairing-address "$ORCA_PAIRING_ADDRESS"
