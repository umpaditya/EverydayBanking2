import Foundation

struct Transaction: Identifiable {
    let id: UUID
    var title: String
    var amount: Double
    var date: Date
    var type: TransactionType
    var category: Category

    enum TransactionType {
        case credit
        case debit
    }

    enum Category: String, CaseIterable {
        case food       = "Food & Dining"
        case shopping   = "Shopping"
        case transport  = "Transport"
        case bills      = "Bills"
        case transfer   = "Transfer"
        case salary     = "Salary"
        case other      = "Other"

        var icon: String {
            switch self {
            case .food:      return "fork.knife"
            case .shopping:  return "bag.fill"
            case .transport: return "car.fill"
            case .bills:     return "doc.text.fill"
            case .transfer:  return "arrow.left.arrow.right"
            case .salary:    return "banknote.fill"
            case .other:     return "ellipsis.circle.fill"
            }
        }
    }

    static let samples: [Transaction] = [
        Transaction(id: UUID(), title: "Salary",         amount: 3500.00, date: Date().addingTimeInterval(-86400 * 1), type: .credit, category: .salary),
        Transaction(id: UUID(), title: "Grocery Store",  amount: 85.40,   date: Date().addingTimeInterval(-86400 * 2), type: .debit,  category: .food),
        Transaction(id: UUID(), title: "Netflix",        amount: 15.99,   date: Date().addingTimeInterval(-86400 * 3), type: .debit,  category: .bills),
        Transaction(id: UUID(), title: "Transfer to Mom",amount: 200.00,  date: Date().addingTimeInterval(-86400 * 4), type: .debit,  category: .transfer),
        Transaction(id: UUID(), title: "Uber",           amount: 12.50,   date: Date().addingTimeInterval(-86400 * 5), type: .debit,  category: .transport),
        Transaction(id: UUID(), title: "Amazon",         amount: 49.99,   date: Date().addingTimeInterval(-86400 * 6), type: .debit,  category: .shopping),
        Transaction(id: UUID(), title: "Freelance Pay",  amount: 800.00,  date: Date().addingTimeInterval(-86400 * 7), type: .credit, category: .other),
    ]
}
