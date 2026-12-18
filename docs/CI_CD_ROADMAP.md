# CI/CD Roadmap

## 1. Overview

This document defines the Continuous Integration and Continuous Deployment (CI/CD) strategy for Deep Dive.

The goal is to establish a repeatable development and deployment process that keeps the application consistent across development, testing, staging, and production environments.

The project uses:

- HTML, CSS, and Vanilla JavaScript for the frontend.
- Leaflet.js for interactive maps.
- Node.js and Express for the backend.
- PostgreSQL for persistent data storage.
- Prisma ORM for database access and migrations.
- Docker for application and database containerization.
- GitHub Actions for automated testing and CI/CD.

The deployment strategy will begin with local development and gradually introduce automated testing, containerization, staging, and production deployment.

---

## 2. Development Workflow

Development follows a controlled workflow to reduce errors and keep changes traceable.

### Branch Strategy

| Branch | Purpose |
|---|---|
| `main` | Stable project version. |
| `feature/*` | New features and functionality. |
| `fix/*` | Bug fixes. |
| `docs/*` | Documentation changes. |

### Development Process

1. Create or switch to an appropriate working branch.
2. Make one focused change at a time.
3. Test the affected functionality locally.
4. Review the changed files.
5. Commit changes using descriptive messages.
6. Push the branch to GitHub.
7. Open a pull request when using feature branches.
8. Run automated checks before merging into `main`.

For documentation and small project changes, atomic commits should be used whenever practical.

### Commit Message Examples

```text
Added map layout
Updated resource filtering
Fixed coordinate validation
Removed unused styles
Added API documentation
```

Each commit should represent one understandable change.

---

## 3. Twelve-Factor App Checklist

Deep Dive should follow the Twelve-Factor App methodology where applicable.

| Factor | Principle | Project Implementation |
|---|---|---|
| I. Codebase | One codebase tracked in version control. | Maintain the project in GitHub. |
| II. Dependencies | Explicitly declare dependencies. | Use `package.json` and `package-lock.json`. |
| III. Config | Store environment-specific configuration separately. | Use environment variables and `.env` files. |
| IV. Backing Services | Treat backing services as attached resources. | Connect to PostgreSQL through `DATABASE_URL`. |
| V. Build, Release, Run | Separate build, release, and execution stages. | Build Docker images, configure releases, and run containers separately. |
| VI. Processes | Run the application as stateless processes. | Keep persistent application data in PostgreSQL or other appropriate storage. |
| VII. Port Binding | Export services through port binding. | Express listens on a configurable port. |
| VIII. Concurrency | Scale through additional processes. | Allow backend instances to run independently when needed. |
| IX. Disposability | Support fast startup and graceful shutdown. | Handle process termination and database disconnection properly. |
| X. Dev/Prod Parity | Keep environments as similar as practical. | Use Docker and consistent dependency versions. |
| XI. Logs | Treat logs as event streams. | Write application logs to standard output and standard error. |
| XII. Admin Processes | Run administrative tasks as separate processes. | Run Prisma migrations and controlled data imports separately. |

---

## 4. Docker Strategy

Docker will provide a consistent environment for running the backend and PostgreSQL database.

### Proposed Docker Structure

```text
DeepDive/
├── client/
├── server/
│   ├── Dockerfile
│   ├── package.json
│   ├── package-lock.json
│   └── prisma/
│       └── schema.prisma
├── docker-compose.yml
└── .dockerignore
```

### Backend Dockerfile

The backend should use a multi-stage Docker build.

The build process should:

1. Use a supported Node.js base image.
2. Install dependencies using the lockfile.
3. Generate the Prisma Client.
4. Copy the required application files.
5. Exclude development-only dependencies from the production runtime where appropriate.
6. Run the backend using a non-root user.
7. Expose the configured application port.

### Multi-Stage Build Example

```dockerfile
FROM node:22-alpine AS dependencies

WORKDIR /app

COPY package*.json ./
RUN npm ci

FROM node:22-alpine AS production

WORKDIR /app

ENV NODE_ENV=production

COPY package*.json ./
RUN npm ci --omit=dev

COPY prisma ./prisma
RUN npx prisma generate

COPY src ./src

USER node

EXPOSE 3000

CMD ["node", "src/server.js"]
```

The exact entry point and Prisma generation requirements must match the final backend structure before this Dockerfile is used.

### Docker Compose

Docker Compose will coordinate local services.

Expected services:

- `api`: Express backend.
- `db`: PostgreSQL database.

The configuration should define:

- Service dependencies.
- Database environment variables.
- Persistent database volumes.
- Internal service networking.
- Port mappings.
- Health checks.
- Restart policies where appropriate.

The backend should connect to the database using the Compose service name inside the Docker network rather than `localhost`.

### Docker Security

- Do not copy `.env` files into Docker images.
- Use `.dockerignore` to exclude unnecessary files.
- Avoid running containers as root.
- Do not hardcode production credentials.
- Use trusted and maintained base images.
- Keep images and dependencies updated.

---

## 5. CI Pipeline

GitHub Actions will automate checks whenever code is pushed or a pull request is opened.

### CI Workflow

```text
Developer pushes changes
          |
          v
GitHub Actions starts
          |
          v
Install dependencies
          |
          v
Validate project structure
          |
          v
Run linting
          |
          v
Run automated tests
          |
          v
Check build or startup
          |
          v
Report workflow result
```

### Required CI Checks

| Check | Purpose |
|---|---|
| Dependency installation | Confirms dependencies install successfully. |
| Linting | Detects code quality and syntax issues. |
| Backend tests | Verifies API and backend behavior. |
| Database tests | Checks database-related functionality using test data. |
| Build validation | Confirms production artifacts or containers can be built. |

The pipeline should stop when a required check fails.

### GitHub Actions Workflow

Suggested file:

```text
.github/
└── workflows/
    └── ci.yml
```

Example initial workflow:

```yaml
name: CI

on:
  push:
    branches:
      - main
  pull_request:
    branches:
      - main

jobs:
  backend-checks:
    runs-on: ubuntu-latest

    defaults:
      run:
        working-directory: server

    steps:
      - name: Checkout repository
        uses: actions/checkout@v4

      - name: Set up Node.js
        uses: actions/setup-node@v4
        with:
          node-version: 22
          cache: npm
          cache-dependency-path: server/package-lock.json

      - name: Install dependencies
        run: npm ci

      - name: Run tests
        run: npm test
```

This is an initial example. The workflow must be adjusted to match the actual scripts, database requirements, and project structure.

The frontend should receive additional checks when a frontend linting or build process is introduced.

---

## 6. Testing Strategy

Testing should occur throughout development rather than being postponed until deployment.

### Testing Levels

| Test Type | Purpose |
|---|---|
| Unit tests | Verify individual functions and modules. |
| Integration tests | Verify communication between application modules and services. |
| API tests | Verify endpoint behavior and response structures. |
| Database tests | Verify database queries, relationships, and constraints. |
| UI tests | Verify interactions and responsive behavior. |
| Manual tests | Verify map navigation and actual gameplay-related data presentation. |

### Important Test Scenarios

- Coordinate input validation.
- X and Z map positioning.
- Handling of unknown coordinates.
- Exact, approximate, and regional location displays.
- Resource and creature filtering.
- Search results.
- Map zooming and panning.
- Custom marker creation, editing, and deletion.
- LocalStorage persistence.
- API failure handling.
- Database connection failure handling.
- Mobile and desktop layouts.

### Test Data

- Use separate test data.
- Do not run automated tests against production data.
- Do not use unverified records as expected exact-coordinate results.
- Reset test data when required to keep tests repeatable.

---

## 7. Deployment Environments

Deep Dive will use separate environments for development, staging, and production.

### Development

Purpose:

- Build new features.
- Test local changes.
- Debug frontend and backend behavior.
- Develop database models and migrations.

Configuration:

- Local frontend development server or static file server.
- Local Express backend.
- Local PostgreSQL database.
- Development environment variables.

### Staging

Purpose:

- Test release candidates.
- Verify database migrations.
- Check frontend and backend integration.
- Validate map behavior before production release.

Configuration:

- Production-like application setup.
- Separate staging database.
- Staging environment variables.
- HTTPS where publicly accessible.

### Production

Purpose:

- Serve the stable application to users.

Configuration:

- Production frontend hosting.
- Production backend deployment.
- Managed or properly maintained PostgreSQL database.
- HTTPS.
- Secure environment variables.
- Logging and monitoring.
- Database backup strategy.

Production credentials and data must remain separate from development and staging.

---

## 8. Deployment Roadmap

### Phase 0: Local Development

- Establish the project directory structure.
- Configure the frontend and backend.
- Connect PostgreSQL.
- Set up Prisma.
- Verify API communication.
- Test the initial map interface.

### Phase 1: Version Control

- Maintain the GitHub repository.
- Use atomic commits.
- Establish branch conventions.
- Keep documentation updated.
- Add `.gitignore` and `.env.example`.

### Phase 2: Automated Testing

- Add backend tests.
- Add API tests.
- Add database integration tests.
- Add frontend validation checks.
- Configure GitHub Actions.

### Phase 3: Containerization

- Create the backend Dockerfile.
- Configure multi-stage builds.
- Create Docker Compose configuration.
- Add PostgreSQL persistent storage.
- Verify local container communication.

### Phase 4: Staging Deployment

- Select hosting infrastructure.
- Configure staging environment variables.
- Deploy the backend and database.
- Deploy the frontend.
- Verify application behavior.
- Test database migrations and backups.

### Phase 5: Production Deployment

- Configure production hosting.
- Enable HTTPS.
- Configure secure database access.
- Deploy the stable application.
- Enable monitoring and logging.
- Establish backup and recovery procedures.

### Phase 6: Continuous Deployment

- Automate deployment after successful CI checks.
- Require approval before production deployment.
- Verify deployment health.
- Maintain a rollback procedure.
- Monitor application errors after release.

---

## 9. Database Migration and Backup Strategy

Prisma migrations must be version-controlled.

### Migration Rules

- Create migrations when database schema changes.
- Review migration files before committing.
- Test migrations against a separate database.
- Apply reviewed migrations during deployment.
- Never use development-only schema reset commands against production.
- Keep application code compatible with the deployed schema during releases.

### Backup Strategy

Production PostgreSQL data must be backed up regularly.

The backup process should:

- Use automated scheduled backups where supported.
- Keep backups separate from the running database.
- Restrict access to backup files.
- Define a reasonable retention period.
- Test restoration procedures.
- Document recovery steps.

A backup is not proven useful until restoration has been tested. Humans have a remarkable talent for discovering this during emergencies.

---

## 10. Monitoring and Logging

Production monitoring should provide visibility into application health and failures.

### Application Monitoring

Monitor:

- Backend availability.
- API response failures.
- Database connectivity.
- Application startup failures.
- Unexpected server errors.
- Resource usage.
- Deployment health.

### Logging Rules

- Write logs to standard output and standard error.
- Include timestamps and severity levels.
- Avoid logging passwords, tokens, or database credentials.
- Keep error messages useful without exposing internal details.
- Separate development debugging logs from production logs.

### Health Checks

The `/api/health` endpoint should be used to verify backend availability.

A separate readiness check may be introduced later to verify that required services, including PostgreSQL, are available.

---

## 11. Rollback and Recovery

A failed deployment must be recoverable without unnecessarily losing data.

### Application Rollback

1. Identify the failed deployment.
2. Stop or disable the faulty release.
3. Restore the previous stable application version.
4. Verify backend and frontend availability.
5. Check logs for remaining errors.
6. Document the incident and corrective action.

### Database Recovery

- Restore from a verified backup when necessary.
- Review migration compatibility before rolling back schema changes.
- Avoid destructive database changes without a recovery plan.
- Preserve existing user data whenever possible.

Application rollback and database rollback must be treated separately because reverting application code does not automatically reverse database changes.

---

## 12. Security and Release Requirements

Before production deployment, verify:

- [ ] No secrets are committed to GitHub.
- [ ] Environment variables are configured.
- [ ] CORS is restricted appropriately.
- [ ] HTTPS is enabled.
- [ ] Database access is restricted.
- [ ] Dependencies are reviewed and updated.
- [ ] Docker containers use appropriate permissions.
- [ ] Database migrations have been tested.
- [ ] Automated tests pass.
- [ ] Backups and recovery procedures are available.
- [ ] Health checks work.
- [ ] Logs do not expose sensitive information.

A production release must not proceed when critical security or data-integrity checks fail.

---

## 13. Future Improvements

The following improvements may be introduced as the project grows:

- Automated frontend deployment.
- Automated Docker image publishing.
- Container image vulnerability scanning.
- Dependency vulnerability checks.
- Deployment notifications.
- More comprehensive end-to-end tests.
- Database performance monitoring.
- Automated backup verification.
- Infrastructure as Code.
- Cloud synchronization for custom markers.
- Separate production and staging release approvals.

These improvements should be prioritized based on actual project requirements rather than added without a clear purpose.

---

## 14. Maintenance Checklist

- Review GitHub Actions workflow results.
- Keep dependencies updated.
- Review Docker base images.
- Check database migrations.
- Verify backup and restoration procedures.
- Review deployment logs.
- Monitor API availability.
- Update environment documentation.
- Keep deployment instructions synchronized with the actual project structure.
- Review this roadmap when the deployment architecture changes.