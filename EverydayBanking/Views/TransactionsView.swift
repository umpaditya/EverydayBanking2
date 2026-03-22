import SwiftUI

struct TransactionsView: View {
    @EnvironmentObject var viewModel: BankingViewModel
    @State private var selectedCategory: Transaction.Category? = nil

    var filtered: [Transaction] {
        guard let cat = selectedCategory else { return viewModel.transactions }
        return viewModel.transactions.filter { $0.category == cat }
    }

    var body: some View {
        VStack(spacing: 0) {
            // Category filter
            ScrollView(.horizontal, showsIndicators: false) {
                HStack(spacing: 10) {
                    FilterChip(label: "All", isSelected: selectedCategory == nil) {
                        selectedCategory = nil
                    }
                    ForEach(Transaction.Category.allCases, id: \.self) { cat in
                        FilterChip(label: cat.rawValue, isSelected: selectedCategory == cat) {
                            selectedCategory = cat
                        }
                    }
                }
                .padding()
            }

            // Transaction List
            List(filtered) { tx in
                TransactionRowView(transaction: tx)
                    .listRowInsets(EdgeInsets(top: 4, leading: 16, bottom: 4, trailing: 16))
            }
            .listStyle(.plain)
        }
        .navigationTitle("Transactions")
    }
}

struct FilterChip: View {
    var label: String
    var isSelected: Bool
    var action: () -> Void

    var body: some View {
        Button(action: action) {
            Text(label)
                .font(.caption)
                .padding(.horizontal, 14)
                .padding(.vertical, 7)
                .background(isSelected ? Color.blue : Color(.systemGray5))
                .foregroundColor(isSelected ? .white : .primary)
                .cornerRadius(20)
        }
    }
}

struct TransactionRowView: View {
    var transaction: Transaction

    var body: some View {
        HStack(spacing: 14) {
            Image(systemName: transaction.category.icon)
                .font(.title2)
                .frame(width: 44, height: 44)
                .background(Color(.systemGray6))
                .cornerRadius(12)
                .foregroundColor(.blue)

            VStack(alignment: .leading, spacing: 2) {
                Text(transaction.title).font(.subheadline).bold()
                Text(transaction.category.rawValue)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }

            Spacer()

            VStack(alignment: .trailing, spacing: 2) {
                Text("\(transaction.type == .credit ? "+" : "-")$\(transaction.amount, specifier: "%.2f")")
                    .bold()
                    .foregroundColor(transaction.type == .credit ? .green : .red)
                Text(transaction.date, style: .date)
                    .font(.caption)
                    .foregroundColor(.secondary)
            }
        }
        .padding(.vertical, 4)
    }
}
