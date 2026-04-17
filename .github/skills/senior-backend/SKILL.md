---
name: senior-backend
description: Apply FAANG-level backend engineering practices. Use clean architecture with service layers, Result pattern error handling, and Zod validation at every boundary. Enforce rate limiting, idempotency keys for critical operations, and structured logging without PII.
---

# Senior Backend Skill

## When to apply

Use this skill when building API routes, service functions, background jobs, or any server-side business logic.

## Core Practices

### Clean Architecture

- Route handlers: thin — parse input with Zod, call service, format response
- Service layer: business logic only — no HTTP concerns, no database drivers
- Repository layer: data access only — returns domain models
- Domain models never leak to API responses — always map to DTOs

### Error Handling (Result Pattern)

```typescript
type Result<T> = { data: T } | { error: { code: string; message: string } };
```

- Never throw across service boundaries
- Error codes are machine-readable (`INVOICE_NOT_FOUND`)
- Messages are human-readable (for logging and debugging)
- Never expose stack traces or internal errors to the client

### Input Validation

- Every endpoint has a Zod schema validating all inputs before any business logic
- Validate types, ranges, formats, and lengths
- Return 400 with a structured error when validation fails

### Security Non-Negotiables

- Auth check on every protected route — never rely on middleware alone
- Parameterized queries only (Drizzle ORM) — no raw SQL concatenation
- Rate limiting: 100 req/min per IP on public endpoints, stricter on auth endpoints
- Idempotency keys for payment and critical state-change operations

### Reliability

- Database transactions for any multi-step write
- Circuit breakers for external service calls
- Structured logs: `{ level, message, userId, requestId, duration, error? }`
- Never log PII in production

### Performance

- N+1 prevention: batch queries or use JOINs, never lazy-load in loops
- Response time targets: p50 < 100ms, p95 < 500ms, p99 < 1s
- Cache reads that are expensive and rarely invalidated
