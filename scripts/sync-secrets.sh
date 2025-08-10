#!/usr/bin/env bash
set -euo pipefail
: "${MX_API:?Set MX_API as a GitHub Action secret}"
: "${MX_TOKEN:?Set MX_TOKEN as a GitHub Action secret}"
: "${FLY_API_TOKEN:?Set FLY_API_TOKEN as a GitHub Action secret}"

echo "Fetching secrets from MX platform API..."
SECRETS_JSON=$(curl -s -H "Authorization: Bearer $MX_TOKEN" "$MX_API/devops/secrets")
if [ -z "$SECRETS_JSON" ]; then echo "No secrets returned"; exit 1; fi

LINES=$(echo "$SECRETS_JSON" | node -e "let d='';process.stdin.on('data',b=>d+=b).on('end',()=>{const j=JSON.parse(d);for(const k in j)console.log(k+'='+j[k]);});")
echo "Importing secrets into Fly..."
echo "$LINES" | flyctl secrets import
echo "Done."
