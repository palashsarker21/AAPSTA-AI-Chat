#!/usr/bin/env bash
# Helper: guide to create DO managed DB/Redis and deploy via doctl
# Edit placeholders before running.
set -euo pipefail
REGION="${REGION:-nyc3}"
DB_NAME="${DB_NAME:-aapsta-pg}"
REDIS_NAME="${REDIS_NAME:-aapsta-redis}"
APP_SPEC_FILE="digitalocean/app_spec.yaml"
GITHUB_REPO="<GITHUB_USER>/<REPO>"   # REPLACE
GITHUB_BRANCH="${GITHUB_BRANCH:-main}"
echo "Edit ${APP_SPEC_FILE} and replace <GITHUB_USER>/<REPO> with ${GITHUB_REPO}."
echo "Then run the following steps manually or with doctl:"
echo "1) Create Postgres DB (example):"
echo "   doctl databases create ${DB_NAME} --engine pg --num-nodes 1 --region ${REGION} --size db-s-1vcpu-1gb"
echo "2) Get DB connection:"
echo "   doctl databases connection get ${DB_NAME} --format connection --no-header"
echo "3) Create Redis: use DO control panel (Managed Databases -> Redis) or create via doctl if supported."
echo "4) Update digitalocean/app_spec.yaml to set repo and branch."
echo "5) Create app:"
echo "   doctl apps create --spec ${APP_SPEC_FILE}"
echo "6) Create secrets (if not set in spec):"
echo "   doctl apps secret create --name DATABASE_URL --value '<your-db-conn>'"
echo "   doctl apps secret create --name REDIS_URL --value '<your-redis-conn>'"
echo "   doctl apps secret create --name GOOGLE_API_KEY --value '<your-google-key>'"
echo "   doctl apps secret create --name SESSION_SECRET --value '<a-strong-secret>'"
echo ""
echo "Note: You may prefer to use the DigitalOcean Control Panel UI for DB/Redis creation and App creation (simpler)."