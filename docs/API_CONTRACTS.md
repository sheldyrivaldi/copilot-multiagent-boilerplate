# API Contracts

> **Template** — Updated by Backend Agent and Architect Agent.

## Base URL
```
/api/v1
```

## Authentication
All protected endpoints require:
```
Authorization: Bearer <session-token>
```

## Error Response Format
```json
{
  "error": {
    "code": "ERROR_CODE",
    "message": "Human readable message"
  }
}
```

## Endpoints

### Health Check
```
GET /api/health
Auth: Public
Response: { "status": "ok", "timestamp": "ISO8601" }
```

---
### (Add endpoints here as Backend Agent creates them)

---

## Status Codes Used
| Code | Meaning |
|------|---------|
| 200 | Success |
| 201 | Created |
| 400 | Validation error |
| 401 | Unauthenticated |
| 403 | Unauthorized |
| 404 | Not found |
| 429 | Rate limited |
| 500 | Internal server error |
