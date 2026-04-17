# Multi-Agent Orchestration Boilerplate

A **CEO-driven multi-agent system** for VS Code Copilot Agent Mode.

You talk to **one agent (CEO)**. CEO breaks down your request and delegates to the right specialist agents automatically — following a strict FAANG-grade waterfall process.

---

## How It Works

```
You
 │
 ▼
CEO Agent  (always active — orchestrator & gatekeeper)
 │
 ├── PM Agent         → Discovery, requirements, PRD
 ├── Designer Agent   → UI/UX design via Google Stitch (10/10 gate)
 ├── Architect Agent  → System design, ADRs, API contracts
 ├── Security Agent   → Threat modeling, OWASP review
 ├── Database Agent   → Schema, migrations, indexing
 ├── Backend Agent    → API routes, business logic, Zod validation
 ├── Frontend Agent   → React/Next.js components, TypeScript
 ├── QA Agent         → Tests, coverage, bug investigation
 └── DevOps Agent     → CI/CD, deployment, monitoring
```

CEO gates every phase transition. No phase starts until CEO scores the previous phase as complete.

---

## Prerequisites

| Requirement    | Version                          |
| -------------- | -------------------------------- |
| VS Code        | 1.99+                            |
| GitHub Copilot | Agent Mode enabled               |
| Node.js        | 20+                              |
| PostgreSQL     | 15+ (optional, for database MCP) |

---

## Quick Start

### 1. Configure environment variables

```bash
cp .env.example .env.local
# Edit .env.local with your credentials (see Environment Variables section below)
```

### 2. Run setup

**Windows (PowerShell):**

```powershell
Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass; .\scripts\setup.ps1
```

**Mac/Linux:**

```bash
bash scripts/setup.sh
```

> **Common mistakes on Windows:**
>
> | What you typed             | Error                                                  | Fix                                                                                   |
> | -------------------------- | ------------------------------------------------------ | ------------------------------------------------------------------------------------- |
> | `bash scripts/setup.sh`    | `WSL ERROR: execvpe(/bin/bash) failed`                 | WSL not installed. Use PowerShell instead.                                            |
> | `bash scripts/setup.ps1`   | Same WSL error                                         | `.ps1` is a PowerShell file — never run it with `bash`.                               |
> | `.\scripts\setup.ps1` only | `cannot be loaded because running scripts is disabled` | Add `Set-ExecutionPolicy -Scope Process -ExecutionPolicy Bypass;` before the command. |
>
> **TL;DR for Windows:** always open **PowerShell** (not bash, not cmd) and run the command in the table above.

> **Common mistakes on Mac/Linux:**
>
> | What you typed | Error | Fix |
> |---|---|---|
> | `bash scripts/setup.sh` | `Permission denied` | Run `chmod +x scripts/setup.sh` first, then retry. |
> | `bash scripts/setup.sh` | `bash: scripts/setup.sh: No such file or directory` | Make sure you are in the project root (`cd` to the folder containing `README.md`). |
> | `bash scripts/setup.sh` | `node: command not found` | Node.js is not installed. Install via [nodejs.org](https://nodejs.org) or `brew install node`. |
> | `bash scripts/setup.sh` | `npx: command not found` | npx ships with Node.js 5.2+. Reinstall Node.js or run `npm install -g npm`. |
>
> **TL;DR for Mac/Linux:** run commands from the project root in a regular terminal. If permission is denied, `chmod +x` the script first.

### 3. Restart VS Code

MCP servers load on startup. A full restart is required after editing `.env.local`.

### 4. Select the CEO agent

Open Copilot Chat → click the agent picker → select **CEO**.

### 5. Start your project

Type naturally — CEO handles the rest:

```
I want to build a [product description] that can [core capability]. Target user: [persona].
```

---

## The 13-Phase Waterfall

CEO enforces a strict phase sequence. Each phase has an exit checklist. CEO will not advance until all criteria are met.

| Phase | Name                   | Agent     | Key Output                                                    |
| ----- | ---------------------- | --------- | ------------------------------------------------------------- |
| 0     | Project Initialization | CEO       | `docs/PROJECT_STATE.md` created, Jira + GitHub configured     |
| 1     | Discovery              | PM        | Problem validated, personas defined                           |
| 2     | Requirements           | PM        | `docs/PRD.md` with P0/P1/P2 features, acceptance criteria     |
| 3     | UI/UX Design           | Designer  | `docs/DESIGN.md` — ALL screens at 10/10, approved by CEO      |
| 4     | System Design          | Architect | `docs/ARCHITECTURE.md` — C4 diagrams, tech decisions, ADRs    |
| 5     | Security Design        | Security  | Threat model (STRIDE), data classification, security controls |
| 6     | Database Design        | Database  | `docs/DATA_MODEL.md` — schema, indexes, migrations            |
| 7     | API Design             | Architect | `docs/API_CONTRACTS.md` — endpoints, schemas, error codes     |
| 8     | Backend Build          | Backend   | All API routes implemented, tested, reviewed                  |
| 9     | Frontend Build         | Frontend  | All UI screens implemented matching Phase 3 designs           |
| 10    | QA & Testing           | QA        | ≥80% coverage, all P0 journeys passing, zero P0 bugs          |
| 11    | Security Code Review   | Security  | OWASP Top 10 reviewed, formal sign-off issued                 |
| 12    | Deployment             | DevOps    | Blue-green deploy, monitoring live, runbooks written          |
| 13    | Launched               | —         | Project live in production                                    |

**Critical rule**: Phase 3 (Design) must score 10/10 before ANY development (Phases 8–9) begins.

---

## Agent Reference

### CEO

**File**: `.github/agents/ceo.agent.md`
**Always active** — automatically loaded for all conversations.

- Reads `docs/PROJECT_STATE.md` to resume context after restarts
- Scores every phase against a defined exit checklist before advancing
- Creates Jira tickets for every delegated task
- Never generates output directly — always delegates and synthesizes

### PM — Product Manager

**File**: `.github/agents/pm.agent.md` | **Phase**: 1 (Discovery) + 2 (Requirements)

- Working Backwards methodology (Amazon-style PRFAQs)
- RICE prioritization for feature ranking
- Jobs-to-be-Done + CIRCLES framework
- Outputs: `docs/PRD.md`

### Designer — UI/UX Designer

**File**: `.github/agents/designer.agent.md` | **Phase**: 3 (UI/UX Design)

- Uses **Google Stitch** (stitch.withgoogle.com) for AI-assisted UI generation
- Designs all states: loading, error, empty, populated
- Covers 4 breakpoints: 320px / 768px / 1024px / 1440px
- Enforces WCAG 2.1 AA accessibility throughout
- Scores each screen on a 10/10 rubric — CEO must approve before advancing
- Outputs: `docs/DESIGN.md`

### Architect — System Architect

**File**: `.github/agents/architect.agent.md` | **Phase**: 4 (System Design) + 7 (API Design)

- C4 model diagrams (Context, Container, Component)
- Architecture Decision Records (ADRs) in `docs/DECISIONS.md`
- CAP theorem trade-off analysis for distributed components
- Outputs: `docs/ARCHITECTURE.md`, `docs/API_CONTRACTS.md`

### Security — Security Engineer

**File**: `.github/agents/security.agent.md` | **Phase**: 5 (Design Review) + 11 (Code Review)

- STRIDE threat modeling on every system component
- OWASP Top 10 code review with file:line citations
- Issues formal sign-off — CRITICAL/HIGH findings block deployment
- Integrates SAST/DAST in CI pipeline

### Database — Database Engineer

**File**: `.github/agents/database.agent.md` | **Phase**: 6 (Database Design)

- PostgreSQL schema with UUID PKs and audit columns
- Indexing strategy with EXPLAIN ANALYZE verification
- Zero-downtime migration patterns (additive-first)
- Row-Level Security for multi-tenant isolation
- Outputs: `docs/DATA_MODEL.md`

### Backend — Backend Engineer

**File**: `.github/agents/backend.agent.md` | **Phase**: 8 (Backend Build)

- Clean architecture: thin routes → service layer → repository
- Result pattern error handling (no thrown errors across boundaries)
- Zod validation at every API boundary
- Rate limiting, idempotency keys, structured logging (no PII)

### Frontend — Frontend Engineer

**File**: `.github/agents/frontend.agent.md` | **Phase**: 9 (Frontend Build)

- Next.js 14+ App Router with React Server Components
- Core Web Vitals targets: LCP < 2.5s, FID < 100ms, CLS < 0.1
- Feature-first folder structure: `src/features/[name]/`
- TypeScript strict mode, Zustand for global state, React Query for server state
- Designs must match `docs/DESIGN.md` exactly

### QA — QA/SDET Engineer

**File**: `.github/agents/qa.agent.md` | **Phase**: 10 (Testing)

- Test pyramid: 70% unit / 20% integration / 10% E2E
- Vitest + React Testing Library + Playwright
- Risk-based coverage: P0 journeys get maximum coverage
- Flaky tests are blocking bugs — quarantine within 48 hours

### DevOps — DevOps/SRE Engineer

**File**: `.github/agents/devops.agent.md` | **Phase**: 12 (Deployment)

- Blue-green deployments with automatic rollback (< 5 min)
- SLI/SLO/SLA defined before launch
- Observability: metrics, structured logs, distributed traces (OpenTelemetry)
- Runbooks for every known failure mode

---

## Agent Skills

Each agent has a role-specific `SKILL.md` that Copilot loads automatically based on context.

| Skill            | File                                       | Applied when                               |
| ---------------- | ------------------------------------------ | ------------------------------------------ |
| senior-pm        | `.github/skills/senior-pm/SKILL.md`        | Requirements, user stories, prioritization |
| senior-designer  | `.github/skills/senior-designer/SKILL.md`  | UI design, design system, accessibility    |
| senior-architect | `.github/skills/senior-architect/SKILL.md` | System design, ADRs, API contracts         |
| senior-frontend  | `.github/skills/senior-frontend/SKILL.md`  | React components, performance, a11y        |
| senior-backend   | `.github/skills/senior-backend/SKILL.md`   | API routes, service layer, error handling  |
| senior-database  | `.github/skills/senior-database/SKILL.md`  | Schema design, indexing, migrations        |
| senior-devops    | `.github/skills/senior-devops/SKILL.md`    | CI/CD, deployments, observability          |
| senior-qa        | `.github/skills/senior-qa/SKILL.md`        | Test strategy, coverage, automation        |
| senior-security  | `.github/skills/senior-security/SKILL.md`  | Threat modeling, OWASP, zero trust         |

---

## MCP Servers

MCP servers give agents direct access to external tools (GitHub, database, Jira, etc.).

| Server        | Key            | Purpose                        | Package                                   |
| ------------- | -------------- | ------------------------------ | ----------------------------------------- |
| GitHub        | `github/*`     | Branch, PR, issues, commits    | `@modelcontextprotocol/server-github`     |
| PostgreSQL    | `postgres/*`   | Queries, schema, EXPLAIN plans | `@modelcontextprotocol/server-postgres`   |
| Jira          | `jira/*`       | Tickets, epics, status updates | `mcp-atlassian`                           |
| Filesystem    | `filesystem/*` | Local file read/write          | `@modelcontextprotocol/server-filesystem` |
| Google Stitch | `stitch/*`     | AI UI generation (beta)        | Configure when available                  |
| Figma         | `figma/*`      | Design files and components    | Configure when available                  |

MCP configuration lives in `.vscode/mcp.json`. Restart VS Code after editing.

---

## Environment Variables

| Variable             | Required      | Description                                                          |
| -------------------- | ------------- | -------------------------------------------------------------------- |
| `GITHUB_TOKEN`       | Yes           | GitHub Personal Access Token (scope: `repo`, `workflow`, `read:org`) |
| `DATABASE_URL`       | Yes           | PostgreSQL connection string                                         |
| `JIRA_URL`           | Yes           | Your Atlassian instance URL (e.g. `https://yourorg.atlassian.net`)   |
| `JIRA_USERNAME`      | Yes           | Atlassian account email                                              |
| `JIRA_API_TOKEN`     | Yes           | Atlassian API token (from id.atlassian.com/manage/api-tokens)        |
| `FIGMA_ACCESS_TOKEN` | Yes (Phase 3) | Figma Personal Access Token — required for Designer agent            |
| `PROJECT_NAME`       | No            | Project identifier used in Jira/GitHub                               |
| `JIRA_PROJECT_KEY`   | No            | Jira project key (e.g. `APP`)                                        |
| `GITHUB_REPO`        | No            | GitHub repo in `org/repo` format                                     |

**How to get tokens:**

- GitHub token: github.com/settings/tokens → Generate new token (classic)
- Jira token: id.atlassian.com/manage-profile/security/api-tokens

---

## File Structure

```
.github/
  agents/                     ← VS Code custom agents (the real agent files)
    ceo.agent.md              ← CEO orchestrator
    pm.agent.md               ← PM agent (Phase 1 & 2)
    designer.agent.md         ← Designer agent (Phase 3)
    architect.agent.md        ← Architect agent (Phase 4 & 7)
    security.agent.md         ← Security agent (Phase 5 & 11)
    database.agent.md         ← Database agent (Phase 6)
    backend.agent.md          ← Backend agent (Phase 8)
    frontend.agent.md         ← Frontend agent (Phase 9)
    qa.agent.md               ← QA agent (Phase 10)
    devops.agent.md           ← DevOps agent (Phase 12)

  skills/                     ← Agent skills (auto-loaded by Copilot)
    senior-pm/SKILL.md
    senior-designer/SKILL.md
    senior-architect/SKILL.md
    senior-frontend/SKILL.md
    senior-backend/SKILL.md
    senior-database/SKILL.md
    senior-devops/SKILL.md
    senior-qa/SKILL.md
    senior-security/SKILL.md

  copilot-instructions.md     ← Project-wide context (auto-loaded for all agents)
  workflows/
    ci.yml                    ← CI/CD pipeline

.vscode/
  mcp.json                    ← MCP server configuration
  settings.json               ← Copilot agent settings

docs/                         ← Agent output destinations (filled during project)
  PROJECT_STATE.md            ← Current phase, history, blockers (CEO writes)
  DISCOVERY.md                ← Problem, personas, success metrics (PM writes — Phase 1)
  PRD.md                      ← Product requirements (PM writes — Phase 2)
  DESIGN.md                   ← UI/UX designs and system (Designer writes — Phase 3)
  ARCHITECTURE.md             ← System design, C4 diagrams (Architect writes — Phase 4)
  DECISIONS.md                ← Architecture Decision Records (Architect writes)
  SECURITY_DESIGN.md          ← Threat model, sign-off (Security writes — Phase 5)
  DATA_MODEL.md               ← Database schema (Database writes — Phase 6)
  API_CONTRACTS.md            ← API endpoints and schemas (Architect writes — Phase 7)

scripts/
  setup.sh                    ← One-command environment setup

.env.example                  ← Environment variable reference
README.md                     ← This file
```

---

## The `docs/` Folder

These are NOT static documentation — they are **living documents** that agents write to as the project progresses. Never delete them. Each agent knows which file to update.

| File                 | Written by | When        | Contents                                           |
| -------------------- | ---------- | ----------- | -------------------------------------------------- |
| `PROJECT_STATE.md`   | CEO        | Every phase | Current phase, blockers, history                   |
| `DISCOVERY.md`       | PM         | Phase 1     | Problem statement, personas, success metrics       |
| `PRD.md`             | PM         | Phase 2     | Features, acceptance criteria, NFRs                |
| `DESIGN.md`          | Designer   | Phase 3     | All screens, design system, user flows             |
| `ARCHITECTURE.md`    | Architect  | Phase 4     | System components, C4 diagrams, tech stack         |
| `DECISIONS.md`       | Architect  | Ongoing     | ADRs for every major tech decision                 |
| `SECURITY_DESIGN.md` | Security   | Phase 5     | STRIDE threat model, data classification, sign-off |
| `DATA_MODEL.md`      | Database   | Phase 6     | Schema, indexes, migration history                 |
| `API_CONTRACTS.md`   | Architect  | Phase 7     | Endpoints, request/response schemas, error codes   |

---

## Global Rules (enforced by all agents)

- All secrets via environment variables — never hardcoded
- TypeScript strict mode — no `any`
- Every PR: lint → type-check → test → build (all must pass)
- Jira ticket created for every delegated task
- Phase 3 (Design) must score 10/10 before any development begins
- Auth check on EVERY protected route — no exceptions
- Structured logging — no PII ever logged
- OWASP Top 10 verified before every production deployment

---

## Resuming After a Restart

CEO reads `docs/PROJECT_STATE.md` automatically to resume where you left off.
If the file shows `PHASE 3 — In Progress`, CEO will continue from Phase 3 without re-running earlier phases.

Just open Copilot Chat, select CEO, and say:

```
Resume the project.
```

---

## Customizing for Your Project

1. **Change the tech stack**: Edit `.github/copilot-instructions.md` → "Default Tech Stack" section
2. **Add a new agent**: Create a new `.agent.md` file in `.github/agents/`, add a `SKILL.md` in `.github/skills/`, register it in `copilot-instructions.md`
3. **Skip a phase**: CEO can skip phases on your explicit instruction (e.g., "Skip Phase 3, we already have designs")
4. **Change MCP servers**: Edit `.vscode/mcp.json`, restart VS Code
