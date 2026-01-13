# AAPSTA AI Chat — GitHub → DigitalOcean deploy (quickstart)

This repo contains:
- index.html (frontend)
- server.js (Express backend, Postgres + Redis)
- Dockerfile + docker-compose for local testing
- migrations/init_db.sql
- digitalocean/app_spec.yaml + helper script

Quick local test (Docker Compose)
1. Copy `.env.example` → `.env` and fill values.
2. Build & run:
   docker compose up --build
3. App: http://localhost:3000
4. DB UI (Adminer): http://localhost:8080
5. Health check:
   curl http://localhost:3000/healthz

Push to GitHub
1. Create a new repo on GitHub (via web) or use `gh`:
   gh repo create myuser/aapsta-ai-chat --public --source=. --remote=origin --push
2. Or manual:
   git init
   git add .
   git commit -m "Initial commit"
   git remote add origin https://github.com/<owner>/<repo>.git
   git branch -M main
   git push -u origin main

Deploy to DigitalOcean App Platform (UI - recommended)
1. Create Managed Postgres:
   - DigitalOcean → Databases → Create → PostgreSQL → choose size/region → create.
   - Copy connection string.
2. Create Managed Redis (DigitalOcean → Databases → Create → Redis).
3. Apps → Create App → Connect GitHub repo → choose branch `main` → build from Dockerfile → Run command: `node server.js`
4. In the App settings → Environment → add variables:
   - DATABASE_URL, REDIS_URL, GOOGLE_API_KEY, SESSION_SECRET, PRO_CODES, FREE_DAILY_LIMIT
5. Deploy. Monitor logs from the App dashboard.

Deploy via doctl (CLI)
1. Install doctl and authenticate:
   doctl auth init
2. Edit `digitalocean/app_spec.yaml` and set `github.repo` to your `owner/repo`.
3. Create managed DB/Redis via UI or doctl.
4. Set secrets in the App spec or via doctl apps secret create.
5. Create app:
   doctl apps create --spec digitalocean/app_spec.yaml

Quick API test (after deploy)
1. Register:
   curl -X POST -H "Content-Type: application/json" -d '{"email":"you@example.com","password":"verystrong"}' https://<app-url>/api
