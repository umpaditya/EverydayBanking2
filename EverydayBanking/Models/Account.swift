import Foundation

struct Account: Identifiable {
    let id: UUID
    var name: String
    var accountNumber: String
    var balance: Double
    var accountType: AccountType

    enum AccountType: String {
        case checking = "Checking"
        case savings  = "Savings"
        case credit   = "Credit"
    }

    static let sample = Account(
        id: UUID(),
        name: "John Doe",
        accountNumber: "**** **** **** 4321",
        balance: 5420.75,
        accountType: .checking
    )
}
