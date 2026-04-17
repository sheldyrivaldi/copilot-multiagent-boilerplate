# Architecture Decision Records (ADR)

> **Template** — Updated by Architect Agent for every significant tech decision.

## ADR Format
```
## ADR-[number]: [Title]
**Date**: YYYY-MM-DD
**Status**: Proposed | Accepted | Deprecated | Superseded
**Context**: [What situation prompted this decision?]
**Decision**: [What we chose]
**Rationale**: [Why — the reasoning behind the choice]
**Trade-offs**: [What we gain | What we give up]
**Alternatives considered**: [Other options and why we rejected them]
```

---

## ADR-001: Use Next.js App Router
**Date**: —
**Status**: Accepted
**Context**: Need a fullstack React framework with file-based routing and server components.
**Decision**: Next.js 14+ with App Router.
**Rationale**: Unified frontend + API routes, server components for performance, large ecosystem.
**Trade-offs**: Gain: reduced infra complexity. Lose: slight learning curve for App Router patterns.
**Alternatives considered**: Remix (smaller ecosystem), SvelteKit (different language).

---

## ADR-002: Use Drizzle ORM
**Date**: —
**Status**: Accepted
**Context**: Need type-safe database access with migration support for PostgreSQL.
**Decision**: Drizzle ORM + Drizzle Kit for migrations.
**Rationale**: Type-safe by default, lightweight, SQL-like syntax, excellent DX.
**Trade-offs**: Gain: full type safety. Lose: smaller community vs Prisma.
**Alternatives considered**: Prisma (heavier), raw SQL (no type safety).

---

_(Architect Agent will add ADRs here as decisions are made)_
