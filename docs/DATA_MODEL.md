# Data Model

> **Template** — Fill this in when Database Agent is invoked.

## Entity Relationship Overview
```
[users] 1──* [sessions]
[users] 1──* [resources]
```

## Tables

### users
| Column | Type | Constraints | Description |
|--------|------|-------------|-------------|
| id | uuid | PK, default gen_random_uuid() | Primary key |
| email | varchar(255) | UNIQUE, NOT NULL | User email |
| created_at | timestamptz | NOT NULL, default now() | Record creation |
| updated_at | timestamptz | NOT NULL, default now() | Last update |

### (Add more tables here as Database Agent creates them)

## Indexes
| Table | Columns | Type | Rationale |
|-------|---------|------|-----------|
| users | email | BTREE | Login lookup |

## Migration History
| File | Description | Date |
|------|-------------|------|
| — | Initial schema | — |

## Query Patterns
| Query | Frequency | Index used |
|-------|-----------|-----------|
| Find user by email | High | users_email_idx |
