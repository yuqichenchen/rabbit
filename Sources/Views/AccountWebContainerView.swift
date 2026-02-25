import SwiftUI
import WebKit

struct AccountSession {
    let title: String
    let baseURL: URL
    let processPool: WKProcessPool
    let dataStore: WKWebsiteDataStore
}

enum WKProcessPoolBox {
    static func make() -> WKProcessPool {
        WKProcessPool()
    }
}

struct AccountWebContainerView: View {
    let session: AccountSession
    @State private var reloadToken = UUID()

    var body: some View {
        VStack(spacing: 0) {
            HStack {
                Text(session.title)
                    .font(.headline)
                Spacer()
                Button("刷新") {
                    reloadToken = UUID()
                }
            }
            .padding(.horizontal)
            .padding(.bottom, 8)

            IsolatedWebView(
                url: session.baseURL,
                processPool: session.processPool,
                dataStore: session.dataStore,
                reloadToken: reloadToken
            )
        }
    }
}

struct IsolatedWebView: UIViewRepresentable {
    let url: URL
    let processPool: WKProcessPool
    let dataStore: WKWebsiteDataStore
    let reloadToken: UUID

    func makeUIView(context: Context) -> WKWebView {
        let config = WKWebViewConfiguration()
        config.processPool = processPool
        config.websiteDataStore = dataStore

        let webView = WKWebView(frame: .zero, configuration: config)
        webView.navigationDelegate = context.coordinator
        webView.load(URLRequest(url: url))
        return webView
    }

    func updateUIView(_ webView: WKWebView, context: Context) {
        if context.coordinator.lastReloadToken != reloadToken {
            context.coordinator.lastReloadToken = reloadToken
            webView.reload()
        }
    }

    func makeCoordinator() -> Coordinator {
        Coordinator()
    }

    final class Coordinator: NSObject, WKNavigationDelegate {
        var lastReloadToken: UUID?
    }
}
