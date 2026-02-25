import SwiftUI
import WebKit

struct ContentView: View {
    @State private var selectedAccount: AccountType = .accountA

    private let accountA = AccountSession(
        title: "账号 A",
        baseURL: URL(string: "https://example.com/login")!,
        processPool: WKProcessPoolBox.make(),
        dataStore: .nonPersistent()
    )

    private let accountB = AccountSession(
        title: "账号 B",
        baseURL: URL(string: "https://example.com/login")!,
        processPool: WKProcessPoolBox.make(),
        dataStore: .nonPersistent()
    )

    var body: some View {
        VStack(spacing: 0) {
            Picker("账号", selection: $selectedAccount) {
                Text("账号 A").tag(AccountType.accountA)
                Text("账号 B").tag(AccountType.accountB)
            }
            .pickerStyle(.segmented)
            .padding()

            Group {
                switch selectedAccount {
                case .accountA:
                    AccountWebContainerView(session: accountA)
                case .accountB:
                    AccountWebContainerView(session: accountB)
                }
            }
        }
    }
}

private enum AccountType {
    case accountA
    case accountB
}

#Preview {
    ContentView()
}
