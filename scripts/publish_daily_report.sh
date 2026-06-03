#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
REPORTS_DIR="$ROOT_DIR/reports"
README_PATH="$ROOT_DIR/README.md"

REPORT_DATE="${1:-$(date +%F)}"
REPORT_PATH="$REPORTS_DIR/$REPORT_DATE.md"

if [[ ! "$REPORT_DATE" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
  echo "日期格式无效，请使用 YYYY-MM-DD。"
  exit 1
fi

mkdir -p "$REPORTS_DIR"

if [ ! -f "$REPORT_PATH" ]; then
  cat >"$REPORT_PATH" <<EOF
# 具身智能 Top10 动态日报

日期：$REPORT_DATE

## 3-5 条最重要结论

1. 待补充
2. 待补充
3. 待补充

## 最近可确认更新

### 1. 待补充

- 日期：
- 来源：
- 核心变化：
- 为什么重要：
- 是否有代码/模型/数据/论文：
- 影响：

## 值得继续跟踪的 3 个信号

1. 待补充
2. 待补充
3. 待补充
EOF
  echo "已创建日报模板：$REPORT_PATH"
fi

python3 - "$README_PATH" "$REPORTS_DIR" <<'PY'
from pathlib import Path
import sys

readme_path = Path(sys.argv[1])
reports_dir = Path(sys.argv[2])

text = readme_path.read_text(encoding="utf-8")
report_files = sorted(
    [path.name for path in reports_dir.glob("*.md") if path.name[:4].isdigit()],
    reverse=True,
)
report_lines = [f"- [{name[:-3]}](./reports/{name})" for name in report_files]
section = "## 已收录日报\n\n" + "\n".join(report_lines)

start = text.find("## 已收录日报\n")
if start == -1:
    raise SystemExit("README 缺少“已收录日报”段落。")

next_section = text.find("\n## ", start + 1)
if next_section == -1:
    next_section = len(text)

updated = text[:start] + section + text[next_section:]
readme_path.write_text(updated + ("\n" if not updated.endswith("\n") else ""), encoding="utf-8")
PY

cd "$ROOT_DIR"

git add README.md "$REPORT_PATH" scripts/

if git diff --cached --quiet; then
  echo "没有需要提交的变更。"
  exit 0
fi

git commit -m "docs: add embodied ai report for $REPORT_DATE"

if git remote get-url origin >/dev/null 2>&1; then
  git push origin main
else
  echo "未检测到 origin 远端，已完成本地提交。"
fi

echo "日报已提交：$REPORT_DATE"
