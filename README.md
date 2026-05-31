# Gift by Zema — Coming Soon (sample / production preview)

Static site for **`production.giftbyzema.com`** — use this repo to verify Cloudflare Pages before switching the main domain.

**Live targets**

| URL | Purpose |
|-----|---------|
| `https://production.giftbyzema.com` | Staging / production preview |
| `https://www.giftbyzema.com` | Public coming soon (primary) |
| `https://giftbyzema.com` | Apex — add `@` custom domain in Cloudflare |

## Cloudflare Pages setup

1. **Workers & Pages** → **Create** → **Pages** → **Connect to Git**
2. Repo: **`zemaartisan-ops/sample`**
3. Build settings:
   - **Framework preset:** None
   - **Build command:** *(empty)*
   - **Build output directory:** `/`
4. **Custom domains** → add **`production.giftbyzema.com`**
5. Cloudflare **DNS** (auto-created or manual):
   - **Type:** `CNAME`
   - **Name:** `production`
   - **Target:** your `*.pages.dev` hostname
   - **Proxy:** Proxied (orange cloud)

## GitHub Actions deploy (optional)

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
