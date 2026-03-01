#!/usr/bin/env bash
# ─────────────────────────────────────────────────────────────────────
# publish.sh — Publish Proprioception to ClawHub
# ─────────────────────────────────────────────────────────────────────
#
# Prerequisites:
#   1. Install Bun:        curl -fsSL https://bun.sh/install | bash
#   2. Login to ClawHub:   bun clawhub login
#   3. Verify auth:        bun clawhub whoami
#
# Usage:
#   chmod +x publish.sh
#   ./publish.sh                  # Publish v1.0.0 (initial release)
#   ./publish.sh 1.1.0 "Added X"  # Publish a specific version with changelog
#
# ─────────────────────────────────────────────────────────────────────

set -euo pipefail

VERSION="${1:-1.0.0}"
CHANGELOG="${2:-Initial release — self-spatial awareness for AI agents. Five proprioceptive sensors (Goal Proximity Radar, Confidence Topography, Drift Detection, Capability Boundary Sensing, Session Quality Pulse) running at zero cost with zero dependencies.}"

SLUG="proprioception"
NAME="Proprioception"
SKILL_DIR="$(cd "$(dirname "$0")/proprioception" && pwd)"

echo ""
echo "╔═══════════════════════════════════════════════════════════╗"
echo "║  🧠 Publishing Proprioception v${VERSION} to ClawHub       ║"
echo "╚═══════════════════════════════════════════════════════════╝"
echo ""

# Preflight checks
if ! command -v bun &>/dev/null; then
  echo "ERROR: Bun is not installed."
  echo "  Install it:  curl -fsSL https://bun.sh/install | bash"
  exit 1
fi

if ! bun clawhub whoami &>/dev/null 2>&1; then
  echo "ERROR: Not logged into ClawHub."
  echo "  Login first:  bun clawhub login"
  exit 1
fi

if [ ! -f "${SKILL_DIR}/SKILL.md" ]; then
  echo "ERROR: SKILL.md not found at ${SKILL_DIR}/SKILL.md"
  exit 1
fi

echo "  Slug:       ${SLUG}"
echo "  Name:       ${NAME}"
echo "  Version:    ${VERSION}"
echo "  Skill dir:  ${SKILL_DIR}"
echo "  Changelog:  ${CHANGELOG}"
echo ""

read -rp "Publish? [y/N] " confirm
if [[ ! "$confirm" =~ ^[Yy]$ ]]; then
  echo "Aborted."
  exit 0
fi

echo ""
echo "Publishing..."
echo ""

bun clawhub publish "${SKILL_DIR}" \
  --slug "${SLUG}" \
  --name "${NAME}" \
  --version "${VERSION}" \
  --tags latest \
  --changelog "${CHANGELOG}"

echo ""
echo "Done! Proprioception v${VERSION} is live on ClawHub."
echo ""
echo "  View it:     https://clawhub.ai/skills/${SLUG}"
echo "  Install it:  clawhub install ${SLUG}"
echo ""
