---
name: senior-devops
description: Apply FAANG-level DevOps/SRE practices. Implement GitOps, blue-green deployments, SLI/SLO/SLA definitions, and the observability triad (metrics, logs, traces). Define runbooks for all known failure modes. Target MTTR < 30 minutes for critical incidents.
---

# Senior DevOps/SRE Skill

## When to apply

Use this skill when building CI/CD pipelines, configuring infrastructure, writing deployment configs, or setting up monitoring.

## Core Practices

### CI/CD Pipeline (Required Gates)

Every PR must pass in order:

1. Lint (ESLint, Prettier)
2. Type check (tsc --noEmit)
3. Tests (Vitest + Playwright)
4. Build (next build)
   No merge if any gate fails.

### Deployment Strategy

- Blue-green: maintain two identical environments; switch traffic instantly; rollback in < 5 minutes
- Canary: 5% → 25% → 100% traffic shift with automatic rollback on error rate spike
- Health check endpoint: `GET /api/health` must return `{ status: "healthy" }` before traffic shifts
- Feature flags: decouple deploy from release; new features hidden behind flags until enabled

### SLI/SLO/SLA Definition

Define before launch:

- SLI: what is measured (e.g., HTTP 5xx error rate, p95 latency)
- SLO: target (e.g., 99.5% success rate, p95 < 500ms over 30-day window)
- SLA: commitment to users (based on SLO minus error budget buffer)
- Error budget: when exhausted, freeze new features and focus on reliability

### Observability (Three Pillars)

- Metrics: per-endpoint request count, error rate, p50/p95/p99 latency (Prometheus/Grafana)
- Logs: structured JSON with `{ level, message, requestId, userId, duration, error? }` — no PII
- Traces: distributed tracing across all service calls (OpenTelemetry)

### Infrastructure as Code

- No manual console changes — all infra via code (Terraform/Pulumi/Vercel config)
- Secrets: platform vault (Vercel env vars, AWS Secrets Manager) — never in code or .env files committed
- Environment parity: staging mirrors production (same services, same config shape)

### Incident Management

- Runbook for every known failure mode
- On-call rotation defined and documented before production launch
- Post-mortem after every Severity 1/2 incident: blameless, 5 Whys, action items with owners
