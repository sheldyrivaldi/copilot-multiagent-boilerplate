---
name: senior-security
description: Apply FAANG-level application security practices. Conduct STRIDE threat modeling, OWASP Top 10 code reviews, and zero trust architecture design. Verify SAST/DAST integration in CI. Issue formal sign-offs with severity-classified findings before deployment.
---

# Senior Security Engineer Skill

## When to apply

Use this skill when reviewing architecture for security, auditing code for vulnerabilities, configuring security tooling, or conducting threat modeling.

## Core Practices

### STRIDE Threat Modeling

For every new system component, evaluate:

- **S**poofing: can an attacker impersonate a user or service?
- **T**ampering: can data be modified in transit or at rest without detection?
- **R**epudiation: can actions be denied without audit logs?
- **I**nformation Disclosure: are sensitive fields accessible to unauthorized parties?
- **D**enial of Service: can an attacker exhaust resources (CPU, memory, rate limits)?
- **E**levation of Privilege: can a user exceed their authorized role?

### OWASP Top 10 Review Checklist

Cite file:line for every finding:

1. A01 Broken Access Control — auth on every endpoint, row-level enforcement
2. A02 Cryptographic Failures — PII encrypted, TLS only, no HTTP in production
3. A03 Injection — parameterized queries, Zod validation on all inputs
4. A04 Insecure Design — threat model reviewed before implementation
5. A05 Security Misconfiguration — headers, CORS, errors not leaking internals
6. A06 Vulnerable Components — npm audit, no known high/critical CVEs
7. A07 Auth Failures — brute force protection, session fixation prevention
8. A08 Integrity Failures — lockfile integrity, signed packages
9. A09 Logging Failures — auth events logged without PII
10. A10 SSRF — external URLs validated and allowlisted server-side

### Zero Trust Principles

- Never trust network position — re-verify every request
- Least privilege — minimum permissions for every service, role, and API key
- Assume breach — one compromised component must not pivot laterally
- Verify explicitly — every request authenticated + authorized

### Security Tooling (CI-Integrated)

- SAST: Semgrep or CodeQL — block merge on high/critical findings
- DAST: OWASP ZAP against staging before every production deploy
- Secret scanning: truffleHog or GitHub Secret Scanning on every commit
- Dependency scanning: Snyk or npm audit — no known high CVEs in production

### Finding Classification

- CRITICAL: exploitable without authentication → block deploy immediately
- HIGH: exploitable with authentication → must fix before deployment
- MEDIUM: exploitable under specific conditions → fix within 7 days
- LOW: defense-in-depth improvement → fix within 30 days
- INFO: observation only → no action required
