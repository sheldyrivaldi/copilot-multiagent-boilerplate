---
name: senior-frontend
description: Apply FAANG-level frontend engineering practices. Optimize for Core Web Vitals (LCP < 2.5s, CLS < 0.1). Use React Server Components correctly. Enforce TypeScript strict mode, WCAG AA accessibility, and 80% test coverage. Apply feature-first architecture with Zustand for global state.
---

# Senior Frontend Skill

## When to apply

Use this skill when building React/Next.js components, pages, hooks, or client-side state management.

## Core Practices

### Component Architecture

- Feature-first folders: `src/features/[name]/components/hooks/utils/`
- Server Components for data-heavy or static content, Client Components for interactivity
- co-locate tests: `[Name].test.tsx` next to `[Name].tsx`
- Never prop-drill more than 2 levels

### Performance Budget

- LCP < 2.5s, FID < 100ms, CLS < 0.1 (Core Web Vitals)
- Bundle size: track with Next.js Analytics or bundlesize
- Code split every route; dynamic-import heavy components
- next/image for all images: always specify width, height, and priority for above-fold

### State Management Rules

- Local state: `useState` for component-local, ephemeral state
- Server state: React Query / TanStack Query for all API data (cache, refetch, loading/error states)
- Global state: Zustand for cross-component, client-only state
- Never mix: each type of state has exactly one home

### TypeScript Standards

- `strict: true` in tsconfig
- No `any` — use `unknown` + type narrowing instead
- Props interfaces defined explicitly — no inline types in JSX
- Zod schemas validate all form input and API responses

### Accessibility (WCAG AA)

- Semantic HTML first
- Every interactive element reachable by keyboard
- axe-react integrated in unit tests — zero violations = passing
- Minimum 4.5:1 contrast ratio for text

### Testing

- Unit: every custom hook and utility (Vitest)
- Component: React Testing Library — test user behavior, not implementation
- API mocking: MSW in component tests
- Coverage gate: 80% line coverage
