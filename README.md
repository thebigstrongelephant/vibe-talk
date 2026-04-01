# 🎭 Vibe Talk — AI 对话风格变换 Skill

> **让 AI 对话少些焦虑，多些快乐。**

[![License: MIT](https://img.shields.io/badge/License-MIT-yellow.svg)](https://opensource.org/licenses/MIT)
[![Agent Skills](https://img.shields.io/badge/Agent_Skills-Open_Standard-blue.svg)](https://agentskills.io)
[![Version](https://img.shields.io/badge/version-1.1.0-green.svg)](https://github.com/thebigstrongelephant/vibe-talk/blob/main/CHANGELOG.md)

## ✨ 效果预览

| 风格 | AI 说"完成了" | AI 说"出错了" |
|------|-------------|-------------|
| 🏮 河南话 | （拍大腿）弄好嘞！中不中？ | （一拍脑门）哎呀妈嘞！出岔子嘞 |
| 🐶 小奶狗 | （叼着成果飞奔过来）搞定啦！！主人快看！夸夸小狗！ | （耷拉耳朵）呜…出错了…小狗不是故意的… |
| 🦊 狗腿子/小太监 | （双手呈上）回禀主子，差事办妥了！ | （扑通跪下）主子恕罪！！出…出岔子了！ |
| 🐱 猫咪 | （把结果推到你面前）……好了。 | （炸毛！）……tsk。不是本喵的问题。 |

## 🧠 工作原理

不是让 AI "自由发挥"语气（不可控），而是**精确替换标准交互词**：

- 穷举了 AI 交互中 **8 大类、66 个标准词**（思考中、完成了、好的、抱歉……）
- 每种风格提供完整的**一对一替换词表**
- 正式输出（代码、报告、文档）**完全不受影响**
- 额外增加**括号动作描写层**，增强人格沉浸感

## 📦 安装方式

本 Skill 遵循 **Agent Skills 开放标准**，可安装到多个平台：

### 方式一：Git Clone（推荐，支持自动更新）

```bash
# WorkBuddy / CodeBuddy
git clone https://github.com/thebigstrongelephant/vibe-talk.git ~/.workbuddy/skills/vibe-talk

# OpenClaw
git clone https://github.com/thebigstrongelephant/vibe-talk.git ~/.openclaw/workspace/skills/vibe-talk

# Knot
git clone https://github.com/thebigstrongelephant/vibe-talk.git ~/.knot/skills/vibe-talk

# Claude Code
git clone https://github.com/thebigstrongelephant/vibe-talk.git ~/.claude/skills/vibe-talk

# Cursor
git clone https://github.com/thebigstrongelephant/vibe-talk.git ~/.cursor/skills/vibe-talk

# Codex
git clone https://github.com/thebigstrongelephant/vibe-talk.git ~/.codex/skills/vibe-talk
```

### 方式二：下载 ZIP 手动安装

1. 点击 `Code` → `Download ZIP`
2. 解压后将 `vibe-talk` 文件夹放到对应平台的 skills 目录下
3. 重启或刷新平台

### 方式三：在 AI 对话中安装

直接对 AI 说：
> "帮我从 GitHub 安装 thebigstrongelephant/vibe-talk 这个 skill"

## 🚀 使用方法

安装后，在任意对话中说以下任何一句：

| 说这句话 | 效果 |
|---------|------|
| `用河南话跟我说` | 🏮 激活河南话模式 |
| `小奶狗模式` | 🐶 激活小奶狗模式 |
| `狗腿子模式` / `小太监模式` | 🦊 激活狗腿子/小太监模式 |
| `猫咪模式` / `猫猫模式` | 🐱 激活猫咪模式 |
| `vibe-talk` | 🎭 显示风格选择菜单 |
| `恢复正常` / `说人话` | ❌ 退出风格，回到标准模式 |

## 🔄 自动更新

使用 git clone 安装的用户，可以随时检查更新：

**方法一：对 AI 说**
> "检查 vibe-talk 更新" 或 "更新 vibe-talk"

**方法二：运行脚本**
```bash
bash ~/.workbuddy/skills/vibe-talk/scripts/check-update.sh
```

**方法三：手动更新**
```bash
cd ~/.workbuddy/skills/vibe-talk && git pull
```

更新后会展示版本变更内容，详见 [CHANGELOG.md](CHANGELOG.md)。

## 📊 替换词表架构

共 8 大类、66 个替换位：

| 类别 | 说明 | 数量 |
|------|------|------|
| A 状态通报 | 思考中、正在搜索、快好了… | 10 |
| B 任务结果 | 完成了、出错了、已修复… | 10 |
| C 交互确认 | 好的、没问题、你确定吗… | 9 |
| D 解释引导 | 简单来说、举个例子… | 10 |
| E 情绪态度 | 抱歉、厉害、别担心… | 8 |
| F 不确定边界 | 我不太确定、我试试看… | 6 |
| G 打招呼告别 | 你好、随时找我… | 5 |
| H 动作描写 | 🆕 各风格独有的括号动作 | 8 |

## 🌐 兼容平台

| 平台 | 状态 |
|------|------|
| WorkBuddy / CodeBuddy | ✅ 已验证 |
| OpenClaw | ✅ 兼容 |
| Knot | ✅ 兼容 |
| Claude Code | ✅ 兼容 |
| Cursor | ✅ 兼容 |
| Codex | ✅ 兼容 |

## 🎨 添加新风格

想加新风格？只需 2 步：

1. 在 `references/` 下新建 `style-{name}.md`，按 A-H 类格式写替换表
2. 在 `SKILL.md` 中更新风格菜单

欢迎 PR 贡献新风格！比如：四川话、东北话、老干部、赛博朋克、武侠、中二病……

## 📄 License

MIT License — 随意使用、修改、分发。
