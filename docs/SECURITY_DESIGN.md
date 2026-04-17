# Security Design Review

> **Template** — Filled by Security Agent during Phase 5 (Security Design Review).
> Must be completed before Database Design (Phase 6) begins.

## Overview

| Field        | Value          |
| ------------ | -------------- |
| Product      | —              |
| Reviewer     | Security Agent |
| Last Updated | —              |
| Status       | Draft          |
| Sign-off     | PENDING        |

---

## STRIDE Threat Model

> For each system component defined in `docs/ARCHITECTURE.md`:

### Component: [Name]

| Threat                 | Description                                                   | Severity | Mitigation |
| ---------------------- | ------------------------------------------------------------- | -------- | ---------- |
| Spoofing               | Can an attacker impersonate this component or its users?      | —        | —          |
| Tampering              | Can data be modified in transit or at rest without detection? | —        | —          |
| Repudiation            | Can actions be denied without audit logs?                     | —        | —          |
| Information Disclosure | Can sensitive data leak to unauthorized parties?              | —        | —          |
| Denial of Service      | Can an attacker exhaust this component's resources?           | —        | —          |
| Elevation of Privilege | Can a user exceed their authorized role?                      | —        | —          |

_(repeat per component)_

---

## Authentication Design Review

| Question                                         | Finding | Status      |
| ------------------------------------------------ | ------- | ----------- |
| Session vs JWT — justified for data sensitivity? | —       | PASS / FAIL |
| Token lifetime — appropriate?                    | —       | PASS / FAIL |
| Token storage — cookie with HttpOnly/Secure?     | —       | PASS / FAIL |
| Refresh token rotation implemented?              | —       | PASS / FAIL |
| Logout: can a stolen token be revoked?           | —       | PASS / FAIL |
| Brute force protection on login?                 | —       | PASS / FAIL |
| Account lockout policy defined?                  | —       | PASS / FAIL |

---

## Authorization Design Review

| Question                                                            | Finding | Status      |
| ------------------------------------------------------------------- | ------- | ----------- |
| Can user A access user B's data? How is it prevented at data layer? | —       | PASS / FAIL |
| Are role checks enforced at service layer (not just UI)?            | —       | PASS / FAIL |
| Is there any implicit trust between internal services?              | —       | PASS / FAIL |
| Row-level security enforced in DB for multi-tenant?                 | —       | PASS / FAIL |

---

## Data Classification

| Data Type | Sensitivity                         | Encrypted at Rest | In Transit (TLS) | Retention Period | GDPR Applies |
| --------- | ----------------------------------- | ----------------- | ---------------- | ---------------- | ------------ |
| [type]    | PII / Financial / Internal / Public | Yes / No          | Yes / No         | [period]         | Yes / No     |

---

## Compliance Review

| Regulation | Applicable | Requirements                       | Status |
| ---------- | ---------- | ---------------------------------- | ------ |
| GDPR       | Yes / No   | Right to deletion, export, consent | —      |
| HIPAA      | Yes / No   | —                                  | —      |
| PCI-DSS    | Yes / No   | —                                  | —      |
| SOC 2      | Yes / No   | —                                  | —      |

---

## Security Controls Required

**Controls to implement before development starts:**

- [ ] [control: e.g., "Rate limiting on login endpoint: 5 attempts per 15 minutes per IP"]
- [ ] [control: e.g., "All tokens stored in HttpOnly Secure cookies, not localStorage"]
- [ ] [control: e.g., "Row-Level Security enabled on users, invoices tables"]

**Controls to verify in Phase 11 Code Review:**

- [ ] [check: e.g., "Every API route calls auth verification before any business logic"]
- [ ] [check: e.g., "No raw SQL — Drizzle ORM parameterizes all queries"]

---

## Findings Log

| #   | Severity                       | Finding | File/Component | Remediation | Status          |
| --- | ------------------------------ | ------- | -------------- | ----------- | --------------- |
| 1   | CRITICAL / HIGH / MEDIUM / LOW | —       | —              | —           | OPEN / RESOLVED |

---

## Formal Sign-off

```
Status: PENDING / APPROVED / BLOCKED
Reviewer: Security Agent
Date: —
Conditions: [any conditions attached to approval]

CRITICAL findings: [N]
HIGH findings: [N]
All findings resolved or accepted: Yes / No
```

> APPROVED — no critical or high findings remaining.
> BLOCKED — must resolve all CRITICAL/HIGH before Database Design can begin.

_(Security Agent will populate this document during Phase 5)_
