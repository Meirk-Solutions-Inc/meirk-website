# 0002. Host the website on Cloudflare

- **Status:** Accepted (direction). Implementation details pending Phase 4.
- **Date:** 2026-12-06
- **Decider:** Olaniran (Product Owner)

## Context

The website must be low-cost, fast, secure and permitted for commercial use. Free plans were checked against official terms in December 2026:

- Vercel Hobby is limited to personal or non-commercial use.
- GitHub Pages may not be used as a free host to run an online business.
- Cloudflare's Self-Serve Subscription Agreement has no non-commercial restriction on free plans (it does prohibit collecting card data on free-plan properties).

## Decision

Use Cloudflare's free plan as the preferred hosting platform for a static site, with a serverless function for the contact form.

## Consequences

- Expected hosting cost: CA$0 per month. Workers Paid (US$5/month minimum) only if free limits are exceeded, and only with approval.
- The apex domain works best with DNS hosted on Cloudflare. Any nameserver or DNS change is a separate, approval-gated production change that must preserve Google Workspace email records (MX, SPF, DKIM, DMARC).
- Cloudflare Email Routing manages MX records and must not be enabled without a plan that protects Google Workspace mail.

## Still to decide (Phase 4)

- Pages versus Workers static assets
- Contact form email delivery method
- Analytics and monitoring tools

## Alternatives considered

Netlify (credit-based free plan that pauses at limit), Vercel Pro (about CA$341/year), Firebase Hosting, AWS/Azure/GCP. See the Phase 0 plan for the comparison.
