import SwiftUI

@main
struct EverydayBankingApp: App {
    @StateObject private var viewModel = BankingViewModel()

    var body: some Scene {
        WindowGroup {
            if viewModel.isLoggedIn {
                DashboardView()
                    .environmentObject(viewModel)
            } else {
                LoginView()
                    .environmentObject(viewModel)
            }
        }
    }
}
