#!/usr/bin/env bash
# Credential-free setup. Checks tools; installs only if a lockfile exists.
set -euo pipefail
cd "$(dirname "${BASH_SOURCE[0]}")/.."

command -v node >/dev/null || { echo "Missing: node" >&2; exit 1; }
echo "node $(node --version)"

if [ -f package-lock.json ]; then
  npm ci
else
  echo "No lockfile, so there are no dependencies to install."
fi
echo "Setup passed."
