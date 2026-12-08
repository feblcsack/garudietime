<div align="center">

<img width="96" alt="" src="public/images/new-icon-rounded.png" />

# GarudieTime

**The coding time tracker for [Garuda Hacks](https://garudahacks.com).** Open source and compatible with WakaTime editor plugins.

<img width="720" alt="The GarudieTime dashboard" src="public/images/docs-index.webp" />

</div>

## What it does

- Tracks coding time from your editor, broken down by project, language, editor and operating system
- Daily and weekly leaderboards for participants who connect GitHub
- Sign-in with GitHub, Google or an email link
- Hackathon countdown and date filter on the dashboard
- Documentation at `/docs` and API reference at `/api-docs`

| Repository | What it is |
| --- | --- |
| [garudietime](https://github.com/feblcsack/garudietime) | This web app and API |
| [garudietime-vscode](https://github.com/feblcsack/garudietime-vscode) | VS Code extension, [on the Marketplace](https://marketplace.visualstudio.com/items?itemName=garudahacks.garudietime) |
| [garudietime-setup](https://github.com/feblcsack/garudietime-setup) | One command that connects a participant's editors |

## Contents

- [Run it on your computer](#run-it-on-your-computer)
- [Connect GitHub](#connect-github)
- [Put it online](#put-it-online)
- [Leaderboards](#leaderboards)
- [Settings](#settings)
- [How participants connect](#how-participants-connect)
- [Before the event](#before-the-event)

## Run it on your computer

You need Git and Docker. On a Mac, [OrbStack](https://orbstack.dev/) is the easiest way to get Docker.

```sh
git clone https://github.com/feblcsack/garudietime
cd garudietime
cp .env.example .env

docker compose up -d
docker compose exec web bin/rails db:create db:schema:load db:seed
bin/dev
```

Open <http://localhost:3000/__dev/log-me-in/test@example.com> to sign in as the seeded user. This shortcut only exists in development.

- The first start takes a few minutes while images and documentation build. `/docs` returns 404 until that finishes.
- `bin/dev` keeps running in your terminal. Press `Ctrl + C` to stop it and run `docker compose down` to stop the containers.
- Restart `bin/dev` after changing `.env`.
- If port 3000 or 5432 is taken, create `docker-compose.override.yml`:

  ```yaml
  services:
    web:
      ports: !override
        - "3002:3000"
        - "33149:33149"
    db:
      ports: !override
        - "5433:5432"
  ```

To send time from your own editor to this local server, open <http://localhost:3000/setup> and follow the steps. Only your computer can reach it.

Tests, linting and database tasks are covered in [DEVELOPMENT.md](DEVELOPMENT.md).

## Connect GitHub

Participants need a connected GitHub account to appear on leaderboards. They can sign in with GitHub, or connect it later in **Settings**. Both need a GitHub OAuth app, which you create once per server.

1. Open <https://github.com/settings/developers>, then **OAuth Apps → New OAuth App**. For an event, create it under the organisation's settings so it does not depend on one person.
2. Fill in:

   | Field | On your computer | Online |
   | --- | --- | --- |
   | Application name | GarudieTime (local) | GarudieTime |
   | Homepage URL | `http://localhost:3000` | `https://time.example.com` |
   | Authorization callback URL | `http://localhost:3000/auth/github/callback` | `https://time.example.com/auth/github/callback` |

3. Click **Register application**, then **Generate a new client secret**.
4. Put both values in `.env` (local) or `.env.production` (server):

   ```env
   GITHUB_CLIENT_ID=...
   GITHUB_CLIENT_SECRET=...
   ```

5. Restart: `Ctrl + C` then `bin/dev` locally, or `bin/prod up -d` on the server.

The callback URL must match the address in your browser exactly, including the port. Never commit the secret.

Google sign-in works the same way: create an OAuth client at <https://console.cloud.google.com/apis/credentials> with `/auth/google/callback` as the redirect path and set `GOOGLE_CLIENT_ID` and `GOOGLE_CLIENT_SECRET`.

## Put it online

GarudieTime needs a server that runs all the time, with a PostgreSQL database and a background worker. Serverless hosts such as Vercel cannot run it. The steps below put everything on one VPS using Docker Compose.

| Container | Job |
| --- | --- |
| `proxy` | HTTPS certificate and traffic (Caddy) |
| `web` | The website and the API editors send to |
| `worker` | Background jobs and schedules, including leaderboards |
| `db` | PostgreSQL |

### 1. Get a server and a domain

- A Linux VPS (Ubuntu is a good choice). Start with at least 2 vCPU and 4 GB RAM, since the image is built on the server.
- A domain or subdomain, such as `time.example.com`, with a DNS **A record** pointing to the server's IP address.
- Ports **80** and **443** open.

### 2. Install Docker and get the code

On the server:

```sh
curl -fsSL https://get.docker.com | sh
git clone https://github.com/feblcsack/garudietime
cd garudietime
```

### 3. Create the settings file

```sh
script/production_env.sh time.example.com
nano .env.production
```

The script writes new secrets to `.env.production`. Add your [GitHub](#connect-github) credentials and, if you want them, Google, email and event settings.

**Copy `.env.production` somewhere safe.** Without the same encryption keys, stored data cannot be read again.

### 4. Start

```sh
bin/prod up -d --build
bin/prod ps
```

The first build takes a while. When `web` shows `healthy`, open your domain. The database is created and migrated automatically.

### 5. Make yourself an admin

Sign in on the website first, then run this with your email address:

```sh
bin/prod exec web bin/rails runner 'User.joins(:email_addresses).find_by!(email_addresses: { email: "you@example.com" }).update!(admin_level: :superadmin)'
```

### Day to day

| Task | Command |
| --- | --- |
| See logs | `bin/prod logs -f web worker` |
| Apply new settings | `bin/prod up -d` |
| Update to the latest code | `git pull && bin/prod up -d --build` |
| Open a console | `bin/prod exec web bin/rails c` |
| Back up the database | `bin/prod exec -T db pg_dump -U garudietime garudietime \| gzip > backup-$(date +%F).sql.gz` |
| Stop | `bin/prod down` |

`bin/prod down -v` deletes the database and uploads. Do not use `-v` on a real server.

Prefer a dashboard such as Coolify? The CI workflow already publishes an image to `ghcr.io` and has an optional deploy job. See the `deploy` job in [.github/workflows/ci.yml](.github/workflows/ci.yml). Run the web app and the worker (`WORKER=true`) as two applications.

## Leaderboards

Online, the `worker` container builds them: the daily board every minute and the last 7 days every 7 minutes. Nothing needs to be switched on.

A person appears when they have:

- connected GitHub
- more than one minute of tracked time in the period
- not opted out in their settings or been removed by an admin

Schedules do not run in development. To build a board by hand:

```sh
docker compose exec web bin/rails runner 'LeaderboardUpdateJob.perform_now(:daily, Date.current, force_update: true)'
```

**Empty leaderboard online?** Check that `bin/prod ps` lists `worker` as running, then read `bin/prod logs worker`.

## Settings

| Variable | Needed for | Notes |
| --- | --- | --- |
| `APP_HOST` | Server | Domain without `https://` |
| `SECRET_KEY_BASE`, `ENCRYPTION_*` | Server | Generated by the script |
| `DATABASE_URL`, `POOL_DATABASE_URL` | Server | Generated by the script. Set by Docker locally |
| `GITHUB_CLIENT_ID`, `GITHUB_CLIENT_SECRET` | Leaderboards | [Connect GitHub](#connect-github) |
| `GOOGLE_CLIENT_ID`, `GOOGLE_CLIENT_SECRET` | Optional | Google sign-in |
| `SMTP_ADDRESS`, `SMTP_PORT`, `SMTP_USER_NAME`, `SMTP_PASSWORD`, `SMTP_FROM_EMAIL` | Optional | Email sign-in links do not arrive without these |
| `EVENT_NAME`, `EVENT_STARTS_AT`, `EVENT_ENDS_AT` | Optional | Countdown and "Hackathon" filter, e.g. `2027-07-24 09:00` (Jakarta time) |
| `VSCODE_EXTENSION_ID` | Optional | `garudahacks.garudietime` on setup pages. Blank uses the Hackatime Time Tracker extension |
| `S3_*` | Optional | S3 or R2 for uploaded files. Without it they stay on the server's disk |

[.env.example](.env.example) lists the rest.

## How participants connect

1. Sign in on your GarudieTime site.
2. Open **/setup** and pick one:
   - **Terminal (automatic):** one command connects [every supported editor](https://github.com/feblcsack/garudietime-setup).
   - **VS Code extension:** install it, then click **Connect VS Code**. Shown when `VSCODE_EXTENSION_ID` is set.
3. Write some code. Time appears on the dashboard within a few minutes.

Only one time tracking extension should be enabled. Disable Hackatime or WakaTime extensions to avoid counting twice.

## Before the event

- [ ] Sign in with GitHub on the real domain
- [ ] Connect an editor from a clean computer and see time arrive
- [ ] See yourself on the leaderboard
- [ ] Set the `EVENT_*` values and check the countdown
- [ ] Try the setup command on Windows
- [ ] Take a database backup and keep a copy of `.env.production`

## Licence

[MIT](LICENSE)
