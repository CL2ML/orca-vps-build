#!/usr/bin/env bash
set -Eeuo pipefail

: "${ORCA_PAIRING_ADDRESS:?ORCA_PAIRING_ADDRESS must be set to the client-reachable hostname}"
: "${ORCA_PORT:=6768}"

exec xvfb-run --auto-servernum --server-args="-screen 0 1920x1080x24" \
  /opt/orca/orca-ide serve \
  --port "${ORCA_PORT}" \
  --pairing-address "${ORCA_PAIRING_ADDRESS}"
