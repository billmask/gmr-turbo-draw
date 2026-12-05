#!/usr/bin/env bash
set -euo pipefail
project_root="$(cd -- "$(dirname -- "${BASH_SOURCE[0]}")/.." && pwd)"
test_home="$(mktemp -d /tmp/turbo-draw-test.XXXXXX)"
trap 'rm -rf -- "$test_home"' EXIT
export XDG_CONFIG_HOME="$test_home/config"
export XDG_DATA_HOME="$test_home/data"
export XDG_CACHE_HOME="$test_home/cache"
exec_args=(--headless)
if [[ "${1:-}" == "--visual" ]]; then
  exec_args=()
  shift
fi
for suite in m1 m2; do
  "${GODOT_BIN:-godot}" --path "$project_root" "${exec_args[@]}" --script "res://tests/${suite}_test.gd" "$@"
done
