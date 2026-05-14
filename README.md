專案規格文件：Stock Price Checker

  1. 專案概述
  本專案是一個全棧應用程式，旨在提供即時（或模擬）的股票價格查詢服務。系統採用前後端分離架構，前端負責使用者互動與資料展
  示，後端提供 API 介面處理邏輯與資料。

  2. 技術棧
   - 前端 (Frontend): Vue 3, Vite, TypeScript
   - 後端 (Backend): Java 17, Spring Boot 3.x, Maven
   - 通訊: RESTful API (JSON)

  3. 目錄結構說明
  專案分為兩個主要模組：frontend 與 backend。

    1 stock-price/
    2 ├── backend/                # Spring Boot 後端專案
    3 │   ├── src/main/java/      # Java 原始碼 (Controller, Application)
    4 │   ├── src/main/resources/ # 設定檔 (application.properties)
    5 │   └── pom.xml             # Maven 依賴管理
    6 ├── frontend/               # Vue 3 前端專案
    7 │   ├── src/                # Vue 組件與 TypeScript 邏輯
    8 │   ├── index.html          # 入口 HTML
    9 │   ├── package.json        # Node.js 依賴管理
   10 │   └── vite.config.ts      # Vite 構建設定
   11 ├── README.md               # 專案說明文件
   12 └── run-test.ps1            # 本地環境自動化啟動腳本 (PowerShell)

  4. 模組規格

  4.1 後端 (Backend) - Spring Boot
   * 進入點: StockPriceApplication.java
   * 控制器: StockController.java
       * 負責接收前端請求並回傳股票資訊。
   * 設定: application.properties
       * 預設服務埠號：8080
   * 核心功能:
       * 提供 /api/stock/{symbol} 介面。
       * 目前實作邏輯：回傳隨機生成的模擬股價。

  4.2 前端 (Frontend) - Vue 3
   * 框架: Vue 3 (Composition API)
   * 開發工具: Vite (快速建置與熱更新)
   * 主要組件: App.vue
       * 包含搜尋框（輸入股票代號）。
       * 顯示股價卡片與查詢狀態。
   * 開發伺服器: 預設埠號 3000。

  5. 運行流程
   1. 使用者在前端介面輸入股票代號（如：AAPL）。
   2. 前端發送非同步請求 (Fetch/Axios) 至後端 http://localhost:8080/api/stock/AAPL。
   3. 後端處理請求並回傳 JSON 格式的股價資料。
   4. 前端接收資料後更新 UI 介面展示價格。