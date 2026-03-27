#!/bin/bash
# 知識庫 GitHub 同步腳本

set -e

# 配置
GITHUB_REPO="https://github.com/jojohub-stack/shrimp-agent-knowledge.git"
GITHUB_TOKEN="${GITHUB_TOKEN:-}"  # 從環境變數讀取
KNOWLEDGE_DIR="/root/.openclaw/workspace/shared-knowledge"
BRANCH="master"

echo "🦐 蝦蝦君知識庫 GitHub 同步"
echo "======================================"
echo ""

cd "$KNOWLEDGE_DIR"

# 顏色定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

# 1. 安全檢查
echo "🔒 第一步：安全檢查"
echo "--------------------------------------"

if bash scripts/validate-knowledge-security.sh; then
  echo -e "${GREEN}✅ 安全檢查通過${NC}"
else
  echo -e "${RED}❌ 安全檢查失敗，請修正後再同步${NC}"
  exit 1
fi

echo ""

# 2. Git 配置
echo "🔧 第二步：Git 配置"
echo "--------------------------------------"

if [ ! -d ".git" ]; then
  echo "📦 初始化 Git 倉庫..."
  git init
  git checkout -b "$BRANCH"
  git config user.email "phrene@github.com"
  git config user.name "Rene (phrene)"
fi

# 設置 remote
GIT_AUTH_REPO=$(echo "$GITHUB_REPO" | sed "s|https://|https://$GITHUB_TOKEN@|")

if git remote | grep -q origin; then
  git remote set-url origin "$GIT_AUTH_REPO"
else
  git remote add origin "$GIT_AUTH_REPO"
fi

echo -e "${GREEN}✅ Git 配置完成${NC}"

# 3. 拉取最新變更
echo ""
echo "📥 第三步：拉取 GitHub 變更"
echo "--------------------------------------"

git pull origin "$BRANCH" --rebase --strategy-option=theirs || echo "⏭️  首次同步"

# 4. 添加檔案
echo ""
echo "📦 第四步：準備同步檔案"
echo "--------------------------------------"

git add -A
echo "📊 檢測到變更："
git status --short

# 5. 提交
echo ""
echo "📝 第五步：提交變更"
echo "--------------------------------------"

if git diff --cached --quiet; then
  echo -e "${GREEN}✅ 沒有變更，無需提交${NC}"
else
  git commit -m "📊 同步知識庫 $(date +%Y-%m-%d)"
  echo -e "${GREEN}✅ 提交完成${NC}"
fi

# 6. 推送
echo ""
echo "🚀 第六步：推送到 GitHub"
echo "--------------------------------------"

git push -u origin "$BRANCH"
echo -e "${GREEN}✅ 推送成功！${NC}"

# 完成
echo ""
echo "======================================"
echo "🎉 同步完成！"
echo "======================================"
echo ""
echo "📊 倉庫網址：$GITHUB_REPO"
echo ""
echo "📈 統計："
echo "   - 知識卡片：$(find knowledge -name "*.md" | wc -l) 個"
echo ""
