# NextOps application platform

This repository composes the existing NextOps React dashboard and Axion FastAPI ingestion service as Git submodules. The source repositories remain independently versioned; update their pinned gitlinks deliberately and review the source changes before deployment.

## Source applications

- Frontend: `applications/frontend/nextops-dashboard-main/nextops-dashboard-main`
- Backend: `applications/backend`
- Frontend source: https://github.com/rahulsharma582/NextOps-frontend-repository
- Backend source: https://github.com/rahulsharma582/axion-ingestion-service

Clone with submodules:

```bash
git clone --recurse-submodules https://github.com/rahulsharma582/Nextops-Infra.git
```

If already cloned:

```bash
git submodule update --init --recursive
```

## Local application stack

From repository root:

```bash
docker compose -f deployments/docker-compose.yml up --build
```

- Frontend: http://localhost:8080
- FastAPI Swagger: http://localhost:8000/docs
- API liveness: http://localhost:8000/health
- PostgreSQL: localhost:5432 (local development only)

The database is initialized from `database/init.sql`. Supply a non-production local password using the `POSTGRES_PASSWORD` environment variable. Do not commit secrets.

## API compatibility work required

The dashboard's current API configuration calls device/dashboard/alarms endpoints (for example `/devices`, `/dashboard/summary`, and `/alarms`). Axion currently exposes `/health` and telemetry endpoints under `/api/v1/telemetry`. A compatibility API layer or coordinated frontend API contract update is required before the dashboard's live data views can be considered integrated. Do not point production traffic at this stack until those contracts and CORS origins are validated.

## Deployment progression

1. Docker Compose local smoke test.
2. Linux VM deployment (Docker Compose / reverse proxy).
3. Azure App Service deployment for the web/API workloads.
4. Azure Functions for event-driven telemetry processing.
5. Logic Apps for notifications and approval workflows.
6. ACR image publishing and AKS deployment.
7. Monitoring, alerts, rollback and production-readiness tests.

Terraform deployments remain separate from application CI. Run `terraform plan` and review cost, state and resource changes before any apply.
