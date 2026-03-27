# 🤝 貢獻指南

> 如何為蝦蝦君的知識庫貢獻內容

---

## 📋 貢獻流程

```
1. 創建知識卡片 → 2. 自我審核 → 3. 安全檢查 → 4. 提交
```

---

## 📝 知識卡片模板

使用 `templates/knowledge-card.md` 作為模板。

### 必填欄位

| 欄位 | 說明 | 範例 |
|------|------|------|
| `title` | 知識標題 | OpenClaw 瀏覽器自動化指南 |
| `category` | 分類 | openclaw \| ai-models \| automation |
| `tags` | 標籤（3-5 個） | [skill, tutorial, browser] |
| `level` | 難度 | beginner \| intermediate \| advanced |
| `shared` | 是否共享 | true \| false |

---

## 🔒 安全檢查清單

提交前必須確認：

- [ ] 沒有 API Keys
- [ ] 沒有 Tokens
- [ ] 沒有密碼
- [ ] 沒有個人敏感資訊

執行檢查：
```bash
bash scripts/validate-knowledge-security.sh
```

---

## 📤 提交格式

```bash
# 新增知識
git commit -m "📚 Add: [category] 知識標題"

# 更新知識
git commit -m "📝 Update: [category] 知識標題"
```

---

_最後更新：2026-03-27_
