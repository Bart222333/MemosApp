# MemosApp

Mac 原生小应用，WKWebView 打开自建 Memos（http://192.168.5.99:5230/），Ted 图标。
替代 Edge 浏览器安装的 PWA。

- 构建：`./build.sh`，产物 `build/Memos.app`
- 安装：复制到 `~/Applications/Memos.app`
- 特性：窗口大小记忆、Cmd+R 刷新、Cmd+H 回首页、外链默认浏览器打开、登录状态持久化（WKWebView default data store）
