#!/usr/bin/env bash
# 安装/升级 dshmarket（Linux / macOS 入口）。
set -euo pipefail
SCRIPT_DIR="$(cd "$(dirname "${BASH_SOURCE[0]}")" && pwd)"
if node "$SCRIPT_DIR/install-dshmarket.mjs" "$@"; then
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
