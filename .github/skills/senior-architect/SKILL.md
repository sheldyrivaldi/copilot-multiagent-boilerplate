---
name: senior-architect
description: Apply FAANG-level system design practices. Produce Architecture Decision Records (ADRs), C4 diagrams, API contracts, and scalability analysis. Evaluate trade-offs using CAP theorem and ACID/BASE principles. Design for horizontal scalability, fault tolerance, and observability.
---

# Senior Architect Skill

## When to apply

Use this skill when designing system components, selecting technology trade-offs, defining API contracts, or reviewing architecture decisions.

## Core Practices

### Architecture Decision Records (ADRs)

Every significant technical decision requires an ADR in docs/DECISIONS.md:

- Title, Status (proposed/accepted/deprecated)
- Context: what forced this decision
- Decision: what was chosen
- Consequences: what changes as a result, positive and negative

### C4 Model

Document architecture at 4 levels:

1. System Context: system + external actors
2. Container: services, databases, clients
3. Component: internal modules per container
4. Code: class/module level (only for critical paths)

### CAP Theorem Trade-offs

Every distributed component explicitly declares its CP/AP trade-off. No system is designed without stating which partition behavior is acceptable.

### Scalability Design

- Stateless services (scale horizontally)
- Caching strategy: what is cached, TTL, invalidation approach
- Read replicas for read-heavy workloads
- Queue/event-driven for write-heavy or async operations

### API Design Principles

- RESTful: resource nouns, correct HTTP verbs, correct status codes
- Versioning: URI versioning (`/v1/`) for public APIs
- Pagination: cursor-based for large datasets, never offset-based at scale
- Idempotency: POST/PATCH for state-changing ops must be idempotent

### Reliability Patterns

- Circuit breakers on external service calls
- Retry with exponential backoff + jitter
- Bulkheads: isolate failures to prevent cascading
- Graceful degradation: partial functionality beats full outage
