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

final class AppDelegate: NSObject, NSApplicationDelegate, WKNavigationDelegate {
    var window: NSWindow!
    var webView: WKWebView!
    var themeMenuItems: [MemosTheme: NSMenuItem] = [:]
    let homeURL = URL(string: "http://192.168.5.99:5230/")!
    let themeKey = "MemosAppTheme"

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

    func applicationDidFinishLaunching(_ notification: Notification) {
        let config = WKWebViewConfiguration()
        config.websiteDataStore = .default()
        config.userContentController.addUserScript(makeThemeUserScript(for: currentTheme))

        webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = self
        webView.allowsBackForwardNavigationGestures = true
        webView.setValue(false, forKey: "drawsBackground")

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

        webView.load(URLRequest(url: homeURL))
        buildMenu()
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

    func buildMenu() {
        let mainMenu = NSMenu()

        let appItem = NSMenuItem()
        mainMenu.addItem(appItem)
        let appMenu = NSMenu()
        appMenu.addItem(withTitle: "关于 Memos", action: #selector(NSApplication.orderFrontStandardAboutPanel(_:)), keyEquivalent: "")
        appMenu.addItem(.separator())
        appMenu.addItem(withTitle: "退出 Memos", action: #selector(NSApplication.terminate(_:)), keyEquivalent: "q")
        appItem.submenu = appMenu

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

        let viewItem = NSMenuItem()
        mainMenu.addItem(viewItem)
        let viewMenu = NSMenu(title: "显示")
        let reload = NSMenuItem(title: "重新加载", action: #selector(reloadPage), keyEquivalent: "r")
        reload.target = self
        viewMenu.addItem(reload)
        let home = NSMenuItem(title: "回到首页", action: #selector(goHome), keyEquivalent: "h")
        home.target = self
        viewMenu.addItem(home)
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

        NSApp.mainMenu = mainMenu
    }

    @objc func reloadPage() { webView.reload() }
    @objc func goHome() { webView.load(URLRequest(url: homeURL)) }

    func applicationShouldTerminateAfterLastWindowClosed(_ sender: NSApplication) -> Bool { true }

    func webView(_ webView: WKWebView, didFinish navigation: WKNavigation!) {
        webView.evaluateJavaScript(makeThemeJS(for: currentTheme), completionHandler: nil)
    }

    // 外部链接用默认浏览器打开
    func webView(_ webView: WKWebView, decidePolicyFor navigationAction: WKNavigationAction,
                 decisionHandler: @escaping (WKNavigationActionPolicy) -> Void) {
        if navigationAction.navigationType == .linkActivated,
           let url = navigationAction.request.url,
           let host = url.host, host != "192.168.5.99" {
            NSWorkspace.shared.open(url)
            decisionHandler(.cancel)
            return
        }
        decisionHandler(.allow)
    }
}

let app = NSApplication.shared
let delegate = AppDelegate()
app.delegate = delegate
app.setActivationPolicy(.regular)
app.run()
