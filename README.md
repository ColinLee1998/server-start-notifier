# Server Start Notifier

學習用 Minecraft Java Edition 26.1.2 Fabric 伺服器端 Mod。

目前會在伺服器與世界載入完成後輸出一行日誌，尚未實作 Discord 或 LINE 通知。

## 開發環境

- 已套用安全更新的 JDK 25。
- 使用專案內的 Gradle Wrapper，不必另外安裝 Gradle。

## 編譯

在專案目錄的 PowerShell 執行：

```powershell
.\build-local.ps1
```

腳本預設使用 `C:\Program Files\Zulu\zulu-25`，不修改系統 Java 設定。其他電腦可指定路徑：

```powershell
.\build-local.ps1 -JdkPath 'C:\你的路徑\jdk-25'
```

編譯完成的 Mod 位於 `build/libs/server-start-notifier-0.1.0.jar`；`-sources.jar` 是原始碼封裝。

## 伺服器驗證

建議先使用獨立的測試伺服器：Minecraft 26.1.2、Fabric Loader 0.20.1 或以上、對應 26.1.2 的 Fabric API，以及已修補的 Java 25。

將 Mod 與 Fabric API 放入測試伺服器的 `mods` 目錄並啟動，世界載入後應出現：

```text
[Server Start Notifier] 伺服器與世界已載入完成。
```

朋友的客戶端不需要安裝此 Mod。此專案未包含遊戲世界，也不會操作既有伺服器。

## Git

提交原始碼、建置設定與 Gradle Wrapper；建置產物、測試世界、本機工具與實際通知憑證不提交。後續只加入不含憑證的通知設定範例。
