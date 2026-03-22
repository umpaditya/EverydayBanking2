import SwiftUI

struct LoginView: View {
    @EnvironmentObject var viewModel: BankingViewModel
    @State private var username = ""
    @State private var password = ""
    @State private var showError = false

    var body: some View {
        VStack(spacing: 28) {
            Spacer()

            // Logo
            VStack(spacing: 8) {
                Image(systemName: "building.columns.fill")
                    .font(.system(size: 60))
                    .foregroundColor(.blue)
                Text("EverydayBank")
                    .font(.largeTitle).bold()
                Text("Your money, simplified.")
                    .font(.subheadline)
                    .foregroundColor(.secondary)
            }

            Spacer()

            // Fields
            VStack(spacing: 16) {
                TextField("Username", text: $username)
                    .textFieldStyle(.roundedBorder)
                    .autocapitalization(.none)

                SecureField("Password", text: $password)
                    .textFieldStyle(.roundedBorder)

                if showError {
                    Text("Invalid username or password.")
                        .foregroundColor(.red)
                        .font(.caption)
                }
            }
            .padding(.horizontal)

            Button(action: login) {
                Text("Login")
                    .bold()
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
            }
            .padding(.horizontal)

            Text("Demo: username **demo** / password **1234**")
                .font(.caption)
                .foregroundColor(.secondary)

            Spacer()
        }
        .padding()
    }

    private func login() {
        if !viewModel.login(username: username, password: password) {
            showError = true
        }
    }
}
