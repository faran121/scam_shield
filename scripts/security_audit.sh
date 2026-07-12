#!/usr/bin/env bash
set -euo pipefail

ROOT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")/.." && pwd)"
cd "$ROOT_DIR"

echo "== Scam Shield security audit =="

echo "-- Checking Flutter app for server-only secret names"
if rg -n "ANTHROPIC_API_KEY|URL_REPUTATION_API_KEY|PHONE_REPUTATION_API_KEY|REVENUECAT_API_KEY|SECRET_KEY|SERVICE_ROLE" lib test android ios; then
  echo "Server-only secret marker found in client-side source."
  exit 1
fi

echo "-- Checking for committed environment files"
if find . \( -name ".env" -o -name "*.env" \) \
  | rg -v "^\./build/|^\./\.dart_tool/|^\./ios/Flutter/ephemeral/" ; then
  echo "Environment file appears to be committed or present in the workspace."
  exit 1
fi

if command -v gitleaks >/dev/null 2>&1; then
  echo "-- Running gitleaks"
  gitleaks git . --no-banner --redact
else
  echo "-- Skipping gitleaks: not installed"
fi

if command -v osv-scanner >/dev/null 2>&1; then
  echo "-- Running osv-scanner"
  osv-scanner scan source --lockfile pubspec.lock
else
  echo "-- Skipping osv-scanner: not installed"
fi

if command -v actionlint >/dev/null 2>&1; then
  echo "-- Running actionlint"
  actionlint .github/workflows/ci.yml
else
  echo "-- Skipping actionlint: not installed"
fi

echo "Security audit complete."
