import AppKit
import WebKit

enum MemosTheme: String, CaseIterable {
    case gruvbox = "gruvbox"
    case craft = "craft"
    case cream = "cream"
    case system = "default"

    var title: String {
        switch self {
        case .gruvbox: return "Gruvbox Material（反重力同款）"
        case .craft:   return "Apple Notes / Craft（浅灰纸感）"
        case .cream:   return "米黄护眼（羊皮纸感）"
        case .system:  return "默认官方样式"
        }
    }

    func windowBackground(isDark: Bool) -> NSColor {
        switch (self, isDark) {
        case (.gruvbox, false): return NSColor(srgbRed: 0.969, green: 0.961, blue: 0.851, alpha: 1.0) // #F7F5D9
        case (.gruvbox, true):  return NSColor(srgbRed: 0.157, green: 0.157, blue: 0.157, alpha: 1.0) // #282828
        case (.craft, false):   return NSColor(srgbRed: 0.965, green: 0.961, blue: 0.949, alpha: 1.0) // #F6F5F2
        case (.craft, true):    return NSColor(srgbRed: 0.102, green: 0.106, blue: 0.114, alpha: 1.0) // #1A1B1D
        case (.cream, false):   return NSColor(srgbRed: 0.980, green: 0.961, blue: 0.914, alpha: 1.0) // #FAF5E9
        case (.cream, true):    return NSColor(srgbRed: 0.110, green: 0.102, blue: 0.090, alpha: 1.0) // #1C1A17
        case (.system, _):      return .windowBackgroundColor
        }
    }

    var injectedCSS: String {
        switch self {
        case .system:
            return ""
        case .gruvbox:
            return """
            html, body {
              font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "PingFang SC", "Helvetica Neue", sans-serif !important;
              -webkit-font-smoothing: antialiased;
              text-rendering: optimizeLegibility;
            }
            :root, :host, .mu-root, [data-theme="light"], [data-theme="paper"] {
              --mu-canvas: #f7f5d9 !important;
              --mu-surface: #fbf9e4 !important;
              --mu-well: #eae8cd !important;
              --mu-hover: #eae8cd !important;
              --mu-selected: #dfdcbe !important;
              --mu-key: #fbf9e4 !important;
              --mu-key-hover: #eeecce !important;
              --mu-edge: #dcd9bc !important;
              --mu-line: #e4e1c7 !important;
              --mu-text: #534233 !important;
              --mu-text-secondary: #7c6a57 !important;
              --mu-text-disabled: #9b8c78 !important;
              --mu-primary: #6c782e !important;
              --mu-primary-hover: #5a6525 !important;
              --mu-on-primary: #fbf9e4 !important;
              --mu-accent: #6c782e !important;
              --mu-selection: rgba(108, 120, 46, 0.18) !important;
              --mu-focus: #6c782e !important;
              --mu-success: #6c782e !important;
              --mu-warning: #c35e0a !important;
              --mu-danger: #c14a4a !important;
            }
            @media (prefers-color-scheme: dark) {
              :root:not([data-theme="light"]):not([data-theme="paper"]),
              [data-theme="dark"] {
                --mu-canvas: #282828 !important;
                --mu-surface: #32302f !important;
                --mu-well: #3c3836 !important;
                --mu-hover: #3c3836 !important;
                --mu-selected: #45403d !important;
                --mu-key: #3c3836 !important;
                --mu-key-hover: #46413e !important;
                --mu-edge: #46413e !important;
                --mu-line: #3c3836 !important;
                --mu-text: #d4be98 !important;
                --mu-text-secondary: #a89984 !important;
                --mu-text-disabled: #7c6f64 !important;
                --mu-primary: #a9b665 !important;
                --mu-primary-hover: #bbc878 !important;
                --mu-on-primary: #282828 !important;
                --mu-accent: #a9b665 !important;
                --mu-selection: rgba(169, 182, 101, 0.22) !important;
                --mu-focus: #a9b665 !important;
              }
            }
            [data-theme="dark"] {
              --mu-canvas: #282828 !important;
              --mu-surface: #32302f !important;
              --mu-well: #3c3836 !important;
              --mu-hover: #3c3836 !important;
              --mu-selected: #45403d !important;
              --mu-key: #3c3836 !important;
              --mu-key-hover: #46413e !important;
              --mu-edge: #46413e !important;
              --mu-line: #3c3836 !important;
              --mu-text: #d4be98 !important;
              --mu-text-secondary: #a89984 !important;
              --mu-text-disabled: #7c6f64 !important;
              --mu-primary: #a9b665 !important;
              --mu-primary-hover: #bbc878 !important;
              --mu-on-primary: #282828 !important;
              --mu-accent: #a9b665 !important;
              --mu-selection: rgba(169, 182, 101, 0.22) !important;
              --mu-focus: #a9b665 !important;
            }
            """ + Self.sharedPolishCSS
        case .craft:
            return """
            html, body {
              font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "PingFang SC", "Helvetica Neue", sans-serif !important;
              -webkit-font-smoothing: antialiased;
              text-rendering: optimizeLegibility;
            }
            :root, :host, .mu-root, [data-theme="light"], [data-theme="paper"] {
              --mu-canvas: #f6f5f2 !important;
              --mu-surface: #ffffff !important;
              --mu-well: #ece9e2 !important;
              --mu-hover: #f0ede7 !important;
              --mu-selected: #e5e1d8 !important;
              --mu-key: #ffffff !important;
              --mu-key-hover: #f9f8f5 !important;
              --mu-edge: #e6e2da !important;
              --mu-line: #eae6df !important;
              --mu-text: #1f1f1d !important;
              --mu-text-secondary: #62605b !important;
              --mu-text-disabled: #8f8c85 !important;
              --mu-primary: #2e6f52 !important;
              --mu-primary-hover: #245a42 !important;
              --mu-on-primary: #ffffff !important;
              --mu-accent: #2e6f52 !important;
              --mu-selection: rgba(46, 111, 82, 0.16) !important;
              --mu-focus: #2e6f52 !important;
            }
            @media (prefers-color-scheme: dark) {
              :root:not([data-theme="light"]):not([data-theme="paper"]),
              [data-theme="dark"] {
                --mu-canvas: #1a1b1d !important;
                --mu-surface: #222428 !important;
                --mu-well: #2b2d32 !important;
                --mu-hover: #2a2c31 !important;
                --mu-selected: #32353b !important;
                --mu-key: #2c2f35 !important;
                --mu-key-hover: #353840 !important;
                --mu-edge: #31343a !important;
                --mu-line: #2b2e33 !important;
                --mu-text: #ececee !important;
                --mu-text-secondary: #a6a8ae !important;
                --mu-text-disabled: #7d8088 !important;
                --mu-primary: #6bb390 !important;
                --mu-primary-hover: #83c4a4 !important;
                --mu-on-primary: #101a15 !important;
                --mu-accent: #6bb390 !important;
                --mu-selection: rgba(107, 179, 144, 0.22) !important;
                --mu-focus: #6bb390 !important;
              }
            }
            [data-theme="dark"] {
              --mu-canvas: #1a1b1d !important;
              --mu-surface: #222428 !important;
              --mu-well: #2b2d32 !important;
              --mu-hover: #2a2c31 !important;
              --mu-selected: #32353b !important;
              --mu-key: #2c2f35 !important;
              --mu-key-hover: #353840 !important;
              --mu-edge: #31343a !important;
              --mu-line: #2b2e33 !important;
              --mu-text: #ececee !important;
              --mu-text-secondary: #a6a8ae !important;
              --mu-text-disabled: #7d8088 !important;
              --mu-primary: #6bb390 !important;
              --mu-primary-hover: #83c4a4 !important;
              --mu-on-primary: #101a15 !important;
              --mu-accent: #6bb390 !important;
              --mu-selection: rgba(107, 179, 144, 0.22) !important;
              --mu-focus: #6bb390 !important;
            }
            """ + Self.sharedPolishCSS
        case .cream:
            return """
            html, body {
              font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "PingFang SC", "Helvetica Neue", sans-serif !important;
              -webkit-font-smoothing: antialiased;
              text-rendering: optimizeLegibility;
            }
            :root, :host, .mu-root, [data-theme="light"], [data-theme="paper"] {
              --mu-canvas: #faf5e9 !important;
              --mu-surface: #fffdf8 !important;
              --mu-well: #efe7d6 !important;
              --mu-hover: #f3ecdc !important;
              --mu-selected: #e7dec9 !important;
              --mu-key: #fffdf8 !important;
              --mu-key-hover: #f6efe0 !important;
              --mu-edge: #e4d8c0 !important;
              --mu-line: #ebe2cf !important;
              --mu-text: #2b2620 !important;
              --mu-text-secondary: #6c6255 !important;
              --mu-text-disabled: #998e7e !important;
              --mu-primary: #2e6f52 !important;
              --mu-primary-hover: #245a42 !important;
              --mu-on-primary: #fffdf8 !important;
              --mu-accent: #2e6f52 !important;
              --mu-selection: rgba(46, 111, 82, 0.17) !important;
              --mu-focus: #2e6f52 !important;
            }
            @media (prefers-color-scheme: dark) {
              :root:not([data-theme="light"]):not([data-theme="paper"]),
              [data-theme="dark"] {
                --mu-canvas: #1c1a17 !important;
                --mu-surface: #24211d !important;
                --mu-well: #2f2b25 !important;
                --mu-hover: #2b2722 !important;
                --mu-selected: #36312a !important;
                --mu-key: #2e2a24 !important;
                --mu-key-hover: #38332c !important;
                --mu-edge: #36312a !important;
                --mu-line: #2e2a24 !important;
                --mu-text: #ede7dc !important;
                --mu-text-secondary: #aba193 !important;
                --mu-text-disabled: #807769 !important;
                --mu-primary: #74ba97 !important;
                --mu-primary-hover: #8ecaae !important;
                --mu-on-primary: #101a15 !important;
                --mu-accent: #74ba97 !important;
                --mu-selection: rgba(116, 186, 151, 0.22) !important;
                --mu-focus: #74ba97 !important;
              }
            }
            [data-theme="dark"] {
              --mu-canvas: #1c1a17 !important;
              --mu-surface: #24211d !important;
              --mu-well: #2f2b25 !important;
              --mu-hover: #2b2722 !important;
              --mu-selected: #36312a !important;
              --mu-key: #2e2a24 !important;
              --mu-key-hover: #38332c !important;
              --mu-edge: #36312a !important;
              --mu-line: #2e2a24 !important;
              --mu-text: #ede7dc !important;
              --mu-text-secondary: #aba193 !important;
              --mu-text-disabled: #807769 !important;
              --mu-primary: #74ba97 !important;
              --mu-primary-hover: #8ecaae !important;
              --mu-on-primary: #101a15 !important;
              --mu-accent: #74ba97 !important;
              --mu-selection: rgba(116, 186, 151, 0.22) !important;
              --mu-focus: #74ba97 !important;
            }
            """ + Self.sharedPolishCSS
        }
    }

    private static let sharedPolishCSS = """
    body {
      background-color: var(--mu-canvas) !important;
      color: var(--mu-text) !important;
      line-height: 1.65;
    }
    /* 极简柔和圆角与轻微纸感投影（适配 Memos 卡片） */
    main .rounded-lg, main .rounded-xl, main .rounded-2xl {
      border-radius: 14px !important;
    }
    [data-slot="card"], .memo-wrapper, main article, main section > div.border {
      border-radius: 14px !important;
      box-shadow: 0 2px 12px rgba(31, 31, 29, 0.04) !important;
      transition: box-shadow 0.2s ease, border-color 0.2s ease;
    }
    main pre, main code {
      font-family: "SF Mono", "JetBrains Mono", Menlo, monospace !important;
    }
    main pre {
      border-radius: 10px !important;
      padding: 12px 14px !important;
    }
    /* 细腻滚动条 */
    ::-webkit-scrollbar {
      width: 6px;
      height: 6px;
    }
    ::-webkit-scrollbar-track {
      background: transparent;
    }
    ::-webkit-scrollbar-thumb {
      background: rgba(120, 120, 115, 0.25);
      border-radius: 999px;
    }
    ::-webkit-scrollbar-thumb:hover {
      background: rgba(120, 120, 115, 0.42);
    }
    """
}

/// 轻量级更新检查器：读取公开 app-updates 清单（versions.json）
final class MemosUpdateChecker {
    static let shared = MemosUpdateChecker()

    private let appKey = "MemosApp"
    private let manifestURL = URL(string: "https://raw.githubusercontent.com/Bart222333/app-updates/main/versions.json")!
    private let lastCheckKey = "MemosApp.UpdateChecker.lastCheckTimestamp"
    private let autoCheckInterval: TimeInterval = 24 * 60 * 60
    private var isChecking = false

    private struct Manifest: Decodable {
        let apps: [String: AppRelease]
    }

    struct AppRelease: Decodable {
        let version: String
        let build: Int?
        let release_date: String?
        let notes: String?
        let download_url: String?
    }

    var currentVersion: String {
        Bundle.main.object(forInfoDictionaryKey: "CFBundleShortVersionString") as? String ?? "1.0.0"
    }

    var currentBuild: Int {
        let raw = Bundle.main.object(forInfoDictionaryKey: "CFBundleVersion") as? String ?? "1"
        return Int(raw) ?? 1
    }

    func checkInBackgroundIfNeeded() {
        let last = UserDefaults.standard.double(forKey: lastCheckKey)
        if last > 0, Date().timeIntervalSince1970 - last < autoCheckInterval { return }
        DispatchQueue.main.asyncAfter(deadline: .now() + 3.5) { [weak self] in
            self?.check(interactive: false)
        }
    }

    func check(interactive: Bool) {
        guard !isChecking else { return }
        isChecking = true

        var req = URLRequest(url: manifestURL, cachePolicy: .reloadIgnoringLocalCacheData, timeoutInterval: 10)
        req.setValue("MemosApp/\(currentVersion)", forHTTPHeaderField: "User-Agent")

        URLSession.shared.dataTask(with: req) { [weak self] data, response, error in
            DispatchQueue.main.async {
                guard let self else { return }
                self.isChecking = false

                if let error {
                    if interactive {
                        self.showAlert(title: "检查更新失败", message: "无法连接更新服务器：\(error.localizedDescription)")
                    }
                    return
                }
                guard let http = response as? HTTPURLResponse,
                      (200...299).contains(http.statusCode),
                      let data,
                      let manifest = try? JSONDecoder().decode(Manifest.self, from: data),
                      let latest = manifest.apps[self.appKey] else {
                    if interactive {
                        self.showAlert(title: "检查更新失败", message: "更新清单格式异常或暂不可用，请稍后重试。")
                    }
                    return
                }

                UserDefaults.standard.set(Date().timeIntervalSince1970, forKey: self.lastCheckKey)

                if Self.isNewer(remoteVersion: latest.version, remoteBuild: latest.build ?? 0,
                                localVersion: self.currentVersion, localBuild: self.currentBuild) {
                    self.showUpdateAlert(latest)
                } else if interactive {
                    self.showAlert(title: "已是最新版本", message: "当前 Memos v\(self.currentVersion) 已是最新版本。")
                }
            }
        }.resume()
    }

    private static func isNewer(remoteVersion: String, remoteBuild: Int, localVersion: String, localBuild: Int) -> Bool {
        func normalize(_ raw: String) -> [Int] {
            var s = raw.trimmingCharacters(in: .whitespacesAndNewlines)
            if s.hasPrefix("v") || s.hasPrefix("V") { s.removeFirst() }
            let core = s.split(separator: "-", maxSplits: 1).first.map(String.init) ?? s
            var parts = core.split(separator: ".").map { Int($0) ?? 0 }
            while parts.count > 1 && parts.last == 0 { parts.removeLast() }
            return parts.isEmpty ? [0] : parts
        }
        let r = normalize(remoteVersion)
        let l = normalize(localVersion)
        for i in 0..<max(r.count, l.count) {
            let rv = i < r.count ? r[i] : 0
            let lv = i < l.count ? l[i] : 0
            if rv != lv { return rv > lv }
        }
        return remoteBuild > localBuild
    }

    private func showUpdateAlert(_ release: AppRelease) {
        NSApp.activate(ignoringOtherApps: true)
        let alert = NSAlert()
        alert.alertStyle = .informational
        alert.messageText = "发现 Memos 新版本 v\(release.version)"
        var details = "当前版本：v\(currentVersion)\n最新版本：v\(release.version)"
        if let date = release.release_date, !date.isEmpty { details += "（\(date)）" }
        if let notes = release.notes, !notes.isEmpty { details += "\n\n更新内容：\n\(notes)" }
        alert.informativeText = details
        alert.addButton(withTitle: "前往下载")
        alert.addButton(withTitle: "稍后再说")
        if alert.runModal() == .alertFirstButtonReturn,
           let urlStr = release.download_url, let url = URL(string: urlStr) {
            NSWorkspace.shared.open(url)
        }
    }

    private func showAlert(title: String, message: String) {
        NSApp.activate(ignoringOtherApps: true)
        let alert = NSAlert()
        alert.alertStyle = .informational
        alert.messageText = title
        alert.informativeText = message
        alert.addButton(withTitle: "好")
        alert.runModal()
    }
}

final class AppDelegate: NSObject, NSApplicationDelegate, WKNavigationDelegate, WKUIDelegate, NSMenuItemValidation {
    var window: NSWindow!
    var webView: WKWebView!
    var themeMenuItems: [MemosTheme: NSMenuItem] = [:]

    /// 跟踪主 Frame 发起的 WKNavigation，过滤子 Frame（如笔记内失效 iframe）的加载报错
    private var activeMainFrameNavigations: Set<ObjectIdentifier> = []
    private var expectingMainFrameProvisionalNavigation = false

    private let defaultServerURLString = "http://192.168.5.99:5230/"
    private let serverURLKey = "MemosAppServerURL"
    private let themeKey = "MemosAppTheme"
    private let pageZoomKey = "MemosAppPageZoom"

    var homeURL: URL {
        get {
            if let raw = UserDefaults.standard.string(forKey: serverURLKey),
               let url = Self.validatedServerURL(from: raw) {
                return url
            }
            return URL(string: defaultServerURLString)!
        }
        set {
            UserDefaults.standard.set(newValue.absoluteString, forKey: serverURLKey)
        }
    }

    var currentTheme: MemosTheme {
        get {
            guard let raw = UserDefaults.standard.string(forKey: themeKey),
                  let t = MemosTheme(rawValue: raw) else { return .gruvbox }
            return t
        }
        set {
            UserDefaults.standard.set(newValue.rawValue, forKey: themeKey)
        }
    }

    var isSystemDark: Bool {
        NSApp.effectiveAppearance.bestMatch(from: [.darkAqua, .aqua]) == .darkAqua
    }

    private static func validatedServerURL(from raw: String) -> URL? {
        var trimmed = raw.trimmingCharacters(in: .whitespacesAndNewlines)
        guard !trimmed.isEmpty else { return nil }
        if !trimmed.contains("://") {
            trimmed = "http://" + trimmed
        }
        guard let url = URL(string: trimmed),
              let scheme = url.scheme?.lowercased(),
              (scheme == "http" || scheme == "https"),
              let host = url.host, !host.isEmpty else {
            return nil
        }
        return url
    }

    private static func effectivePort(for url: URL) -> Int? {
        if let port = url.port { return port }
        switch url.scheme?.lowercased() {
        case "http": return 80
        case "https": return 443
        default: return nil
        }
    }

    private func isSameOriginAsHome(_ url: URL) -> Bool {
        let home = homeURL
        return url.scheme?.lowercased() == home.scheme?.lowercased()
            && url.host?.lowercased() == home.host?.lowercased()
            && Self.effectivePort(for: url) == Self.effectivePort(for: home)
    }

    private func loadMainFrame(_ request: URLRequest) {
        if let nav = webView.load(request) {
            activeMainFrameNavigations.insert(ObjectIdentifier(nav))
        }
    }

    func applicationDidFinishLaunching(_ notification: Notification) {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()
        config.userContentController.addUserScript(makeThemeUserScript(for: currentTheme))

        webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = self
        webView.uiDelegate = self
        webView.allowsBackForwardNavigationGestures = true
        webView.setValue(false, forKey: "drawsBackground")

        let savedZoom = UserDefaults.standard.double(forKey: pageZoomKey)
        if savedZoom >= 0.5 && savedZoom <= 2.5 {
            webView.pageZoom = savedZoom
        }

        window = NSWindow(
            contentRect: NSRect(x: 0, y: 0, width: 1120, height: 800),
            styleMask: [.titled, .closable, .miniaturizable, .resizable],
            backing: .buffered,
            defer: false
        )
        window.title = "Memos"
        window.titleVisibility = .hidden
        window.titlebarAppearsTransparent = true
        window.backgroundColor = currentTheme.windowBackground(isDark: isSystemDark)
        window.contentView = webView
        window.center()
        window.setFrameAutosaveName("MemosMainWindow")
        window.makeKeyAndOrderFront(nil)
        NSApp.activate(ignoringOtherApps: true)

        DistributedNotificationCenter.default().addObserver(
            self,
            selector: #selector(appearanceChanged),
            name: Notification.Name("AppleInterfaceThemeChangedNotification"),
            object: nil
        )

        loadMainFrame(URLRequest(url: homeURL))
        buildMenu()
        MemosUpdateChecker.shared.checkInBackgroundIfNeeded()
    }

    func applicationShouldHandleReopen(_ sender: NSApplication, hasVisibleWindows flag: Bool) -> Bool {
        if window.isMiniaturized {
            window.deminiaturize(nil)
        }
        window.makeKeyAndOrderFront(nil)
        return true
    }

    private func makeThemeJS(for theme: MemosTheme) -> String {
        let escaped = theme.injectedCSS
            .replacingOccurrences(of: "\\", with: "\\\\")
            .replacingOccurrences(of: "`", with: "\\`")
            .replacingOccurrences(of: "$", with: "\\$")
        return """
        (function() {
          const id = 'memos-app-custom-theme';
          let el = document.getElementById(id);
          const css = `\(escaped)`;
          if (!css.trim()) {
            if (el) el.remove();
            return;
          }
          if (!el) {
            el = document.createElement('style');
            el.id = id;
            (document.head || document.documentElement).appendChild(el);
          }
          el.textContent = css;
        })();
        """
    }

    private func makeThemeUserScript(for theme: MemosTheme) -> WKUserScript {
        WKUserScript(
            source: makeThemeJS(for: theme),
            injectionTime: .atDocumentEnd,
            forMainFrameOnly: true
        )
    }

    private func applyTheme(_ theme: MemosTheme) {
        currentTheme = theme
        window.backgroundColor = theme.windowBackground(isDark: isSystemDark)

        // 更新预注入脚本，确保刷新或切页后依旧生效
        let ucc = webView.configuration.userContentController
        ucc.removeAllUserScripts()
        ucc.addUserScript(makeThemeUserScript(for: theme))

        // 实时注入当前页面，无需重载
        webView.evaluateJavaScript(makeThemeJS(for: theme), completionHandler: nil)

        for (t, item) in themeMenuItems {
            item.state = (t == theme) ? .on : .off
        }
    }

    @objc func appearanceChanged() {
        DispatchQueue.main.async {
            self.window.backgroundColor = self.currentTheme.windowBackground(isDark: self.isSystemDark)
        }
    }

    @objc func selectTheme(_ sender: NSMenuItem) {
        guard let raw = sender.representedObject as? String,
              let theme = MemosTheme(rawValue: raw) else { return }
        applyTheme(theme)
    }

    @objc func configureServerURL() {
        let alert = NSAlert()
        alert.alertStyle = .informational
        alert.messageText = "设置 Memos 服务器地址"
        alert.informativeText = "请输入完整的 http:// 或 https:// 地址（修改后立即生效）："
        let field = NSTextField(frame: NSRect(x: 0, y: 0, width: 340, height: 24))
        field.stringValue = homeURL.absoluteString
        field.placeholderString = defaultServerURLString
        alert.accessoryView = field
        alert.addButton(withTitle: "保存并连接")
        alert.addButton(withTitle: "恢复默认")
        alert.addButton(withTitle: "取消")
        alert.window.initialFirstResponder = field

        let resp = alert.runModal()
        if resp == .alertFirstButtonReturn {
            guard let url = Self.validatedServerURL(from: field.stringValue) else {
                let err = NSAlert()
                err.alertStyle = .warning
                err.messageText = "地址格式无效"
                err.informativeText = "请输入合法的 http:// 或 https:// 服务器地址。"
                err.addButton(withTitle: "好")
                err.runModal()
                return
            }
            homeURL = url
            loadMainFrame(URLRequest(url: url))
        } else if resp == .alertSecondButtonReturn {
            let defURL = URL(string: defaultServerURLString)!
            homeURL = defURL
            loadMainFrame(URLRequest(url: defURL))
        }
    }

    @objc func checkForUpdates() {
        MemosUpdateChecker.shared.check(interactive: true)
    }

    @objc func zoomIn() {
        webView.pageZoom = min(2.5, (webView.pageZoom + 0.1).roundedToTenth)
        UserDefaults.standard.set(webView.pageZoom, forKey: pageZoomKey)
    }

    @objc func zoomOut() {
        webView.pageZoom = max(0.5, (webView.pageZoom - 0.1).roundedToTenth)
        UserDefaults.standard.set(webView.pageZoom, forKey: pageZoomKey)
    }

    @objc func resetZoom() {
        webView.pageZoom = 1.0
        UserDefaults.standard.set(1.0, forKey: pageZoomKey)
    }

    func buildMenu() {
        let mainMenu = NSMenu()

        // 应用菜单
        let appItem = NSMenuItem()
        mainMenu.addItem(appItem)
        let appMenu = NSMenu()
        appMenu.addItem(withTitle: "关于 Memos", action: #selector(NSApplication.orderFrontStandardAboutPanel(_:)), keyEquivalent: "")
        let updItem = NSMenuItem(title: "检查更新…", action: #selector(checkForUpdates), keyEquivalent: "")
        updItem.target = self
        appMenu.addItem(updItem)
        appMenu.addItem(.separator())
        let srvItem = NSMenuItem(title: "设置服务器地址…", action: #selector(configureServerURL), keyEquivalent: ",")
        srvItem.target = self
        appMenu.addItem(srvItem)
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: "隐藏 Memos", action: #selector(NSApplication.hide(_:)), keyEquivalent: "h")
        let hideOthers = NSMenuItem(title: "隐藏其他", action: #selector(NSApplication.hideOtherApplications(_:)), keyEquivalent: "h")
        hideOthers.keyEquivalentModifierMask = [.command, .option]
        appMenu.addItem(hideOthers)
        appMenu.addItem(withTitle: "全部显示", action: #selector(NSApplication.unhideAllApplications(_:)), keyEquivalent: "")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: "退出 Memos", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        appItem.submenu = appMenu

        // 编辑菜单
        let editItem = NSMenuItem()
        mainMenu.addItem(editItem)
        let editMenu = NSMenu(title: "编辑")
        editMenu.addItem(withTitle: "撤销", action: Selector(("undo:")), keyEquivalent: "z")
        editMenu.addItem(withTitle: "重做", action: Selector(("redo:")), keyEquivalent: "Z")
        editMenu.addItem(.separator())
        editMenu.addItem(withTitle: "剪切", action: #selector(NSText.cut(_:)), keyEquivalent: "x")
        editMenu.addItem(withTitle: "复制", action: #selector(NSText.copy(_:)), keyEquivalent: "c")
        editMenu.addItem(withTitle: "粘贴", action: #selector(NSText.paste(_:)), keyEquivalent: "v")
        editMenu.addItem(withTitle: "全选", action: #selector(NSText.selectAll(_:)), keyEquivalent: "a")
        editItem.submenu = editMenu

        // 显示菜单
        let viewItem = NSMenuItem()
        mainMenu.addItem(viewItem)
        let viewMenu = NSMenu(title: "显示")
        let back = NSMenuItem(title: "后退", action: #selector(goBack), keyEquivalent: "[")
        back.target = self
        viewMenu.addItem(back)
        let forward = NSMenuItem(title: "前进", action: #selector(goForward), keyEquivalent: "]")
        forward.target = self
        viewMenu.addItem(forward)
        viewMenu.addItem(.separator())
        let reload = NSMenuItem(title: "重新加载", action: #selector(reloadPage), keyEquivalent: "r")
        reload.target = self
        viewMenu.addItem(reload)
        let home = NSMenuItem(title: "回到首页", action: #selector(goHome), keyEquivalent: "H")
        home.keyEquivalentModifierMask = [.command, .shift]
        home.target = self
        viewMenu.addItem(home)
        viewMenu.addItem(.separator())
        let zin = NSMenuItem(title: "放大", action: #selector(zoomIn), keyEquivalent: "=")
        zin.target = self
        viewMenu.addItem(zin)
        let zout = NSMenuItem(title: "缩小", action: #selector(zoomOut), keyEquivalent: "-")
        zout.target = self
        viewMenu.addItem(zout)
        let zreset = NSMenuItem(title: "实际大小", action: #selector(resetZoom), keyEquivalent: "0")
        zreset.target = self
        viewMenu.addItem(zreset)
        viewMenu.addItem(.separator())

        let themeRoot = NSMenuItem(title: "界面风格", action: nil, keyEquivalent: "")
        let themeSub = NSMenu(title: "界面风格")
        for theme in MemosTheme.allCases {
            let item = NSMenuItem(title: theme.title, action: #selector(selectTheme(_:)), keyEquivalent: "")
            item.target = self
            item.representedObject = theme.rawValue
            item.state = (theme == currentTheme) ? .on : .off
            themeSub.addItem(item)
            themeMenuItems[theme] = item
        }
        themeRoot.submenu = themeSub
        viewMenu.addItem(themeRoot)
        viewItem.submenu = viewMenu

        // 窗口菜单
        let windowItem = NSMenuItem()
        mainMenu.addItem(windowItem)
        let windowMenu = NSMenu(title: "窗口")
        windowMenu.addItem(withTitle: "关闭窗口", action: #selector(NSWindow.performClose(_:)), keyEquivalent: "w")
        windowMenu.addItem(withTitle: "最小化", action: #selector(NSWindow.performMiniaturize(_:)), keyEquivalent: "m")
        windowMenu.addItem(withTitle: "缩放", action: #selector(NSWindow.performZoom(_:)), keyEquivalent: "")
        windowItem.submenu = windowMenu
        NSApp.windowsMenu = windowMenu

        NSApp.mainMenu = mainMenu
    }

    @objc func goBack() {
        if webView.canGoBack, let nav = webView.goBack() {
            activeMainFrameNavigations.insert(ObjectIdentifier(nav))
        }
    }

    @objc func goForward() {
        if webView.canGoForward, let nav = webView.goForward() {
            activeMainFrameNavigations.insert(ObjectIdentifier(nav))
        }
    }

    func validateMenuItem(_ menuItem: NSMenuItem) -> Bool {
        switch menuItem.action {
        case #selector(goBack):
            return webView?.canGoBack ?? false
        case #selector(goForward):
            return webView?.canGoForward ?? false
        default:
            return true
        }
    }

    @objc func reloadPage() {
        if webView.url == nil || webView.url?.scheme == "about" {
            loadMainFrame(URLRequest(url: homeURL))
        } else if let nav = webView.reload() {
            activeMainFrameNavigations.insert(ObjectIdentifier(nav))
        }
    }

    @objc func goHome() {
        loadMainFrame(URLRequest(url: homeURL))
    }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }

    // MARK: - WKNavigationDelegate

    func webView(_ webView: WKWebView, didStartProvisionalNavigation navigation: WKNavigation!) {
        if expectingMainFrameProvisionalNavigation {
            expectingMainFrameProvisionalNavigation = false
            if let nav = navigation {
                activeMainFrameNavigations.insert(ObjectIdentifier(nav))
            }
        }
    }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        if let nav = navigation {
            activeMainFrameNavigations.remove(ObjectIdentifier(nav))
            webView.evaluateJavaScript(makeThemeJS(for: currentTheme), completionHandler: nil)
        }
    }

    func webView(_ webView: WKWebView, didFailProvisionalNavigation navigation: WKNavigation!, withError error: Error) {
        guard let nav = navigation,
              activeMainFrameNavigations.remove(ObjectIdentifier(nav)) != nil else { return }
        handleLoadError(error)
    }

    func webView(_ webView: WKWebView, didFail navigation: WKNavigation!, withError error: Error) {
        guard let nav = navigation,
              activeMainFrameNavigations.remove(ObjectIdentifier(nav)) != nil else { return }
        handleLoadError(error)
    }

    private func handleLoadError(_ error: Error) {
        let nsErr = error as NSError
        if nsErr.domain == NSURLErrorDomain && nsErr.code == NSURLErrorCancelled { return }
        if nsErr.domain == "WebKitErrorDomain" && nsErr.code == 102 { return } // Frame load interrupted (external link)

        let escapedURL = Self.escapeHTML(homeURL.absoluteString)
        let escapedMsg = Self.escapeHTML(error.localizedDescription)
        let html = """
        <!doctype html>
        <html lang="zh-CN">
        <head>
        <meta charset="utf-8">
        <style>
          :root { color-scheme: light dark; }
          body {
            margin: 0; height: 100vh; display: flex; align-items: center; justify-content: center;
            font-family: -apple-system, BlinkMacSystemFont, "SF Pro Text", "PingFang SC", sans-serif;
            background: transparent; color: #3a352f;
          }
          @media (prefers-color-scheme: dark) {
            body { color: #d8d4cc; }
            .card { background: rgba(255,255,255,0.06); border-color: rgba(255,255,255,0.12); }
            .hint { color: #9a958c; }
          }
          .card {
            max-width: 440px; padding: 28px 32px; border-radius: 16px;
            background: rgba(255,255,255,0.72); border: 1px solid rgba(0,0,0,0.08);
            box-shadow: 0 8px 28px rgba(0,0,0,0.06); text-align: center;
          }
          h2 { margin: 0 0 10px; font-size: 18px; font-weight: 600; }
          p { margin: 6px 0; font-size: 13px; line-height: 1.6; word-break: break-all; }
          .hint { color: #756e65; font-size: 12px; margin-top: 12px; }
          .btn {
            display: inline-block; margin-top: 18px; padding: 8px 20px; border-radius: 8px;
            background: #6c782e; color: #fff; text-decoration: none; font-size: 13px; font-weight: 500;
          }
          .btn:hover { opacity: 0.9; }
        </style>
        </head>
        <body>
          <div class="card">
            <h2>无法连接到 Memos 服务器</h2>
            <p>地址：\(escapedURL)</p>
            <p class="hint">\(escapedMsg)</p>
            <a class="btn" href="\(escapedURL)">重新连接</a>
            <p class="hint">按 ⌘R 重试，或按 ⌘, 修改服务器地址</p>
          </div>
        </body>
        </html>
        """
        webView.loadHTMLString(html, baseURL: nil)
    }

    private static func escapeHTML(_ text: String) -> String {
        text.replacingOccurrences(of: "&", with: "&amp;")
            .replacingOccurrences(of: "<", with: "&lt;")
            .replacingOccurrences(of: ">", with: "&gt;")
            .replacingOccurrences(of: "\"", with: "&quot;")
    }

    // 外部链接（非 http/https/about scheme 或不同 scheme/host/port）统一交由系统默认应用或浏览器打开
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        guard let url = navigationAction.request.url else {
            decisionHandler(.allow)
            return
        }

        if let scheme = url.scheme?.lowercased(),
           scheme != "http" && scheme != "https" && scheme != "about" {
            NSWorkspace.shared.open(url)
            decisionHandler(.cancel)
            return
        }

        if navigationAction.navigationType == .linkActivated,
           url.scheme?.lowercased() != "about",
           !isSameOriginAsHome(url) {
            NSWorkspace.shared.open(url)
            decisionHandler(.cancel)
            return
        }

        if navigationAction.targetFrame?.isMainFrame == true {
            expectingMainFrameProvisionalNavigation = true
        }
        decisionHandler(.allow)
    }

    // MARK: - WKUIDelegate（支持文件/图片上传、新标签外链与 JS 弹窗）

    func webView(_ webView: WKWebView,
                 runOpenPanelWith parameters: WKOpenPanelParameters,
                 initiatedByFrame frame: WKFrameInfo,
                 completionHandler: @escaping ([URL]?) -> Void) {
        let panel = NSOpenPanel()
        panel.canChooseFiles = true
        panel.canChooseDirectories = parameters.allowsDirectories
        panel.allowsMultipleSelection = parameters.allowsMultipleSelection
        panel.beginSheetModal(for: window) { response in
            completionHandler(response == .OK ? panel.urls : nil)
        }
    }

    func webView(_ webView: WKWebView,
                 createWebViewWith configuration: WKWebViewConfiguration,
                 for navigationAction: WKNavigationAction,
                 windowFeatures: WKWindowFeatures) -> WKWebView? {
        if let url = navigationAction.request.url {
            if isSameOriginAsHome(url) {
                loadMainFrame(URLRequest(url: url))
            } else {
                NSWorkspace.shared.open(url)
            }
        }
        return nil
    }

    func webView(_ webView: WKWebView,
                 runJavaScriptAlertPanelWithMessage message: String,
                 initiatedByFrame frame: WKFrameInfo,
                 completionHandler: @escaping () -> Void) {
        let alert = NSAlert()
        alert.alertStyle = .informational
        alert.messageText = "Memos"
        alert.informativeText = message
        alert.addButton(withTitle: "好")
        alert.beginSheetModal(for: window) { _ in completionHandler() }
    }

    func webView(_ webView: WKWebView,
                 runJavaScriptConfirmPanelWithMessage message: String,
                 initiatedByFrame frame: WKFrameInfo,
                 completionHandler: @escaping (Bool) -> Void) {
        let alert = NSAlert()
        alert.alertStyle = .informational
        alert.messageText = "确认操作"
        alert.informativeText = message
        alert.addButton(withTitle: "确定")
        alert.addButton(withTitle: "取消")
        alert.beginSheetModal(for: window) { resp in
            completionHandler(resp == .alertFirstButtonReturn)
        }
    }

    func webView(_ webView: WKWebView,
                 runJavaScriptTextInputPanelWithPrompt prompt: String,
                 defaultText: String?,
                 initiatedByFrame frame: WKFrameInfo,
                 completionHandler: @escaping (String?) -> Void) {
        let alert = NSAlert()
        alert.alertStyle = .informational
        alert.messageText = prompt
        let field = NSTextField(frame: NSRect(x: 0, y: 0, width: 280, height: 24))
        field.stringValue = defaultText ?? ""
        alert.accessoryView = field
        alert.addButton(withTitle: "确定")
        alert.addButton(withTitle: "取消")
        alert.window.initialFirstResponder = field
        alert.beginSheetModal(for: window) { resp in
            completionHandler(resp == .alertFirstButtonReturn ? field.stringValue : nil)
        }
    }
}

private extension Double {
    var roundedToTenth: Double {
        (self * 10.0).rounded() / 10.0
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.regular)
app.run()
