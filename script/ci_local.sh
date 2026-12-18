#!/usr/bin/env bash
# Local CI for the whole monorepo (ThaiSnapAI + aihubproject) — replaces GitHub Actions.
# Usage: bash script/ci_local.sh [thaisnap|aihub]   (default: both)
set -euo pipefail
ROOT="$(cd "$(dirname "$0")/.." && pwd)"
want="${1:-all}"
if [[ "$want" == all || "$want" == thaisnap ]]; then
  echo "### ThaiSnapAI"; bash "$ROOT/ThaiSnapAI/scripts/ci_local.sh"
fi
if [[ "$want" == all || "$want" == aihub ]]; then
  echo "### aihubproject"; (cd "$ROOT/aihubproject" && npm run ci:local)
fi
echo "### ALL PASS"
