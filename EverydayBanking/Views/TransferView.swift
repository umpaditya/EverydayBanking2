import SwiftUI

struct TransferView: View {
    @EnvironmentObject var viewModel: BankingViewModel
    @Environment(\.dismiss) var dismiss

    @State private var recipient = ""
    @State private var amountText = ""
    @State private var showResult = false
    @State private var success = false

    var body: some View {
        NavigationView {
            VStack(spacing: 24) {

                // Balance display
                VStack(spacing: 4) {
                    Text("Available Balance")
                        .font(.subheadline)
                        .foregroundColor(.secondary)
                    Text("$\(viewModel.account.balance, specifier: "%.2f")")
                        .font(.largeTitle).bold()
                        .foregroundColor(.blue)
                }
                .padding(.top)

                // Form
                VStack(spacing: 16) {
                    VStack(alignment: .leading, spacing: 6) {
                        Text("Recipient").font(.caption).foregroundColor(.secondary)
                        TextField("Name or account number", text: $recipient)
                            .textFieldStyle(.roundedBorder)
                    }

                    VStack(alignment: .leading, spacing: 6) {
                        Text("Amount").font(.caption).foregroundColor(.secondary)
                        HStack {
                            Text("$").foregroundColor(.secondary)
                            TextField("0.00", text: $amountText)
                                .keyboardType(.decimalPad)
                                .textFieldStyle(.roundedBorder)
                        }
                    }
                }
                .padding(.horizontal)

                // Result message
                if showResult {
                    Text(viewModel.transferMessage)
                        .font(.subheadline)
                        .foregroundColor(success ? .green : .red)
                        .multilineTextAlignment(.center)
                        .padding(.horizontal)
                }

                // Transfer button
                Button(action: performTransfer) {
                    Text("Send Money")
                        .bold()
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(recipient.isEmpty || amountText.isEmpty ? Color.gray : Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                }
                .padding(.horizontal)
                .disabled(recipient.isEmpty || amountText.isEmpty)

                Spacer()
            }
            .navigationTitle("Transfer Money")
            .toolbar {
                ToolbarItem(placement: .navigationBarLeading) {
                    Button("Cancel") { dismiss() }
                }
            }
        }
    }

    private func performTransfer() {
        guard let amount = Double(amountText) else { return }
        success = viewModel.transfer(to: recipient, amount: amount)
        showResult = true
        if success {
            DispatchQueue.main.asyncAfter(deadline: .now() + 1.5) { dismiss() }
        }
    }
}
