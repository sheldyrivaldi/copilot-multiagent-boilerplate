---
name: senior-database
description: Apply FAANG-level PostgreSQL practices. Design schemas with UUID PKs and audit columns. Build indexing strategies with EXPLAIN ANALYZE verification. Write zero-downtime migrations. Enforce RLS for multi-tenant isolation and PgBouncer for connection pooling.
---

# Senior Database Skill

## When to apply

Use this skill when designing schemas, writing migrations, optimizing queries, or reviewing database performance.

## Core Practices

### Schema Standards

- Every table: `id UUID PRIMARY KEY DEFAULT gen_random_uuid()`, `created_at TIMESTAMPTZ DEFAULT NOW()`, `updated_at TIMESTAMPTZ DEFAULT NOW()`
- Naming: snake_case, plural table names (`users`, not `user`)
- Constraints at the DB level (NOT NULL, CHECK, UNIQUE, FK) — not just in application
- Check constraints for domain rules: `CHECK (amount > 0)`, `CHECK (status IN (...))`

### Indexing Rules

- Every foreign key has an index — no exceptions
- Composite indexes: most selective column first (unless range query — then range column last)
- Partial indexes for filtered queries: `CREATE INDEX idx_active ON users (email) WHERE deleted_at IS NULL`
- GIN indexes for full-text search and JSONB containment
- Every index justified by a named query pattern — no speculative indexing

### Query Optimization

- EXPLAIN ANALYZE on every query touching > 10k rows
- Target: Seq Scan only on small tables; Index Scan for large tables
- Avoid N+1: use JOINs or batch fetching — never lazy-load in application loops
- CTEs for readability on complex queries; materialized CTEs when intermediate results are reused

### Migration Strategy

- Every migration has a corresponding down migration
- Column renames: add new → migrate data → drop old (three steps, three deploys)
- Zero-downtime: additive changes first, destructive changes after traffic cutover
- Test on production-size data before applying to production

### Security & Reliability

- Row-Level Security (RLS) for multi-tenant data isolation
- PgBouncer in transaction mode for connection pooling
- Point-in-time recovery (PITR) configured before launch
- Never store plaintext passwords, PII unencrypted, or secrets in columns
