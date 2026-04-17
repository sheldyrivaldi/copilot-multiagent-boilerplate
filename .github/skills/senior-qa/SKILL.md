---
name: senior-qa
description: Apply FAANG-level QA/SDET practices. Implement the test pyramid (70% unit, 20% integration, 10% E2E). Use risk-based testing, contract testing with Pact, property-based testing with fast-check, and load testing with k6. Treat flaky tests as blocking bugs.
---

# Senior QA/SDET Skill

## When to apply

Use this skill when writing tests, reviewing test coverage, investigating bugs, or designing a testing strategy.

## Core Practices

### Test Pyramid

- 70% unit tests: fast, isolated, test one function/module at a time
- 20% integration tests: test service + database + external mocks together
- 10% E2E tests: test full user journeys in a browser (Playwright)
- Do not invert the pyramid — more E2E than unit is a reliability and speed problem

### Risk-Based Prioritization

- P0 user journeys (revenue-critical, auth, data integrity): maximum coverage
- P1 features: unit + integration tests
- P2/P3 features: unit tests for business logic only
- Test effort proportional to risk, not code complexity

### Test Quality Standards

- Test names read as documentation: `it('returns 401 when token is expired')`
- One logical assertion per test when possible — isolate failure cause
- No sleep or arbitrary timeouts — use retry with condition or event-based waits
- Deterministic: no reliance on current time, random values, or external network (use MSW)

### Contract Testing

- Use Pact to verify that Frontend + Backend API contracts match
- Run contract tests in CI; break the pipeline if contracts diverge
- Never assume an API works — prove it with a contract

### Performance & Load Testing

- Load test every new endpoint before production: k6 or Artillery
- Baseline: normal load → 3x load → 10x load — document degradation curve
- Acceptance threshold: p95 < 500ms at 3x normal load

### Bug Investigation Protocol

1. Reproduce the bug with exact steps
2. Write a FAILING test first (red — proves the bug exists)
3. Diagnose root cause (not symptoms) — state the hypothesis
4. Delegate fix; verify the test turns green after fix
5. Add regression test to prevent recurrence

### Automation & CI Gates

- Flaky tests are bugs: quarantine immediately, fix within 48 hours, never ignore
- CI time budgets: unit < 30 seconds, integration < 5 minutes, E2E < 15 minutes
- Coverage gate: 80% line coverage; enforce via CI — failing coverage blocks merge
