# 具身智能 Top10 动态日报

这个仓库用于按天归档具身智能 / Physical AI / Embodied AI / 机器人基础模型 / VLA 的可核验动态。

## 目录结构

- `reports/`：每天一篇中文日报，文件名为 `YYYY-MM-DD.md`
- `outputs/`：可选的中间产物输出目录
- `work/`：本地工作目录，不纳入版本控制
- `scripts/publish_to_github.sh`：创建远端仓库并推送的辅助脚本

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
