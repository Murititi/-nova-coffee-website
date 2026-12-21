#!/usr/bin/env bash
set -euo pipefail

if [[ -z "${OPENROUTER_API_KEY:-}" ]]; then
  echo "Missing OPENROUTER_API_KEY."
  echo "Add it as a GitHub Codespaces secret, then restart your Codespace."
  exit 1
fi

export ANTHROPIC_BASE_URL="https://openrouter.ai/api"
export ANTHROPIC_AUTH_TOKEN="$OPENROUTER_API_KEY"
export ANTHROPIC_API_KEY=""

if ! command -v claude >/dev/null 2>&1; then
  echo "Claude Code is not installed or is not on PATH. Rebuild the Codespace container."
  exit 1
fi

exec claude "$@"
