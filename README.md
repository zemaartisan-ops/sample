# Gift by Zema — Coming Soon (sample / production preview)

Static site for **`production.giftbyzema.com`** — use this repo to verify Cloudflare Pages before switching the main domain.

**Live targets**

| URL | Purpose |
|-----|---------|
| `https://production.giftbyzema.com` | Staging / production preview |
| `https://www.giftbyzema.com` | Public coming soon (primary) |
| `https://giftbyzema.com` | Apex — add `@` custom domain in Cloudflare |

## Deploy (do this — GitHub Actions alone is not enough)

**Git push worked.** Deploy failed because Cloudflare is not connected yet:

| Issue | Status |
|-------|--------|
| Code on GitHub | OK — `zemaartisan-ops/sample` |
| GitHub Actions deploy | Failed — no `CLOUDFLARE_API_TOKEN` secrets |
| `production.giftbyzema.com` DNS | Missing — subdomain not created yet |

### Recommended: Connect Git in Cloudflare (5 min)

1. [Cloudflare Dashboard](https://dash.cloudflare.com) → **Workers & Pages**
2. **Create** → **Pages** → **Connect to Git**
3. Authorize GitHub → select **`zemaartisan-ops/sample`**
4. Build settings:
   - **Project name:** `sample` (or any name)
   - **Production branch:** `main`
   - **Framework preset:** None
   - **Build command:** leave **empty**
   - **Build output directory:** `/`
5. **Save and Deploy** — wait for green check on `*.pages.dev` URL
6. Open the **pages.dev** preview — confirm the full site loads
7. **Custom domains** → **Set up a custom domain** → **`production.giftbyzema.com`**
8. Cloudflare adds DNS: `CNAME production → <project>.pages.dev` (Proxied)

Test: `https://production.giftbyzema.com/assets/index-Bqrl5Ox3.js` must return **200**.

### Optional: GitHub Actions deploy

Only if you want deploy from Actions instead of Cloudflare Git:

1. Cloudflare → **My Profile** → **API Tokens** → Create → **Edit Cloudflare Workers** template (includes Pages)
2. Copy **Account ID** from dashboard sidebar
3. GitHub → **`zemaartisan-ops/sample`** → **Settings → Secrets → Actions**:
   - `CLOUDFLARE_API_TOKEN`
   - `CLOUDFLARE_ACCOUNT_ID`
4. **Actions** → **Deploy to Cloudflare Pages** → **Run workflow**

## GitHub Actions deploy (reference)

Add repo secrets:

| Secret | Value |
|--------|--------|
| `CLOUDFLARE_API_TOKEN` | API token with **Cloudflare Pages — Edit** |
| `CLOUDFLARE_ACCOUNT_ID` | From Cloudflare dashboard sidebar |

Push to `main` runs `.github/workflows/deploy-cloudflare-pages.yml`.

## Rebuild from monorepo

```bash
cd frontend && npm run build:coming-soon
# copy deploy/coming-soon/* into this repo and push
```
