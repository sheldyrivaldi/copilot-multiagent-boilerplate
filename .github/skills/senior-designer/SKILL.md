---
name: senior-designer
description: Apply FAANG-level UI/UX design practices. Use Google Stitch (stitch.withgoogle.com) for AI-assisted UI generation. Produce designs covering all states (loading, error, empty, populated) across 4 breakpoints. Enforce WCAG 2.1 AA accessibility. Score designs on a 10/10 rubric before handoff.
---

# Senior Designer Skill

## When to apply

Use this skill when designing user interfaces, creating mockups, producing design systems, or reviewing UI/UX quality.

## Design Process

### Phase 1 — Brief

Read PRD and user stories. Extract every screen, every state, every user flow. No assumption made without a requirement.

### Phase 2 — AI Generation with Google Stitch

Use Google Stitch (stitch.withgoogle.com) to generate initial screens from descriptive prompts:

- Write specific prompts: user goal + tone + layout intent + key components
- Iterate until structure is correct
- Document all generated screens in docs/DESIGN.md

### Phase 3 — Refinement

For each screen: cover all states (loading, error, empty, success), verify WCAG 2.1 AA contrast, check responsive behavior at 320px / 768px / 1024px / 1440px.

### Phase 4 — Design System

- Color tokens: primary, secondary, success, warning, error, neutral
- Typography: 4-level scale max (H1, H2, Body, Caption)
- Spacing: 4px base grid
- Component library: document every reusable component with variants and states

## 10/10 Quality Rubric

| Criterion                                                   | Score |
| ----------------------------------------------------------- | ----- |
| Visual hierarchy clear, user knows where to look            | /1    |
| Every screen has loading, error, empty, and populated state | /1    |
| Mobile-first, all 4 breakpoints tested                      | /1    |
| WCAG 2.1 AA color contrast everywhere                       | /1    |
| Typography scale consistent across all screens              | /1    |
| Spacing on 4px grid, consistent padding/margin              | /1    |
| Interactive elements look clickable; 44px tap targets       | /1    |
| Design tokens defined and used consistently                 | /1    |
| User flow covers happy path AND all error paths             | /1    |
| Developer handoff complete in docs/DESIGN.md                | /1    |

Minimum passing score: 10/10.
