#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
export TURBO_DRAW_PEN_REPORT="$project_root/.local/pen-test.json"
mkdir -p "$project_root/.local"
printf 'Diagnóstico da caneta: %s\n' "$TURBO_DRAW_PEN_REPORT"
exec "$project_root/bin/draw.sh" "$@" -- --pen-test
