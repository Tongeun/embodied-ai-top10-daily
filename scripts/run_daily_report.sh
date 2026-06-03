#!/usr/bin/env bash

set -euo pipefail

ROOT_DIR="$(cd "$(dirname "$0")/.." && pwd)"
WORK_DIR="$ROOT_DIR/work"
DRAFTS_DIR="$WORK_DIR/drafts"
REPORTS_DIR="$ROOT_DIR/reports"
PUBLISH_SCRIPT="$ROOT_DIR/scripts/publish_daily_report.sh"

REPORT_DATE="${1:-$(date +%F)}"
DRAFT_PATH="$DRAFTS_DIR/$REPORT_DATE.md"
REPORT_PATH="$REPORTS_DIR/$REPORT_DATE.md"

if [[ ! "$REPORT_DATE" =~ ^[0-9]{4}-[0-9]{2}-[0-9]{2}$ ]]; then
  echo "日期格式无效，请使用 YYYY-MM-DD。"
  exit 1
fi

mkdir -p "$DRAFTS_DIR" "$REPORTS_DIR"

if [ ! -f "$DRAFT_PATH" ]; then
  cat >"$DRAFT_PATH" <<EOF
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
- 对产业或研究的影响：

## 值得继续跟踪的 3 个信号

1. 待补充
2. 待补充
3. 待补充

## Top10 源检查清单

- [ ] NVIDIA Robotics / Isaac / GR00T 官方新闻与技术博客
- [ ] NVIDIA Isaac Lab 官方与 GitHub
- [ ] Google DeepMind Robotics / Gemini Robotics 官方博客
- [ ] Google DeepMind Open X-Embodiment 与 MuJoCo GitHub
- [ ] Physical Intelligence 官方博客与 openpi GitHub
- [ ] Hugging Face LeRobot 博客、文档、GitHub 与 Hub robotics 标签
- [ ] OpenVLA GitHub / 项目
- [ ] DROID 数据集官网 / GitHub
- [ ] Stanford BEHAVIOR-1K 官网 / GitHub
- [ ] arXiv / GitHub Topics / awesome-physical-ai

## 备注

- 只记录可核验来源并附链接
- 如果当天没有重大更新，明确写“静默更新/趋势观察”，不要编造
EOF
  echo "已创建草稿模板：$DRAFT_PATH"
  echo "请补完草稿后再次执行同一命令以发布并自动提交。"
  exit 0
fi

if rg -n "待补充" "$DRAFT_PATH" >/dev/null 2>&1; then
  echo "草稿中仍包含“待补充”，请先补完后再发布：$DRAFT_PATH"
  exit 1
fi

required_lines=(
  "# 具身智能 Top10 动态日报"
  "日期：$REPORT_DATE"
  "## 3-5 条最重要结论"
  "## 最近可确认更新"
  "## 值得继续跟踪的 3 个信号"
)

for required_line in "${required_lines[@]}"; do
  if ! rg -Fx "$required_line" "$DRAFT_PATH" >/dev/null 2>&1; then
    echo "草稿结构不完整，缺少这一行：$required_line"
    echo "请先补完后再发布：$DRAFT_PATH"
    exit 1
  fi
done

cp "$DRAFT_PATH" "$REPORT_PATH"
echo "已生成正式日报：$REPORT_PATH"

bash "$PUBLISH_SCRIPT" "$REPORT_DATE"
