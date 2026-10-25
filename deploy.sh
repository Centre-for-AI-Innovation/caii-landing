#!/usr/bin/env bash
# Deploys site/ to the swa-landing-caii Static Web App (production).
# Fetches the deployment token at run time via az, so it is never stored
# on disk or committed. Requires `az login` and the cns-rosveb-prod
# subscription.
set -euo pipefail
cd "$(dirname "$0")"

SUBSCRIPTION=cns-rosveb-prod
RG=rg-landing-caii
APP=swa-landing-caii

TOKEN=$(az staticwebapp secrets list --subscription "$SUBSCRIPTION" \
  -g "$RG" -n "$APP" --query properties.apiKey -o tsv 2>/dev/null)

npx --yes @azure/static-web-apps-cli@2.0.10 deploy ./site \
  --deployment-token "$TOKEN" --env production
