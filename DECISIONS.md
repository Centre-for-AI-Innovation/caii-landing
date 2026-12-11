# Decisions: caii.ki.se landing page

Dated, append-only.

## 2026-10-25: Landing page leaves the RAG VM

The page was served by Caddy on the RAG's VM (`vm-rag-caii`), so pausing
the RAG (until December 2026) would take caii.ki.se down, and every future
project would depend on that VM. Moved to Azure Static Web Apps, Free tier
(`swa-landing-caii`, `rg-landing-caii`, West Europe; SWA has no Sweden
Central region), in this separate repo. Page content unchanged. Security
headers in `site/staticwebapp.config.json`. Convention: static content as
paths here; every application on its own `<name>.caii.ki.se` with its own
hosting. Registering the `Microsoft.Web` provider was needed first. The
old, unused Azure DNS zone for caii.ki.se in `rg-rag-caii` was deleted.

## 2026-10-26: Custom domain live

TXT validation was impossible (caii.ki.se already had a CNAME, which
allows no other records), so KI IT first repointed the CNAME to
`salmon-grass-0f289f103.2.azurestaticapps.net`, then the domain was bound
with CNAME validation. Ready in about 5 minutes; Azure-managed certificate
(GeoTrust, renewed automatically). Verified: 200 over HTTPS, content
identical to `site/index.html`, headers present, HTTP redirects to HTTPS.
The first request hit an edge node without the new certificate for a
moment; harmless.

## 2026-12-11: Shared repo on GitHub, deploys via GitHub Actions

Tomas McKenna joins as a maintainer. Manual SWA CLI deploys from a local
folder would let two people overwrite each other's work, so the repo moved
to `Centre-for-AI-Innovation/caii-landing` and `deploy.sh` was removed.
GitHub Actions deploys `main` to production and each PR to a preview
environment. Public repo, because the org's Free plan cannot protect
branches on private repos and the content is public anyway; the
deployment token is only in a repo secret. Ruleset on `main`: PRs only,
preview deploy must pass, no required approval (two people, low-risk
page). Azure: content changes need no Azure access at all. Giving Tomas
Contributor on the `swa-landing-caii` resource failed: the group
`Az_cns-rosveb-prod_Contributor` holds Role Based Access Control
Administrator with an ABAC condition listing 131 assignable roles, none
of which covers Static Web Apps. That assignment goes through KI IT.

## 2026-12-11: data @ caii planned as its own app

"data @ caii" will have a backend, so under the layout rules it is an
application, not a page here: its own repo, resource group, hosting and
lifecycle, proposed at `data.caii.ki.se` (CNAME via KI IT once the
hosting exists). Tomas McKenna manages and develops it. Specs, hosting
and data classification are still open; this repo only links to it.

## 2026-12-11: data @ caii is open data only

The portal publishes open data only: no personal data, and nothing
pseudonymised (pseudonymised data is still personal data under GDPR).
That removes the Sweden Central requirement, so the same region and
services as this page (for example Static Web Apps Standard with an
integrated API) are possible. Hosting is still to be decided with the
specs.
