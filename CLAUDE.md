# caii.ki.se landing page

Static page for the Centre for AI Innovation (CAII) at KI, served at
https://caii.ki.se from Azure Static Web Apps. `README.md` has hosting,
layout rules, deploy and the table of CAII projects; `DECISIONS.md` the
history. Keep both updated.

Sibling projects (independent, own repos, own hosting): `../n8n-azure`
(n8n.caii.ki.se, paused) and `../azure_RAG` (rag.caii.ki.se, paused
indefinitely, may be retired). This repo never hosts an application; it only links to them.

## Working rules

- Repo: `Centre-for-AI-Innovation/caii-landing` (public). Maintained by
  Robert and Tomas. Never push to `main`: branch, open a PR, and the
  GitHub Action deploys a preview whose URL it posts on the PR. Merging
  deploys to production. There is no manual deploy.
- Azure commands need `--subscription cns-rosveb-prod`; the CLI's default
  subscription is wrong.
- Only `site/` is published. New static pages: `site/<page>/index.html`.
- Before merging a visible change, share the PR's preview URL for review.
- The repo is public: never commit secrets, tokens or personal data.
- DNS for `caii.ki.se` and any `<name>.caii.ki.se` is KI's; changes go
  through KI IT, drafted in **Swedish**.
- No personal data on the page.
- UK English, no em-dashes, simple language. Commit when verified.
