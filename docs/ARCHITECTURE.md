# System Architecture

> **Template** — Fill this in when Architect Agent is invoked.
> Tech stack is populated from `docs/PROJECT_STATE.md → ## Confirmed Tech Stack`.

## Overview
[High-level description of the system]

## Tech Stack
| Layer | Technology | Rationale |
|-------|-----------|-----------|
| Backend | [from PROJECT_STATE.md] | — |
| Frontend | [from PROJECT_STATE.md] | — |
| Database | [from PROJECT_STATE.md] | — |
| ORM | [from PROJECT_STATE.md] | — |
| Auth | [from PROJECT_STATE.md] | — |
| Cache | [from PROJECT_STATE.md or "None"] | — |
| Queue | [from PROJECT_STATE.md or "None"] | — |
| AI/ML | [from PROJECT_STATE.md or "None"] | — |
| Styling | [from PROJECT_STATE.md] | — |
| Deploy | [from PROJECT_STATE.md] | — |
| CI/CD | GitHub Actions | — |

## Component Diagram
```
[User Browser / Mobile Client]
         │
         ▼
[Frontend — React+Vite / Next.js / other]
         │  (REST / GraphQL / tRPC)
         ▼
[Backend — Golang Echo / Node.js / Python / other]
         │
    ┌────┴────┐
    ▼         ▼
[PostgreSQL]  [Cache / Queue — Redis / NATS / other]
              │
              ▼
        [AI/ML Service — Python FastAPI (if applicable)]
```

## Data Flow
1. User interacts with UI
2. Frontend calls backend API
3. Backend validates input
4. Service layer handles business logic
5. ORM queries the database
6. Response returned to client

## Key Architectural Decisions
See [docs/DECISIONS.md](./DECISIONS.md)

## API Contracts
See [docs/API_CONTRACTS.md](./API_CONTRACTS.md)

## Non-Functional Requirements
| Requirement | Target |
|-------------|--------|
| Response time (p95) | < 200ms |
| Availability | 99.9% |
| Concurrent users | — |
