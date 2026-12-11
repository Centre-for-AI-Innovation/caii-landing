# caii.ki.se landing page

Static landing page for the Centre for AI Innovation (CAII) at Karolinska
Institutet, served at https://caii.ki.se.

Deliberately independent of every CAII project: no project's hosting,
repo, or downtime can affect this page.

## Hosting

- Azure Static Web Apps, Free tier: `swa-landing-caii` in resource group
  `rg-landing-caii`, subscription `cns-rosveb-prod`, region West Europe.
- Public URL: https://caii.ki.se (KI's DNS has a CNAME to the default
  hostname; custom domain bound with CNAME validation on 2026-10-26).
- Default hostname: https://salmon-grass-0f289f103.2.azurestaticapps.net
- TLS is managed by Azure, no renewal work.

## Layout conventions

- Everything under `site/` is published; nothing else in this repo is.
- Static content (about pages, project descriptions) goes in as paths:
  `site/<page>/index.html` -> `caii.ki.se/<page>/`.
- Applications never live here. Each gets its own subdomain,
  `<name>.caii.ki.se`, with its own hosting, auth and lifecycle (one CNAME
  per app in KI's DNS, via KI IT). This page only links to them, and is
  the place to show an app's status (e.g. "paused").
- Keep it free of personal data: content is served from West Europe.

## Working on the site

Source: https://github.com/Centre-for-AI-Innovation/caii-landing

1. Branch from `main`, change files under `site/`, open a pull request.
2. GitHub Actions deploys the PR to a preview environment and posts its
   URL as a comment on the PR. Check the page there.
3. Merge the PR. The merge to `main` deploys to production
   (https://caii.ki.se) within a minute or two. The preview is removed.

`main` is protected: changes only arrive through pull requests, and the
preview deploy must succeed before a PR can merge. No approval is
required, so either of us can merge our own PR.

The Free tier allows 3 preview environments at once; close stale PRs.

## Deploy pipeline and access

- Workflow: `.github/workflows/deploy.yml` (`Azure/static-web-apps-deploy`).
- The deployment token is stored only in the repo secret
  `AZURE_STATIC_WEB_APPS_API_TOKEN`. Rotate it if it may have leaked:

      az staticwebapp secrets reset-api-key --subscription cns-rosveb-prod \
        -g rg-landing-caii -n swa-landing-caii
      az staticwebapp secrets list --subscription cns-rosveb-prod \
        -g rg-landing-caii -n swa-landing-caii --query properties.apiKey -o tsv \
        | gh secret set AZURE_STATIC_WEB_APPS_API_TOKEN -R Centre-for-AI-Innovation/caii-landing

- GitHub: maintainers have Write on the repo; org admins can bypass the
  `main` ruleset only by merging a PR, never by pushing directly.
- Azure: content changes never need Azure access. Settings, custom
  domains and token rotation need write access to `swa-landing-caii`:
  Robert has it through the PIM role [KI] Landing Zone Contributor on
  `cns-rosveb-prod`. KI's delegated RBAC admin role cannot grant
  Contributor (an ABAC condition limits it to a fixed list of roles), so
  giving Tomas Contributor on the resource is a request to KI IT.
- There is no manual deploy path; production is always what is on `main`.

## Current projects

| Subdomain | Project | Repo | Hosting | Status (2026-12-11) |
|---|---|---|---|---|
| caii.ki.se | This landing page | `Centre-for-AI-Innovation/caii-landing` | Static Web App `swa-landing-caii`, `rg-landing-caii` | Live |
| n8n.caii.ki.se | n8n workflow automation with AI models | `../n8n-azure` | VM `vm-n8n-caii`, `rg-n8n-caii` | Paused (VM deallocated); Entra-gated (`GRP_CAII_N8N`) when running |
| rag.caii.ki.se | Landscape intelligence RAG | `../azure_RAG` | VM `vm-rag-caii`, `rg-rag-caii` | Paused indefinitely (VM deallocated); no restart plan, may be retired |
| data.caii.ki.se (proposed) | data @ caii: portal to open data only, small backend; specs open. Managed by Tomas McKenna | Not yet created | Not decided | Planned |

Each new app: its own repo, its own resource group, its own
`<name>.caii.ki.se` CNAME from KI IT (ticket in Swedish), and a row here.
