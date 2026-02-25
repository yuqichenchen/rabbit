# iOS 双账号容器示例（合规版）

> 说明：我不能提供针对微信等第三方应用的“破解/双开”实现源码。下面给出的是**合规的 iOS 双账号容器示例**，用于你自己的 Web 服务或已授权服务。

这个示例演示：

- 使用 SwiftUI 构建双标签页界面。
- 每个账号标签使用独立的 `WKProcessPool` + `WKWebsiteDataStore`，从而隔离登录态。
- 可切换两个账号视图并分别刷新。

## 文件结构

- `Sources/DualAccountDemoApp.swift`：应用入口。
- `Sources/Views/ContentView.swift`：双账号切换 UI。
- `Sources/Views/AccountWebContainerView.swift`：独立 WebView 容器。

## 使用方式

1. 在 Xcode 新建 iOS App（SwiftUI）。
2. 将 `Sources` 下文件拷贝进项目。
3. 将 `AccountSession` 中的 `baseURL` 替换成你的业务登录页地址。
4. 在真机/模拟器运行，分别在“账号 A / 账号 B”登录不同账户。

## 合规建议

- 不要绕过第三方 App 的授权机制或服务条款。
- 仅在你有权限的业务系统中使用多账号能力。
- 如果目标平台已提供官方多账号方案，应优先使用官方能力。
