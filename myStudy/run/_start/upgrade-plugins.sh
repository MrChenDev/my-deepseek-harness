#!/usr/bin/env bash
# 升级 dsh profile 插件（Linux / macOS 入口）。
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if node "$SCRIPT_DIR/upgrade-plugins.mjs" "$@"; then
  status=0
else
  status=$?
fi

if [[ -t 0 ]]; then
  printf '\n运行结束，按任意键关闭此窗口...'
  IFS= read -r -n 1 -s _ || true
  printf '\n'
fi

exit "$status"
