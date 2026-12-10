# Meirk Solutions Website: Requirements (Phase 2)

**Status:** Approved by Olaniran on 2026-12-10 (decision R1). This is the baseline for design (Phase 3), architecture (Phase 4), build (Phase 5) and acceptance testing (Phase 7). Changes to it go through a pull request and a decision log entry.

**Living copy:** [Requirements doc](https://claude.ai/artifact/FEeQtMJMv7gNhpP9nBbXxk). Sources: [Phase 0 plan](https://claude.ai/artifact/BjnssbCxCaD72kR9UBPSWH), [Service Portfolio and Positioning](https://claude.ai/artifact/XGtqCa6tDQuFwPzr3STqih), [Launch Scope](https://claude.ai/artifact/2yXpofYBVhxcGQyBG9VZfh), and decisions D1 to D14 in [decision-log.md](../decision-log.md).

**Summary:** a 13-page marketing website whose one job is to get qualified small businesses to book a free 30-minute call.

**IDs:** BR = business requirement, FR = functional, NFR = non-functional. Priority uses MoSCoW: Must (launch blocker), Should (launch if possible), Could (after launch).

## Business requirements

The site succeeds if it produces booked discovery calls from the right kind of business, at near-zero running cost, without making claims we cannot back up.

| ID | Requirement | Measured by |
| --- | --- | --- |
| BR-1 | Generate qualified leads: SMB owners or managers who book a free 30-minute call or send an enquiry | Booked calls and enquiries per month (baseline set after 2 to 3 months) |
| BR-2 | Establish credibility for a new firm without testimonials, using founder experience, a clear method and plain language | Bounce rate on Home and About; qualitative feedback from first calls |
| BR-3 | Present the 8 approved service divisions so a visitor finds the relevant one within 2 clicks | Usability check with 3 people outside the business before launch |
| BR-4 | Be found by local and Canadian businesses searching for IT help | Search Console impressions and clicks for target terms; Google Business Profile listing |
| BR-5 | Replace the expired Squarespace page on meirksolutions.com as soon as practical | Live site on the domain |
| BR-6 | Keep recurring cost near zero: hosting CA$0 per month; any paid item needs approval | Monthly cost log |
| BR-7 | Support growth: new divisions, case studies and a blog can be added without redesign | Adding a page needs only a content file and a pull request |
| BR-8 | Stay honest: no unverifiable claims (testimonials, statistics, certifications, partners, 24/7 support) | Content review checklist before every release |

**Primary visitor:** an owner or manager of a business with roughly 5 to 100 staff, without an in-house IT team, looking for help with a specific problem (cloud, website, email, security, automation) or general IT support.

**Secondary visitors:** technical founders of startups looking for DevOps or cloud help; future food-business pilot clients; potential partners or hires.

## Functional requirements

All Must items are launch blockers; there are 21 of them.

### Pages and navigation

| ID | Requirement | Priority | Traces to |
| --- | --- | --- | --- |
| FR-1 | The site has the 13 approved pages: Home, Services, 7 division pages, About, Contact, Privacy Policy, Terms of Use | Must | BR-3, Launch scope Q1 |
| FR-2 | Header on every page: logo (links Home), Services dropdown listing the 7 division pages, About, Contact, and a "Book a free call" button | Must | BR-1, BR-3 |
| FR-3 | Footer on every page: "Based in Airdrie, Alberta, serving businesses across Canada", info@meirksolutions.com, links to Privacy Policy and Terms, "© Meirk Solutions Inc." | Must | BR-2, Q3 |
| FR-4 | Navigation works by mouse, touch and keyboard, and collapses to a menu button on small screens | Must | NFR-A1 |
| FR-5 | A custom 404 page links back to Home, Services and Contact | Must | BR-1 |
| FR-6 | Services page shows all 8 divisions as cards; the Data and Business Intelligence card links to Contact instead of its own page | Must | D7 |

### Page content

| ID | Requirement | Priority | Traces to |
| --- | --- | --- | --- |
| FR-7 | Home shows the approved headline, tagline, the 8 division cards, a 4-step "how we work", the 6 industries, and a call to action at top and bottom | Must | D8 |
| FR-8 | Each division page has: the problem, what the client gets ("deliver now" items only), how it works, a fixed-scope starter offer (no price), 4 to 6 FAQs, and a call to action | Must | D7, BR-8 |
| FR-9 | About shows founder name and photo, background (8+ years), how we work, values (Reliability, Clarity, Growth) and location | Must | Q4, BR-2 |
| FR-10 | Content is stored as Markdown or structured content files so a new division, case study or post needs no code change | Must | BR-7 |

### Lead capture

| ID | Requirement | Priority | Traces to |
| --- | --- | --- | --- |
| FR-11 | "Book a free 30-minute call" opens Olaniran's Google Calendar booking page in a new tab | Must | BR-1 |
| FR-12 | Contact form fields: name, email, business name (optional), "What do you need help with?" (8 divisions plus "Not sure"), message, and a required privacy consent checkbox linking to the Privacy Policy | Must | Launch scope |
| FR-13 | The form validates input in the browser and again on the server, with clear, accessible error messages | Must | NFR-S3 |
| FR-14 | Each valid submission is emailed to info@meirksolutions.com within 1 minute, with the visitor's email as reply-to | Must | BR-1 |
| FR-15 | Spam protection: Cloudflare Turnstile plus a hidden honeypot field; rejected submissions show a polite retry message | Must | NFR-S4 |
| FR-16 | After submitting, the visitor sees a confirmation page stating a reply within 1 business day, with the booking link | Must | Q2 |
| FR-17 | The visitor receives an automatic "we received your message" email | Should | Depends on email service choice in Phase 4 |
| FR-18 | The website stores no form data; if email delivery fails, the visitor sees an error with info@meirksolutions.com as a fallback | Must | NFR-P1 |

### Search and sharing

| ID | Requirement | Priority | Traces to |
| --- | --- | --- | --- |
| FR-19 | Every page has a unique title, meta description, canonical URL, and Open Graph and social sharing image | Must | BR-4 |
| FR-20 | `sitemap.xml` and `robots.txt` are generated automatically | Must | BR-4 |
| FR-21 | Structured data: Organization and ProfessionalService (LocalBusiness) with Airdrie, Alberta area served; FAQPage on division pages | Should | BR-4 |
| FR-22 | www.meirksolutions.com redirects permanently to meirksolutions.com (or the reverse; one canonical host) | Must | BR-5 |
| FR-23 | Cookie-free analytics records page views and clicks on the booking button and form submissions | Must | BR-1 |

### Later (Could)

FR-24 Case studies section; FR-25 Insights or blog; FR-26 newsletter sign-up with CASL-compliant consent; FR-27 Data and BI division page; FR-28 French version.

## Non-functional requirements

Each target is checked automatically on every pull request where a tool exists, and manually before launch where it does not.

| ID | Area | Requirement | How it is verified |
| --- | --- | --- | --- |
| NFR-A1 | Accessibility | Meets WCAG 2.2 AA: keyboard operable, visible focus, 4.5:1 text contrast, alt text, labelled form fields, no motion without a reduce-motion option | axe in CI; manual keyboard and screen reader pass (NVDA on Windows) |
| NFR-A2 | Accessibility | Usable at 200% zoom and from 320 px wide screens | Manual check |
| NFR-P1 | Privacy | No personal data stored on Cloudflare; form data goes only to Google Workspace | Architecture review; code review |
| NFR-P2 | Privacy | No cookies set for analytics or tracking, so no cookie banner | Browser storage inspection |
| NFR-P3 | Privacy | Privacy Policy names Olaniran as accountable person and info@meirksolutions.com as privacy contact; reviewed by a legal professional | Legal sign-off before launch |
| NFR-S1 | Security | HTTPS only with HSTS; HTTP redirects to HTTPS | Header scan (e.g. securityheaders.com) |
| NFR-S2 | Security | Security headers: Content-Security-Policy, X-Content-Type-Options, Referrer-Policy, Permissions-Policy, frame-ancestors none | Header scan grade A |
| NFR-S3 | Security | Server-side validation and output encoding for all form input; maximum field lengths | Unit tests |
| NFR-S4 | Security | Form endpoint rate-limited and protected by Turnstile | Test with repeated submissions |
| NFR-S5 | Security | No secrets in the repository; secrets only in Cloudflare and GitHub encrypted settings; dependency and secret scanning on | GitHub secret scanning, Dependabot, CodeQL |
| NFR-R1 | Performance | Lighthouse mobile score 90+ for Performance, Accessibility, Best Practices and SEO on every page | Lighthouse CI on pull requests |
| NFR-R2 | Performance | Largest Contentful Paint under 2.5 s and Cumulative Layout Shift under 0.1 on a mid-range phone | Lighthouse; Cloudflare Web Analytics or equivalent |
| NFR-R3 | Performance | Page weight under 500 KB on first load, excluding the founder photo's first view | Build report |
| NFR-O1 | Reliability | Uptime monitoring with email alerts within 5 minutes of an outage | Monitoring tool chosen in Phase 4 |
| NFR-O2 | Reliability | Every production deploy can be rolled back to the previous version in under 5 minutes | Rollback rehearsal before launch |
| NFR-O3 | Reliability | Contact form delivery tested before launch and monthly afterwards | Runbook entry |
| NFR-C1 | Cost | Hosting, DNS and SSL at CA$0 per month; total new recurring cost under CA$10 per month unless approved | Cost log |
| NFR-M1 | Maintainability | Content changes need only Markdown edits; README explains local setup in under 10 steps | Peer walkthrough |
| NFR-M2 | Maintainability | Supported browsers: last 2 versions of Chrome, Edge, Firefox, Safari (desktop and iOS), Samsung Internet | Manual check on real devices or emulators |

## Content inventory

Claude drafts all page text; Olaniran supplies the few things only the founder can: a headshot, a personal story, a booking link and a legal review.

| Item | Needed for | Who | Notes |
| --- | --- | --- | --- |
| Home, Services and 7 division page copy | FR-7, FR-8 | Claude drafts, Olaniran approves | Written in Phase 3 alongside the design, from the approved portfolio |
| Founder story: 5 to 8 sentences on background, type of work done, why Meirk | FR-9 | Olaniran gives notes, Claude writes | Name employers or projects only if allowed |
| Professional headshot, at least 800 x 800 px | FR-9 | Olaniran | Plain background, good light; a phone photo outdoors is fine |
| Google Calendar booking page for the 30-minute call | FR-11 | Olaniran sets up, Claude guides | Name, length, buffer times, availability hours |
| Logo and brand assets | All pages | Claude proposes in Phase 3, Olaniran picks | 2 to 3 directions |
| Privacy Policy and Terms of Use | FR-1, NFR-P3 | Claude drafts in plain language; legal professional reviews | Short legal review approved (R3) |
| Social sharing image | FR-19 | Claude, from the chosen brand | One default image |
| Google Business Profile | BR-4 | Olaniran creates, Claude guides | Service-area business, no public street address (A4) |

## Constraints, assumptions and risks

### Constraints

- One person runs the business; the site must not imply a team, 24/7 cover or partners (D9, BR-8).
- Hosting on Cloudflare's free plan (D4); GitHub repository is public (D2); every change goes through a pull request and two approval gates (D3).
- Google Workspace Business Starter is the email and calendar platform; MX, SPF, DKIM and DMARC records must not break during launch.
- The domain is billed through Google Workspace and registered with Squarespace Domains.
- English only at launch (D12).

### Assumptions

| # | Assumption | Status |
| --- | --- | --- |
| A1 | Google Calendar appointment booking on Business Starter covers a single free booking page | To confirm in Phase 4 |
| A2 | Traffic stays far below Cloudflare's free limits (100,000 function requests per day) | To confirm in Phase 4 |
| A3 | No French version is needed at launch | Confirmed 2026-12-10 |
| A4 | Google Business Profile is a service-area listing (Airdrie/Calgary region) without a public street address | Confirmed 2026-12-10 |

### Risks

| Risk | Impact | Mitigation |
| --- | --- | --- |
| Content delays (photo, story, legal review) | Launch slips | Track items above; draft copy early |
| DNS cut-over breaks email | Lost client email | Record-by-record plan, keep email records untouched, rehearse, approve separately |
| Spam through the contact form | Noisy inbox | Turnstile, honeypot, rate limiting |
| Broad portfolio reads as unfocused | Fewer enquiries | Clear headline, "deliver now" scope, starter offers; review after 3 months of data |
| Legal text not fit for PIPEDA or Alberta PIPA | Compliance exposure | Professional review before launch |

## Launch acceptance checklist

The site goes live only when every box is ticked and Olaniran gives a separate release approval.

- [ ] All 21 Must functional requirements pass on the preview site
- [ ] Lighthouse 90+ in all four categories on every page (mobile)
- [ ] axe reports zero serious or critical issues; manual keyboard and screen reader pass done
- [ ] Security header scan grade A; HTTPS and redirects verified
- [ ] 5 test form submissions arrive at info@meirksolutions.com; spam test blocked
- [ ] Booking button opens the correct calendar page; a test booking succeeds
- [ ] Content review: no unverifiable claims; spelling checked; Olaniran approves every page
- [ ] Privacy Policy, Terms and form consent wording reviewed by a legal professional
- [ ] DNS cut-over plan approved; email tested before and after the change
- [ ] Rollback rehearsed on the preview environment
- [ ] Search Console verified and sitemap submitted (within a day of launch)

## Decision record

| ID | Date | Decision |
| --- | --- | --- |
| R1 | 2026-12-10 | This document approved as the baseline for design and build |
| R2 | 2026-12-10 | English only at launch, no French version (A3); service-area Google Business Profile, no public street address (A4) |
| R3 | 2026-12-10 | Short legal review of Privacy Policy, Terms of Use and form consent wording before launch. Fixed-fee quotes to be gathered; nothing booked or paid without approval |
