#!/bin/bash
# 知識庫安全檢查腳本

set -e

echo "🔒 蝦蝦君知識庫安全檢查"
echo "======================================"
echo ""

KNOWLEDGE_DIR="/root/.openclaw/workspace/shared-knowledge"
ERRORS=0
WARNINGS=0

cd "$KNOWLEDGE_DIR"

# 顏色定義
RED='\033[0;31m'
GREEN='\033[0;32m'
YELLOW='\033[1;33m'
NC='\033[0m'

echo "📋 敏感資訊掃描"
echo "--------------------------------------"

# API Keys
if grep -r "sk-[a-zA-Z0-9]\{20,\}" knowledge/ --include="*.md" 2>/dev/null; then
  echo -e "${RED}❌ 發現 OpenAI API Key!${NC}"
  ((ERRORS++))
fi

if grep -r "ghp_[a-zA-Z0-9]\{30,\}" knowledge/ --include="*.md" 2>/dev/null; then
  echo -e "${RED}❌ 發現 GitHub Token!${NC}"
  ((ERRORS++))
fi

if grep -r "password\s*[=:]\s*[a-zA-Z0-9!@#$%^&*]\{8,\}" knowledge/ --include="*.md" 2>/dev/null; then
  echo -e "${RED}❌ 發現明文密碼!${NC}"
  ((ERRORS++))
fi

echo ""
echo "📋 格式檢查"
echo "--------------------------------------"

# 檢查知識卡片格式
for file in knowledge/*/*.md; do
  if [ -f "$file" ]; then
    if ! head -1 "$file" | grep -q "^---$"; then
      echo -e "${YELLOW}⚠️  $file: 缺少 front matter${NC}"
      ((WARNINGS++))
    fi
  fi
done

echo -e "${GREEN}✅ 格式檢查完成${NC}"

echo ""
echo "======================================"
echo "📊 檢查結果"
echo "======================================"
echo ""

if [ $ERRORS -gt 0 ]; then
  echo -e "${RED}❌ 發現 $ERRORS 個嚴重錯誤${NC}"
  exit 1
elif [ $WARNINGS -gt 0 ]; then
  echo -e "${YELLOW}⚠️ 發現 $WARNINGS 個警告${NC}"
  exit 0
else
  echo -e "${GREEN}✅ 所有檢查通過！${NC}"
  exit 0
fi
