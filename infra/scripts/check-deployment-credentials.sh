#!/usr/bin/env bash

set -euo pipefail

missing=()

[[ -n "${AZURE_CLIENT_ID:-}" ]] || missing+=("AZURE_CLIENT_ID")
[[ -n "${AZURE_TENANT_ID:-}" ]] || missing+=("AZURE_TENANT_ID")
[[ -n "${AZURE_SUBSCRIPTION_ID:-}" ]] || missing+=("AZURE_SUBSCRIPTION_ID")

if (( ${#missing[@]} > 0)); then
  echo "::error::Missing Azure deployment credentials: ${missing[*]}"
  echo "Configure these values as GitHub Actions secrets on the repository or production environment, then rerun the deployment."
  echo "Required secrets: AZURE_CLIENT_ID, AZURE_TENANT_ID, AZURE_SUBSCRIPTION_ID"
  exit 1
fi

echo "Azure deployment credentials are configured."
