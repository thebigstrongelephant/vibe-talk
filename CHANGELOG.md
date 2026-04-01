# Changelog

本文件记录 Vibe Talk 的所有版本变更，方便用户了解每次更新的内容。

## [1.1.0] - 2026-04-01

### 🌍 跨平台适配
- 适配 Agent Skills 开放标准格式
- 支持 OpenClaw、Knot、Claude Code、Cursor、Codex 等平台
- SKILL.md frontmatter 增加 license、compatibility、metadata 字段

### 🔄 自动更新功能
- 新增 `scripts/check-update.sh` 自动更新检测脚本
- 支持 git 仓库模式和非 git 模式两种检测方式
- 可展示版本号对比和具体变更内容
- 新增 CHANGELOG.md 记录版本变更

### 📝 文档优化
- README 增加多平台安装说明
- 增加自动更新使用方法

## [1.0.0] - 2026-03-31

### 🎭 首发版本
- 替换词表架构：8 大类、66 个标准词替换位
- 首发 4 种风格：河南话、小奶狗、狗腿子/小太监、猫咪
- 每种风格包含完整 A-H 类替换对照表 + 括号动作描写
- 正式输出（代码、文档）免疫，不受风格影响
- 发布到 GitHub：thebigstrongelephant/vibe-talk
