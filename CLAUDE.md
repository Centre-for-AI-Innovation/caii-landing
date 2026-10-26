# caii.ki.se landing page

Static page for the Centre for AI Innovation (CAII) at KI, served at
https://caii.ki.se from Azure Static Web Apps. `README.md` has hosting,
layout rules, deploy and the table of CAII projects; `DECISIONS.md` the
history. Keep both updated.

Sibling projects (independent, own repos, own hosting): `../n8n-azure`
(n8n.caii.ki.se) and `../azure_RAG` (rag.caii.ki.se, paused until December
2026). This repo never hosts an application; it only links to them.

## Working rules

- Deploy: `./deploy.sh` (needs `az login`; `az account set --subscription
  cns-rosveb-prod` first, the CLI's default subscription is wrong). The
  deployment token is fetched at run time, never stored.
- Only `site/` is published. New static pages: `site/<page>/index.html`.
- Before publishing a visible change, show Robert a preview (for example a
  Claude Artifact or a local file) first.
- DNS for `caii.ki.se` and any `<name>.caii.ki.se` is KI's; changes go
  through KI IT, drafted in **Swedish**.
- No personal data on the page.
- UK English, no em-dashes, simple language. Commit when verified.
