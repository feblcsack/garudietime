#!/bin/sh
# Writes .env.production with fresh secrets. Usage: script/production_env.sh time.example.com
set -eu
cd "$(dirname "$0")/.."

host="${1:-}"
case "$host" in
  ""|*/*|*:*) echo "Usage: $0 time.example.com (a domain only, without https://)" >&2; exit 1 ;;
esac
if [ -f .env.production ]; then
  echo ".env.production already exists. Replacing its secrets would make stored data unreadable." >&2
  exit 1
fi

secret() { openssl rand -hex "$1"; }
db_password="$(secret 24)"
db_url="postgres://garudietime:$db_password@db:5432/garudietime"

umask 077
cat > .env.production <<EOF
APP_HOST=$host

# Generated. Keep a copy somewhere safe and never change them after the first start.
SECRET_KEY_BASE=$(secret 64)
ENCRYPTION_PRIMARY_KEY=$(secret 32)
ENCRYPTION_DETERMINISTIC_KEY=$(secret 32)
ENCRYPTION_KEY_DERIVATION_SALT=$(secret 32)
POSTGRES_PASSWORD=$db_password
DATABASE_URL=$db_url
POOL_DATABASE_URL=$db_url

# GitHub sign-in. Needed for participants to appear on leaderboards.
# Callback URL: https://$host/auth/github/callback
GITHUB_CLIENT_ID=
GITHUB_CLIENT_SECRET=

# Google sign-in (optional). Callback URL: https://$host/auth/google/callback
GOOGLE_CLIENT_ID=
GOOGLE_CLIENT_SECRET=

# Email sign-in links (optional)
SMTP_ADDRESS=
SMTP_PORT=587
SMTP_USER_NAME=
SMTP_PASSWORD=
SMTP_FROM_EMAIL=

# Dashboard countdown and "Hackathon" filter. Jakarta time, e.g. 2027-07-24 09:00
EVENT_NAME=
EVENT_STARTS_AT=
EVENT_ENDS_AT=

VSCODE_EXTENSION_ID=garudahacks.garudietime
EOF
echo "Wrote .env.production for https://$host. Fill in the sign-in settings, then run: bin/prod up -d --build"
