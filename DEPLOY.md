# Deploy checklist — Meirk Solutions website

## Live preview (already created)

Cloudflare account: `Mkushimo@meirksolutions.com`  
Pages project: `meirk-website`

- Production URL: https://meirk-website.pages.dev/
- Latest production deploy: https://c67c8fa1.meirk-website.pages.dev
- Feature preview: https://feat-brochure-site.meirk-website.pages.dev

Custom domain `meirksolutions.com` is **not** attached yet (approval-gated; must preserve Google Workspace MX/SPF/DKIM/DMARC).

## 1. GitHub repo

Repo: `Meirk-Solutions-Inc/meirk-website` (exists). Brochure scaffold PR: https://github.com/Meirk-Solutions-Inc/meirk-website/pull/4

## 2. Formspree (contact form)

1. Sign up at https://formspree.io (free)
2. Create a form that delivers to `hello@meirksolutions.com`
3. Copy the form ID
4. Add Cloudflare Pages env var: `PUBLIC_FORMSPREE_ID=<id>`

## 3. Cloudflare Pages

1. Create a free Cloudflare account (or use existing)
2. Workers & Pages → Create → Pages → Connect to Git
3. Authorize the `Meirk-Solutions-Inc` org and select `meirk-website`
4. Build config:
   - Build command: `npm run build`
   - Output directory: `dist`
   - Root directory: `/`
   - Environment variable: `PUBLIC_FORMSPREE_ID`
5. Deploy

## 4. Custom domain (meirksolutions.com)

In the Pages project → **Custom domains** → Add `meirksolutions.com` (and `www` if desired).

### If you move DNS to Cloudflare (recommended)

1. Add the domain in Cloudflare
2. At Google Domains / Squarespace Domains, set the Cloudflare nameservers
3. Keep Google Workspace **MX** records exactly as Google shows them so email keeps working

### If you keep Google DNS

Add the DNS records Cloudflare Pages displays for the custom domain (typically a CNAME for `www` and an apex ALIAS/ANAME or forwarded setup per Cloudflare’s instructions).

## 5. Verify go-live

- [ ] `https://meirksolutions.com` loads over HTTPS
- [ ] Mobile nav works
- [ ] Contact form delivers to Workspace inbox
- [ ] `/privacy` is reachable from the footer
- [ ] `robots.txt` and sitemap respond
