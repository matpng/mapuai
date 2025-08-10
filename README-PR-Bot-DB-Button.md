# PR Comment Bot + Admin DB Provision Button Pack

Generated: 2025-08-10T16:20:12.306074

## What's inside
- `.github/workflows/fly-preview.yml`: PR previews with comment bot posting URLs to PRs.
- `.github/workflows/db-provision.yml`: Manual workflow to create & attach Fly Postgres DBs.
- `scripts/fly-db-ensure.sh`: Idempotent DB create/ensure helper.
- `scripts/sync-secrets.sh`: Imports secrets from your platform into Fly.

## Setup
1. Add these files to your repo.
2. Ensure repo secrets are set: `FLY_API_TOKEN`, `MX_API`, `MX_TOKEN`.
3. Make scripts executable (git respects mode on commit).

## Usage
- Open/Update PR → preview apps deploy; comment posts live URL.
- Close PR → preview apps destroyed; comment confirms teardown.
- In GitHub → Actions → "Provision Fly Postgres (manual)" → Run workflow with inputs to create/attach DB.

## Notes
- Preview DB uses smaller size by default.
- URLs follow \`https://<repo>-pr-<num>-web.fly.dev\`.
