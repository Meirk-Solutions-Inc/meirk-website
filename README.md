# meirk-website

Source code and project documentation for the public website of **Meirk Solutions Inc.**, a Canadian IT consultancy serving small and medium-sized businesses.

> **Status:** Brochure site prototype implemented (Astro). Ready for Cloudflare Pages deploy after owner approval. See [docs/project-status.md](docs/project-status.md) and [DEPLOY.md](DEPLOY.md).

## What this repository contains

| Path | Purpose |
| --- | --- |
| `src/`, `public/` | Astro website (Home, Services, About, Contact, Privacy) |
| `docs/project-status.md` | Single source of truth: what is done, next, blocked and decided |
| `docs/decision-log.md` | Every approved decision, dated |
| `docs/adr/` | Architecture Decision Records |
| `docs/requirements/` | Business, functional and non-functional requirements |
| `docs/design/` | Sitemap, wireframes, design tokens |
| `docs/operations/` | Deployment guide, runbook, disaster recovery, monitoring |
| `docs/security/` | Security checklist and controls |
| `DEPLOY.md` | Cloudflare Pages + DNS go-live checklist |
| `.github/workflows/ci.yml` | Build verification on PR/push |

## Technology (v1)

- Static site: **Astro + TypeScript**
- Hosting: **Cloudflare Pages** (free plan) — see [ADR 0002](docs/adr/0002-hosting-cloudflare.md)
- Contact: **Formspree** free tier via `PUBLIC_FORMSPREE_ID` (interim; can move to a Pages Function later)
- No database at launch

## Local development

```bash
npm install
npm run dev
```

Build check:

```bash
npm run build
npm run preview
```

## How changes are made

1. A change is proposed with its purpose, impact, risk, cost, testing and rollback plan.
2. The product owner approves the scope.
3. Work happens on a feature branch (`feat/...`, `fix/...`, `docs/...`, `chore/...`) and is opened as a pull request.
4. The product owner reviews and squash-merges the pull request.
5. Production releases need a **separate** release approval. Merging does not deploy.

Direct pushes to `main` are not allowed. Secrets are never committed; see [SECURITY.md](SECURITY.md).

## Public repository notice

This repository is public. Do not commit client information, pricing strategy, financial records, internal risk assessments, credentials or personal data.

## License

Copyright (c) 2026 Meirk Solutions Inc. All rights reserved. See [LICENSE](LICENSE).
