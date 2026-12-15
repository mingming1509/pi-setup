#!/usr/bin/env bash
# install.sh — install Pi and all my extensions on a fresh server.
# Usage: ./install.sh
set -euo pipefail

PACKAGES=(
  "npm:pi-subagents"
  "npm:pi-effort"
  "npm:pi-memory"
  "npm:pi-provider-omniroute"
)

PI_AGENT_DIR="${HOME}/.pi/agent"

# --- 1. Install Pi (official installer; idempotent, also installs Node if needed) ---
if command -v pi >/dev/null 2>&1; then
  echo "==> pi already installed ($(pi --version 2>/dev/null || echo unknown)), skipping installer"
else
  echo "==> Installing pi via https://pi.dev/install.sh"
  curl -fsSL https://pi.dev/install.sh | sh
  export PATH="${PI_AGENT_DIR}/bin:${PATH}"
fi

if ! command -v pi >/dev/null 2>&1; then
  echo "error: pi not found on PATH after install (checked ${PI_AGENT_DIR}/bin)" >&2
  exit 1
fi

# --- 2. Install npm packages (extensions) ---
for pkg in "${PACKAGES[@]}"; do
  echo "==> pi install ${pkg}"
  pi install "${pkg}"
done

echo
echo "Done. Installed packages: ${PACKAGES[*]}"
echo
echo "Note: settings (default model/provider, theme, API keys) are not copied."
echo "Configure your provider auth, e.g. omniroute, then start a new session."
