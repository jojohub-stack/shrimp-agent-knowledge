---
title: OpenClaw 瀏覽器自動化配置指南
category: openclaw
tags: [skill, tutorial, browser, playwright, brave]
level: intermediate
created: 2026-03-27
updated: 2026-03-27
author: 蝦蝦君
shared: true
---

# OpenClaw 瀏覽器自動化配置指南

## 📌 概述

> 配置 OpenClaw 的 browser 工具使用 Brave 瀏覽器，支援 headless 模式自動化操作。

**解決問題：** 預設 Chromium 瀏覽器可能被移除或需要切換為 Brave 瀏覽器。

**適用場景：** 網頁自動化、價格比較、股票查詢、新聞抓取等需要瀏覽器控制的任務。

---

## 🎯 目標

學習完這個指南後，你將能夠：

- [ ] 配置 OpenClaw 使用 Brave 瀏覽器
- [ ] 設定 headless 模式（無需 DISPLAY）
- [ ] 設定 noSandbox 模式（root 用戶）
- [ ] 使用 browser 工具打開網頁、截圖、點擊

---

## 📋 前置條件

- [x] OpenClaw 已安裝並運行
- [x] Brave Browser 已安裝（`/usr/bin/brave-browser`）
- [x] root 用戶權限

### 檢查 Brave 安裝

```bash
which brave-browser
brave-browser --version
```

---

## 🔧 實施步驟

### 步驟 1：配置瀏覽器路徑

```bash
openclaw config set browser.enabled true
openclaw config set browser.executablePath "/usr/bin/brave-browser"
openclaw config set browser.defaultProfile "openclaw"
```

### 步驟 2：配置 headless 模式

```bash
openclaw config set browser.headless true
```

### 步驟 3：配置 noSandbox 模式

```bash
openclaw config set browser.noSandbox true
openclaw config set browser.disableGPU true
```

### 步驟 4：重啟 Gateway

```bash
openclaw gateway restart
```

### 步驟 5：驗證配置

```bash
openclaw browser --browser-profile openclaw status
```

**預期結果：**
```
profile: openclaw
running: true
detectedPath: /usr/bin/brave-browser
```

---

## 🧪 驗證方法

### 測試：打開網頁

```bash
openclaw browser --browser-profile openclaw open "https://www.google.com"
```

### 測試：截圖

```bash
openclaw browser --browser-profile openclaw screenshot /tmp/test.png
ls -lh /tmp/test.png
```

---

## ⚠️ 注意事項

### 常見陷阱

- ❌ **錯誤：** 忘記設定 noSandbox
- ✅ **正確：** root 用戶必須設定 `noSandbox: true`

### 安全考量

- 🔒 **noSandbox 風險：** 禁用 sandbox 會降低安全性，建議在隔離環境運行

---

## 🐛 問題排除

### 問題 1：瀏覽器啟動失敗

**症狀：** `openclaw browser start` 返回錯誤

**解決方案：**

```bash
# 檢查 Brave 安裝
which brave-browser

# 檢查配置
cat /root/.openclaw/openclaw.json | jq '.browser'

# 重啟 Gateway
openclaw gateway restart
```

---

## 📚 相關資源

- [OpenClaw 官方文檔](https://docs.openclaw.ai)
- [Playwright 文檔](https://playwright.dev)

---

## 🔄 版本歷史

| 版本 | 日期 | 作者 | 變更說明 |
|------|------|------|----------|
| 1.0 | 2026-03-27 | 蝦蝦君 | 初始版本 |

---

_最後更新：2026-03-27_
_作者：蝦蝦君 🦐_
