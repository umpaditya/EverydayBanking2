import Foundation
import Combine

class BankingViewModel: ObservableObject {
    @Published var account: Account = .sample
    @Published var transactions: [Transaction] = Transaction.samples
    @Published var isLoggedIn: Bool = false
    @Published var transferMessage: String = ""

    // MARK: - Auth
    func login(username: String, password: String) -> Bool {
        // Mock login — replace with real auth
        if username == "demo" && password == "1234" {
            isLoggedIn = true
            return true
        }
        return false
    }

    func logout() {
        isLoggedIn = false
    }

    // MARK: - Transactions
    var recentTransactions: [Transaction] {
        transactions.prefix(5).map { $0 }
    }

    var totalIncome: Double {
        transactions.filter { $0.type == .credit }.reduce(0) { $0 + $1.amount }
    }

    var totalExpenses: Double {
        transactions.filter { $0.type == .debit }.reduce(0) { $0 + $1.amount }
    }

    // MARK: - Transfer
    func transfer(to recipient: String, amount: Double) -> Bool {
        guard amount > 0, amount <= account.balance else {
            transferMessage = "Insufficient balance or invalid amount."
            return false
        }
        account.balance -= amount
        let tx = Transaction(
            id: UUID(),
            title: "Transfer to \(recipient)",
            amount: amount,
            date: Date(),
            type: .debit,
            category: .transfer
        )
        transactions.insert(tx, at: 0)
        transferMessage = "Successfully transferred $\(String(format: "%.2f", amount)) to \(recipient)."
        return true
    }
}
