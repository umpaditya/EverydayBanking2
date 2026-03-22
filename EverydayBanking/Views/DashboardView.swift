import SwiftUI

struct DashboardView: View {
    @EnvironmentObject var viewModel: BankingViewModel
    @State private var showTransfer = false

    var body: some View {
        NavigationView {
            ScrollView {
                VStack(spacing: 20) {

                    // Balance Card
                    BalanceCardView()

                    // Income / Expense Summary
                    HStack(spacing: 16) {
                        SummaryTileView(title: "Income", amount: viewModel.totalIncome, color: .green, icon: "arrow.down.circle.fill")
                        SummaryTileView(title: "Expenses", amount: viewModel.totalExpenses, color: .red, icon: "arrow.up.circle.fill")
                    }
                    .padding(.horizontal)

                    // Quick Actions
                    HStack(spacing: 16) {
                        QuickActionButton(icon: "arrow.left.arrow.right", label: "Transfer") {
                            showTransfer = true
                        }
                        NavigationLink(destination: TransactionsView()) {
                            QuickActionLabel(icon: "list.bullet.rectangle", label: "History")
                        }
                        QuickActionButton(icon: "qrcode.viewfinder", label: "Scan") {}
                        QuickActionButton(icon: "creditcard.fill", label: "Cards") {}
                    }
                    .padding(.horizontal)

                    // Recent Transactions
                    VStack(alignment: .leading, spacing: 12) {
                        HStack {
                            Text("Recent Transactions")
                                .font(.headline)
                            Spacer()
                            NavigationLink("See All", destination: TransactionsView())
                                .font(.subheadline)
                        }
                        .padding(.horizontal)

                        ForEach(viewModel.recentTransactions) { tx in
                            TransactionRowView(transaction: tx)
                        }
                    }
                }
                .padding(.vertical)
            }
            .navigationTitle("Dashboard")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button("Logout") { viewModel.logout() }
                        .foregroundColor(.red)
                }
            }
            .sheet(isPresented: $showTransfer) {
                TransferView()
                    .environmentObject(viewModel)
            }
        }
    }
}

// MARK: - Sub-components

struct BalanceCardView: View {
    @EnvironmentObject var viewModel: BankingViewModel

    var body: some View {
        VStack(spacing: 8) {
            Text("Total Balance")
                .font(.subheadline)
                .foregroundColor(.white.opacity(0.8))
            Text("$\(viewModel.account.balance, specifier: "%.2f")")
                .font(.system(size: 40, weight: .bold))
                .foregroundColor(.white)
            Text(viewModel.account.accountNumber)
                .font(.caption)
                .foregroundColor(.white.opacity(0.7))
        }
        .frame(maxWidth: .infinity)
        .padding(28)
        .background(LinearGradient(colors: [.blue, .purple], startPoint: .topLeading, endPoint: .bottomTrailing))
        .cornerRadius(20)
        .padding(.horizontal)
    }
}

struct SummaryTileView: View {
    var title: String
    var amount: Double
    var color: Color
    var icon: String

    var body: some View {
        HStack {
            Image(systemName: icon).foregroundColor(color)
            VStack(alignment: .leading) {
                Text(title).font(.caption).foregroundColor(.secondary)
                Text("$\(amount, specifier: "%.2f")").font(.headline)
            }
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}

struct QuickActionButton: View {
    var icon: String
    var label: String
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            QuickActionLabel(icon: icon, label: label)
        }
    }
}

struct QuickActionLabel: View {
    var icon: String
    var label: String

    var body: some View {
        VStack(spacing: 6) {
            Image(systemName: icon)
                .font(.title2)
                .foregroundColor(.blue)
            Text(label)
                .font(.caption)
                .foregroundColor(.primary)
        }
        .frame(maxWidth: .infinity)
        .padding()
        .background(Color(.systemGray6))
        .cornerRadius(12)
    }
}
