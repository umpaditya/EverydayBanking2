# EverydayBanking

A modern iOS banking application built with SwiftUI, providing essential banking features with an intuitive and user-friendly interface.

## Features

- **User Authentication**: Secure login system
- **Account Management**: View account details and balances
- **Transaction History**: Track all your transactions
- **Money Transfers**: Send money to other accounts
- **Dashboard**: Quick overview of your financial status

## Technology Stack

- **SwiftUI**: Modern declarative UI framework
- **iOS**: Native iOS application
- **MVVM Architecture**: Clean separation of concerns with Models, ViewModels, and Views
- **Xcode**: Development environment

## Project Structure

```
EverydayBanking/
├── App/
│   └── EverydayBankingApp.swift       # App entry point
├── Models/
│   ├── Account.swift                  # Account data model
│   └── Transaction.swift              # Transaction data model
├── ViewModels/
│   └── BankingViewModel.swift         # Shared view model
├── Views/
│   ├── LoginView.swift                # Login screen
│   ├── DashboardView.swift            # Main dashboard
│   ├── TransactionsView.swift         # Transaction history
│   └── TransferView.swift             # Money transfer screen
└── Info.plist                         # App configuration
```

## Getting Started

### Prerequisites

- Xcode 14.0 or later
- iOS 16.0 or later
- Swift 5.7 or later

### Installation

1. Clone the repository:
```bash
git clone https://github.com/YOUR_USERNAME/EverydayBanking.git
cd EverydayBanking
```

2. Open the project in Xcode:
```bash
open EverydayBanking.xcodeproj
```

3. Select your target device/simulator and press `Cmd + R` to build and run.

## Usage

1. Launch the app
2. Log in with your credentials
3. View your dash dashboard with account information
4. Check transaction history
5. Transfer money between accounts

## Development

### Building the Project

```bash
xcodebuild -scheme EverydayBanking -configuration Debug
```

### Project Generation

The project is generated using xcodegen from `project.yml`. To regenerate:

```bash
xcodegen generate
```

## Future Enhancements

- Biometric authentication (Face ID/Touch ID)
- Bill payments
- Mobile check deposit
- Transaction filtering and search
- Budget tracking
- Notifications for important events

## License

This project is licensed under the MIT License - see the LICENSE file for details.

## Author

Aaditya Patil

## Support

For issues and questions, please open an issue on the GitHub repository.
