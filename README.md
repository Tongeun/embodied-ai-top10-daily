# 具身智能 Top10 动态日报

这个仓库用于按天归档具身智能 / Physical AI / Embodied AI / 机器人基础模型 / VLA 的可核验动态。

## 目录结构

- `reports/`：每天一篇中文日报，文件名为 `YYYY-MM-DD.md`
- `outputs/`：可选的中间产物输出目录
- `work/`：本地工作目录，不纳入版本控制
- `scripts/publish_to_github.sh`：创建远端仓库并推送的辅助脚本
- `scripts/publish_daily_report.sh`：生成日报模板、更新索引并自动提交/推送

## 已收录日报

- [2026-06-03](./reports/2026-06-03.md)

## 推送到 GitHub

先完成 GitHub CLI 登录：

```bash
gh auth login -h github.com
```

然后执行：

```bash
bash scripts/publish_to_github.sh embodied-ai-top10-daily
```

如果远端仓库名不是 `embodied-ai-top10-daily`，把脚本参数替换成你想要的名字即可。

## 每日自动提交

当日报内容已经准备好，执行：

```bash
bash scripts/publish_daily_report.sh
```

这个脚本会完成几件事：

- 如果当天的 `reports/YYYY-MM-DD.md` 不存在，就先创建一个标准模板
- 自动刷新 README 里的“已收录日报”列表
- 自动执行 `git add`、`git commit`
- 如果已配置 `origin`，自动 `git push`

也可以指定日期：

```bash
bash scripts/publish_daily_report.sh 2026-06-04
```
