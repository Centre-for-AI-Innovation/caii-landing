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
  the place to show an app's status (e.g. "paused until December").
- Keep it free of personal data: content is served from West Europe.

## Deploy

    az login
    ./deploy.sh

## Current projects

| Subdomain | Project | Repo | Hosting | Status (2026-10-26) |
|---|---|---|---|---|
| caii.ki.se | This landing page | `../caii-landing` | Static Web App `swa-landing-caii`, `rg-landing-caii` | Live |
| n8n.caii.ki.se | n8n workflow automation with AI models | `../n8n-azure` | VM `vm-n8n-caii`, `rg-n8n-caii` | Live, Entra-gated (`GRP_CAII_N8N`) |
| rag.caii.ki.se | Landscape intelligence RAG | `../azure_RAG` | VM `vm-rag-caii`, `rg-rag-caii` | Paused until December 2026 (VM deallocated) |

Each new app: its own repo, its own resource group, its own
`<name>.caii.ki.se` CNAME from KI IT (ticket in Swedish), and a row here.
