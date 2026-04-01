#!/usr/bin/env bash
# Vibe Talk — 自动更新检测脚本
# 用法: bash scripts/check-update.sh
# 功能: 检测 GitHub 上的最新版本，对比本地版本，展示变更内容

set -euo pipefail

REPO_URL="https://github.com/thebigstrongelephant/vibe-talk.git"
REPO_API="https://api.github.com/repos/thebigstrongelephant/vibe-talk"

# 自动定位 Skill 根目录（脚本所在目录的上一级）
SCRIPT_DIR="$(cd "$(dirname "$0")" && pwd)"
SKILL_DIR="$(cd "$SCRIPT_DIR/.." && pwd)"

echo "🎭 Vibe Talk 更新检测"
echo "========================"
echo ""

# ---- 1. 读取本地版本 ----
LOCAL_VERSION="unknown"
if [ -f "$SKILL_DIR/SKILL.md" ]; then
    LOCAL_VERSION=$(grep -A1 'version:' "$SKILL_DIR/SKILL.md" | head -1 | sed 's/.*version: *"\{0,1\}\([^"]*\)"\{0,1\}/\1/' | tr -d ' ')
fi
echo "📌 本地版本: v$LOCAL_VERSION"

# ---- 2. 检查是否为 git 仓库 ----
IS_GIT_REPO=false
if [ -d "$SKILL_DIR/.git" ]; then
    IS_GIT_REPO=true
fi

# ---- 3. 获取远程最新信息 ----
if $IS_GIT_REPO; then
    echo "🔍 正在从 GitHub 拉取最新信息..."
    cd "$SKILL_DIR"
    git fetch origin 2>/dev/null || {
        echo "⚠️  无法连接到 GitHub，请检查网络。"
        exit 1
    }

    # 检查是否有新提交
    LOCAL_HEAD=$(git rev-parse HEAD 2>/dev/null)
    REMOTE_HEAD=$(git rev-parse origin/main 2>/dev/null)

    if [ "$LOCAL_HEAD" = "$REMOTE_HEAD" ]; then
        echo ""
        echo "✅ 当前已是最新版本，无需更新！"
        exit 0
    fi

    # 有新版本，展示变更
    echo ""
    echo "🆕 发现新版本！变更内容如下："
    echo "─────────────────────────────"
    git log HEAD..origin/main --pretty=format:"• %s (%ad)" --date=short 2>/dev/null
    echo ""
    echo "─────────────────────────────"

    # 检查 CHANGELOG.md 是否有更新
    CHANGELOG_DIFF=$(git diff HEAD..origin/main -- CHANGELOG.md 2>/dev/null || true)
    if [ -n "$CHANGELOG_DIFF" ]; then
        echo ""
        echo "📋 CHANGELOG 更新内容："
        echo "─────────────────────────────"
        git show origin/main:CHANGELOG.md 2>/dev/null | head -30
        echo ""
        echo "─────────────────────────────"
    fi

    # 读取远程版本号
    REMOTE_VERSION=$(git show origin/main:SKILL.md 2>/dev/null | grep -A1 'version:' | head -1 | sed 's/.*version: *"\{0,1\}\([^"]*\)"\{0,1\}/\1/' | tr -d ' ')
    if [ -n "$REMOTE_VERSION" ]; then
        echo ""
        echo "📌 本地版本: v$LOCAL_VERSION → 最新版本: v$REMOTE_VERSION"
    fi

    echo ""
    echo "💡 执行以下命令更新："
    echo "   cd $SKILL_DIR && git pull origin main"
    echo ""

else
    # 非 git 仓库，通过 API 检查
    echo "🔍 正在通过 GitHub API 检查最新版本..."
    
    LATEST_INFO=$(curl -s "${REPO_API}/commits/main" 2>/dev/null || true)
    if [ -z "$LATEST_INFO" ]; then
        echo "⚠️  无法连接到 GitHub API，请检查网络。"
        exit 1
    fi

    LATEST_MSG=$(echo "$LATEST_INFO" | grep -o '"message":"[^"]*"' | head -1 | sed 's/"message":"//;s/"$//')
    LATEST_DATE=$(echo "$LATEST_INFO" | grep -o '"date":"[^"]*"' | head -1 | sed 's/"date":"//;s/"$//' | cut -c1-10)

    echo ""
    echo "🆕 GitHub 最新提交："
    echo "   $LATEST_MSG ($LATEST_DATE)"
    echo ""
    echo "💡 当前非 git 仓库安装方式，建议执行以下命令重新安装以获取最新版本："
    echo "   rm -rf $SKILL_DIR"
    echo "   git clone $REPO_URL $SKILL_DIR"
    echo ""
fi

echo "🎭 Vibe Talk — 让 AI 对话少些焦虑，多些快乐。"
