#!/usr/bin/env bash
# install.sh — install Pi and all my extensions/skills on a fresh server.
# Usage: ./install.sh
set -euo pipefail

PACKAGES=(
  "npm:pi-subagents"
  "npm:pi-effort"
  "npm:pi-memory"
  "npm:pi-provider-omniroute"
)

SKILLS=(grill-with-docs grilling domain-modeling frontend-design)
PI_AGENT_DIR="${HOME}/.pi/agent"
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"

# --- 1. Install Pi (official installer; idempotent, also installs Node if needed) ---
if command -v pi >/dev/null 2>&1; then
  echo "==> pi already installed ($(pi --version 2>/dev/null || echo unknown)), skipping installer"
else
  echo "==> Installing pi via https://pi.dev/install.sh"
  curl -fsSL https://pi.dev/install.sh | sh
  export PATH="${PI_AGENT_DIR}/bin:${PATH}"
fi

# --- 2. Install npm packages (extensions) ---
for pkg in "${PACKAGES[@]}"; do
  echo "==> pi install ${pkg}"
  pi install "${pkg}"
done

# --- 3. Install skills (vendored copies in ./skills) ---
mkdir -p "${PI_AGENT_DIR}/skills"
for skill in "${SKILLS[@]}"; do
  echo "==> Installing skill: ${skill}"
  rm -rf "${PI_AGENT_DIR}/skills/${skill}"
  cp -r "${SCRIPT_DIR}/skills/${skill}" "${PI_AGENT_DIR}/skills/${skill}"
done

echo
echo "Done. Installed:"
echo "  packages: ${PACKAGES[*]}"
echo "  skills:   ${SKILLS[*]}"
echo
echo "Note: settings (default model/provider, theme, API keys) are not copied."
echo "Configure your provider auth, e.g. omniroute, then start a new session."
