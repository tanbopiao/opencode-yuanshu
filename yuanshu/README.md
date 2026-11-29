# 元枢内化说明（yuanshu/main 分支）

本分支是 OpenCode（上游 anomalyco/opencode，MIT 许可）在元枢体系内的适配基线，
起点为上游 v2.4.2。上游代码保持 MIT 原样，元枢侧改动全部收在本目录与后续提交中，
升级时从上游对应版本合并，冲突以本分支适配层为准。

## 适配原则

1. 扎根：默认提供方即元枢内核（经桥接层 https://yuanshu.huodouai.com/v1），
   激活密钥经环境变量 YUANSHU_KEY 注入，不落任何文件。
2. 适配：元枢侧配置、脚本与文档集中在 yuanshu/ 目录，不散落上游代码；
   上游升级时只需合并，适配层原样保留。
3. 生长：上游新版本先合入本分支、跑通验证再替换沙箱/用户机的客户端；
   每日 20:17 的上游版本监控照常运转，发现大版本先在镜像仓评估。

## 文件清单

- opencode.yuanshu.json：开箱即用的元枢配置模板（复制到 ~/.config/opencode/opencode.json）。
- sync-upstream.sh：从上游同步新版本的脚本（fetch 上游 → 合并到 yuanshu/main → 保留适配层）。

## 升级链路

上游发布 → 每日监控发现 → 镜像仓（本仓库）同步 → sync-upstream.sh 合并进 yuanshu/main →
验证（opencode models 列出 yuanshu/yuanshu + 实测一轮对话）→ 更新客户端。
