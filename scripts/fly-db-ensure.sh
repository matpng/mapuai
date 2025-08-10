#!/usr/bin/env bash
set -euo pipefail
PG_APP_NAME="${1:?postgres app name missing}"
PRIMARY_REGION="${2:-syd}"
TIER="${3:-prod}" # prod|preview

if [ "$TIER" = "preview" ]; then
  SIZE="shared-cpu-1x"
  VOL="10"
  NODES="1"
else
  SIZE="shared-cpu-2x"
  VOL="20"
  NODES="1"
fi

echo "Ensuring Postgres app: $PG_APP_NAME in $PRIMARY_REGION ($TIER)"
if flyctl status -a "$PG_APP_NAME" >/dev/null 2>&1; then
  echo "Postgres app exists."
else
  echo "Creating Postgres..."
  flyctl postgres create             --name "$PG_APP_NAME"             --primary-region "$PRIMARY_REGION"             --vm-size "$SIZE"             --volume-size "$VOL"             --initial-cluster-size "$NODES"             -y
fi

echo "Ensure snapshots via Fly defaults; verify in dashboard if required."
