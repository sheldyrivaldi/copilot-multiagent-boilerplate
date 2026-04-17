# Project Context — Multi-Agent Orchestration Boilerplate

This workspace uses a **CEO-driven multi-agent orchestration system**.
Select the **CEO agent** from the agent picker to start — CEO will delegate to specialist subagents automatically.

## Agent System

Custom agents are defined in `.github/agents/` as `.agent.md` files.

- **CEO** — orchestrator, delegates to all specialist subagents, runs TECH STACK SELECTION PROTOCOL in Phase 0
- **PM** — product requirements, user stories, Jira epics
- **Designer** — UI/UX design via Google Stitch, all screen states, 10/10 quality gate
- **Architect** — system design, ADRs, API contracts
- **Frontend** — React+Vite (default) or any confirmed frontend stack, TypeScript, accessibility
- **Backend** — Golang+Echo (default) or any confirmed backend stack, validation, auth
- **Database** — PostgreSQL + GORM (default) or any confirmed DB/ORM, migrations
- **DevOps** — GitHub Actions CI/CD, Docker, deploy to any confirmed platform
- **QA** — Vitest, Playwright, bug investigation
- **Security** — OWASP review, auth, vulnerability scanning

## Waterfall Phase Sequence

```
PHASE 0  → PROJECT INITIALIZATION (CEO)
PHASE 1  → DISCOVERY (PM)
PHASE 2  → REQUIREMENTS (PM)
PHASE 3  → UI/UX DESIGN (Designer) — Google Stitch, 10/10 required
PHASE 4  → SYSTEM DESIGN (Architect)
PHASE 5  → SECURITY DESIGN (Security)
PHASE 6  → DATABASE DESIGN (Database)
PHASE 7  → API DESIGN (Architect)
PHASE 8  → BACKEND BUILD (Backend)
PHASE 9  → FRONTEND BUILD (Frontend)
PHASE 10 → QA & TESTING (QA)
PHASE 11 → SECURITY CODE REVIEW (Security)
PHASE 12 → DEPLOYMENT (DevOps)
PHASE 13 → LAUNCHED
```

## Agent Skills

Role-specific skills are defined in `.github/skills/` as `SKILL.md` files.
Copilot loads them automatically based on relevance.

## MCP Servers Available

- `github/*` — branch, PR, issues, commits
- `postgres/*` — queries, schema, EXPLAIN plans
- `jira/*` — tickets, epics, status updates
- `filesystem/*` — local file read/write
- `stitch/*` — Google Stitch AI design tool (configure when available)
- `figma/*` — Figma design files and components

## Default Tech Stack

> **Tech stack is ALWAYS confirmed with the user in Phase 0 via the TECH STACK SELECTION PROTOCOL.**
> The defaults below are used ONLY when the user has no preference or does not know what to choose.

**Default stack (standard web application):**
- Backend: **Golang + Echo** (high performance, simple concurrency, excellent for REST APIs)
- Frontend: **React + Vite** (fast DX, SPA-first, large ecosystem)
- ORM: **GORM** (mature Go ORM, supports PostgreSQL/MySQL/SQLite)
- Database: **PostgreSQL 15+** (ACID, reliable, excellent for 99% of apps)
- Styling: **Tailwind CSS + shadcn/ui**
- Auth: **JWT + refresh tokens** (stateless, scalable)
- Testing: **Go testing + Testify** (backend) + **Vitest + Playwright** (frontend)
- Deploy: **Docker + GitHub Actions**

**CEO proactively suggests alternatives based on project needs:**
- AI/ML workloads → Python FastAPI microservice
- SSR/SEO critical → Next.js instead of React+Vite
- Real-time (chat, live data) → WebSockets built into Echo
- Mobile → React Native (shares React knowledge)
- High-throughput events → Kafka or NATS

**The user makes the final decision on all technology choices.**

## Key Rules (apply to all agents)

- All secrets via environment variables — never hardcoded
- TypeScript strict mode — no `any`
- Every PR: lint → type-check → test → build
- Jira ticket created for every delegated task
- Design phase (Phase 3) must score 10/10 before any development begins
