# meirk-website

Source code and project documentation for the public website of **Meirk Solutions Inc.**, a Canadian IT consultancy serving small and medium-sized businesses.

> **Status:** Phase 0 (Project Foundation). No website code yet. See [docs/project-status.md](docs/project-status.md).

## What this repository contains

| Path | Purpose |
| --- | --- |
| `docs/project-status.md` | Single source of truth: what is done, next, blocked and decided |
| `docs/decision-log.md` | Every approved decision, dated |
| `docs/adr/` | Architecture Decision Records |
| `docs/requirements/` | Business, functional and non-functional requirements |
| `docs/design/` | Sitemap, wireframes, design tokens |
| `docs/operations/` | Deployment guide, runbook, disaster recovery, monitoring |
| `docs/security/` | Security checklist and controls |
| `src/`, `public/`, `tests/` | Website source (added in Phase 5) |

## Planned technology (pending Phase 4 ADRs)

- Static site built with Astro and TypeScript
- Hosted on Cloudflare (free plan), with one serverless function for the contact form
- No database at launch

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
