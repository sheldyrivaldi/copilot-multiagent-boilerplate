# Design Document

> **Template** — Filled by Designer Agent during Phase 3 (UI/UX Design).
> All screens must score 10/10 before any development begins.

## Overview

| Field          | Value   |
| -------------- | ------- |
| Product        | —       |
| Designer Agent | Phase 3 |
| Last Updated   | —       |
| Status         | Draft   |

---

## Design System

### Color Tokens

| Token               | Value | Usage                         |
| ------------------- | ----- | ----------------------------- |
| `--color-primary`   | —     | Primary CTA, links            |
| `--color-secondary` | —     | Secondary actions             |
| `--color-success`   | —     | Confirmations, success states |
| `--color-warning`   | —     | Warnings, caution states      |
| `--color-error`     | —     | Errors, destructive actions   |
| `--color-neutral-*` | —     | Backgrounds, borders, text    |

### Typography Scale

| Role    | Size | Weight | Usage            |
| ------- | ---- | ------ | ---------------- |
| H1      | —    | —      | Page titles      |
| H2      | —    | —      | Section headers  |
| Body    | —    | —      | Main content     |
| Caption | —    | —      | Labels, metadata |

### Spacing System

Base unit: 4px grid.
All padding, margin, and gap values must be multiples of 4px.

### Component Library

_(Designer Agent documents each component with variants and states here)_

---

## Screen Inventory

| Screen | Route | P0/P1/P2 | Stitch Link | Score |
| ------ | ----- | -------- | ----------- | ----- |
| —      | —     | —        | —           | —/10  |

---

## Screen Details

> For each screen, document all states: loading, error, empty, populated.
> Cover all 4 breakpoints: 320px (mobile), 768px (tablet), 1024px (desktop), 1440px (wide).

### [Screen Name]

**Route**: `/path`
**Priority**: P0 / P1 / P2

**States:**

- **Loading**: [description]
- **Empty**: [description / zero-state message]
- **Populated**: [description]
- **Error**: [description / error message]

**Responsive behavior:**

- Mobile (320px): [layout]
- Tablet (768px): [layout]
- Desktop (1024px): [layout]
- Wide (1440px): [layout]

**Accessibility:**

- ARIA roles: [list]
- Keyboard navigation: [describe]
- Minimum contrast: 4.5:1 ✅

**Stitch-generated preview**: [link or embed]

**CEO score**: — / 10

---

## User Flows

### [Flow Name]

**Goal**: [what the user wants to accomplish]

```
[Step 1] → [Step 2] → [Step 3] → [Success state]
                  ↓
              [Error path] → [Recovery]
```

---

## Developer Handoff Notes

- Color token mapping to Tailwind: [document here]
- Component → shadcn/ui mapping: [document here]
- Animations and transitions: [document here]
- Assets and icons: [list sources]

---

_(Designer Agent will populate this document during Phase 3)_
