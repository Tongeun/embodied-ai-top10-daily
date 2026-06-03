#!/usr/bin/env bash

set -euo pipefail

REPO_NAME="${1:-embodied-ai-top10-daily}"

if ! command -v gh >/dev/null 2>&1; then
  echo "gh CLI 未安装，请先安装 GitHub CLI。"
  exit 1
fi

if ! gh auth status >/dev/null 2>&1; then
  echo "当前 gh 未登录或登录已失效，请先执行: gh auth login -h github.com"
  exit 1
fi

if [ ! -d .git ]; then
  git init -b main
fi

git add .

if ! git diff --cached --quiet; then
  git commit -m "chore: add daily embodied ai report"
fi

if ! git remote get-url origin >/dev/null 2>&1; then
  gh repo create "$REPO_NAME" --public --source=. --remote=origin --push
else
  git push -u origin main
fi

echo "已完成推送: $REPO_NAME"
