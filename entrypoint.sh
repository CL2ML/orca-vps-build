#!/usr/bin/env bash
set -Eeuo pipefail

: "${ORCA_PAIRING_ADDRESS:?ORCA_PAIRING_ADDRESS must be set to the client-reachable hostname}"
: "${ORCA_PORT:=6768}"

ORCA_BIN=""
for candidate in /opt/orca/usr/bin/orca /opt/orca/orca /opt/orca/orca-ide; do
  if [ -x "$candidate" ]; then
    ORCA_BIN="$candidate"
    break
  fi
done

if [ -z "$ORCA_BIN" ]; then
  echo "No Orca executable found in the extracted AppImage" >&2
  exit 1
fi

exec xvfb-run --auto-servernum --server-args="-screen 0 1920x1080x24" \
  "$ORCA_BIN" serve \
  --port "$ORCA_PORT" \
  --pairing-address "$ORCA_PAIRING_ADDRESS"
