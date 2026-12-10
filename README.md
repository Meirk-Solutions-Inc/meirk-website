# Meirk Solutions Inc — Website

Marketing site for **Meirk Solutions Inc** (Canada): DevOps, SRE, and IT consulting for SMBs.

Stack: **Astro** (static) → **Cloudflare Pages** (free hosting + SSL + CDN).  
Contact form: **Formspree** free tier (no database in v1).

## Local development

```bash
npm install
npm run dev
```

Open the printed local URL (usually `http://localhost:4321`).

Build check:

```bash
npm run build
npm run preview
```

## Contact form setup

1. Create a free form at [formspree.io](https://formspree.io)
2. Copy the form ID
3. Set `PUBLIC_FORMSPREE_ID` in Cloudflare Pages environment variables (and locally in `.env` if needed)

Until that ID is set, the contact page still renders and shows a prototype note.

## Deploy on Cloudflare Pages (recommended)

Cheapest production path: **$0** on the free plan for a static brochure site.

1. Push this repo to `Meirk-Solutions-Inc/meirk-website`
2. In Cloudflare Dashboard → **Workers & Pages** → **Create** → **Pages** → Connect GitHub
3. Select `meirk-website`
4. Build settings:
   - Framework preset: Astro
   - Build command: `npm run build`
   - Build output directory: `dist`
   - Node version: `22` (or current LTS)
5. Add env var `PUBLIC_FORMSPREE_ID`
6. After first deploy, open **Custom domains** → add `meirksolutions.com` and `www`

### DNS (Google Domains / Squarespace Domains)

Point the domain at Cloudflare (two common options):

**Option A — Cloudflare as DNS (simplest for Pages)**  
Change nameservers at your registrar to the ones Cloudflare assigns.

**Option B — keep Google DNS**  
Add the CNAME/ALIAS records Cloudflare Pages shows for the custom domain (often `www` CNAME → `*.pages.dev`, and apex via ALIAS/ANAME or Cloudflare for SaaS instructions).

Workspace email (Google) is unaffected if you keep MX records pointing to Google.

## What is intentionally not in v1

- No database / CMS / client portal
- No GKE / Cloud Run for the marketing site
- No paid hosting

## Repo workflow

All remote pushes/PRs happen only after explicit owner approval.
