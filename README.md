# FinTechEasy – iOS Banking Application

## 1. Overview

FinTechEasy is a sample iOS banking application developed using Swift and SwiftUI.

The application demonstrates mock authentication, customer information retrieval, account summaries, bottom tab navigation, session management, account details, error handling and accessibility.

The project follows **Clean Architecture with MVVM** to separate presentation, business logic and data access.

## 2. Architecture

The application is divided into three main layers.

### Presentation Layer – MVVM

Responsible for UI rendering and presentation state.

- SwiftUI Views display application screens.
- ViewModels manage UI state and user interactions.
- ViewModels communicate with Domain through use cases.
- Screens include Login, Home, Payments, Cards, Profile and Account Details.

### Domain Layer

Contains the application's business rules and abstractions.

- Entities represent core business objects.
- Repository protocols define data access contracts.
- Use cases implement application operations such as Login, Logout, Fetch Customer and Fetch Accounts.
- This layer has no dependency on SwiftUI or networking frameworks.

### Data Layer

Responsible for retrieving and providing application data.

- Repository implementations satisfy Domain repository protocols.
- Remote data sources communicate with JSONPlaceholder using URLSession.
- DTOs represent API response structures and map them into Domain entities.
- Local mock data sources provide authentication and banking account information.

### Dependency Injection

`AppContainer` acts as the composition root.

It creates and injects data sources, repositories and use cases into ViewModels, avoiding direct dependency construction inside SwiftUI Views.

## 3. Project Structure

```text
FintechEasy/
├── App/
│   ├── FintechEasy.swift
│   ├── AppContainer.swift
│   └── AppRootView.swift
│
├── Domain/
│   ├── Entities/
│   ├── Repositories/
│   └── UseCases/
│
├── Data/
│   ├── DTOs/
│   ├── DataSources/
│   │   ├── Remote/
│   │   └── Local/
│   └── Repositories/
│
├── Presentation/
│   ├── Login/
│   ├── Home/
│   ├── Payments/
│   ├── Cards/
│   ├── Profile/
│   ├── AccountDetails/
│   ├── Navigation/
│   └── Common/
│
└── Tests/
    ├── DomainTests/
    ├── DataTests/
    └── UITests/
```

## 4. Technologies and Libraries

- Swift – Programming language.
- SwiftUI – Declarative UI framework.
- Foundation – Networking and data handling.
- URLSession – Asynchronous HTTP communication.
- Combine – Observable presentation state.
- XCTest – Unit and UI testing.

No third-party dependencies are required.

## 5. Key Implementation Decisions

### Authentication and Session Management

- Mock credentials are used for demonstration.
- Username: `testuser`
- Password: `Password123`
- Authentication logic is encapsulated in a Login use case.
- Session state is managed through the authentication repository.
- Logout clears the in-memory session and returns the application to Login.

### Customer Information

- Customer data is retrieved from `https://jsonplaceholder.typicode.com/users`.
- The first API response is treated as the mock signed-in customer.
- DTO-to-Domain mapping prevents API-specific models from leaking into the business layer.
- Async/await is used for network communication.

### Banking Accounts

- Account details and balances are provided by a local mock data source.
- Current Account and Savings Account contribute to total available balance.
- Credit Card balance is shown separately as an outstanding balance.
- Account details are displayed through a dedicated screen.

### Navigation

- Native SwiftUI `TabView` provides Home, Payments, Cards and Profile.
- Bottom tabs are displayed only after successful login.
- Navigation bars are hidden to maintain a minimal interface.

### Performance and State Management

- A shared Home ViewModel provides customer information to Home and Profile.
- Customer and account information are loaded concurrently.
- Existing dashboard data is reused when switching tabs.
- Pull-to-refresh forces a new customer request.
- Error states provide retry functionality.

### UI and Accessibility

- Supports system light and dark appearance.
- Uses semantic system colors and Dynamic Type-compatible text styles.
- Includes VoiceOver labels, hints and accessibility identifiers.

## 6. Build and Run Instructions

1. Open `FintechEasy.xcodeproj` in Xcode.
2. Select the FintechEasy application scheme.
3. Choose an iOS Simulator or supported physical device.
4. Build and run using `Cmd + R`.

Use the following mock credentials:

| Field | Value |
|---|---|
| Username | testuser |
| Password | Password123 |

An active internet connection is required to retrieve customer information.

## 7. Testing

The project uses XCTest.

**Unit testing scenarios:**
- Successful login with valid credentials.
- Invalid login credentials.
- Customer retrieval with a successful mocked response.
- Customer retrieval with a mocked API failure.
- ViewModel loading, error and success states.

**UI testing scenario:**
- Login with valid credentials.
- Verify Home screen visibility.
- Navigate between bottom tabs.
- Log out and verify return to Login.

Mock repositories are used to avoid live network dependencies in unit tests.

Run tests using `Cmd + U` in Xcode.

## 8. Limitations

- Authentication is mocked and is not suitable for production.
- Session state is stored in memory only.
- Account numbers and balances are sample data.
- JSONPlaceholder provides demonstration customer information, not real banking data.
- Payments and Cards are placeholder screens.
- No real transactions, card operations or banking backend integration are implemented.
- Account details do not include transaction history.

## 9. Future Enhancements

- Integrate secure backend authentication.
- Implement Keychain-based credential and session management.
- Add real banking APIs and transaction history.
- Implement payments and card management.
- Add biometric authentication.
- Introduce local persistence and offline support.
- Expand repository, use case and UI test coverage.

---

**Project:** FinTechEasy – Sample iOS Banking Application

**Architecture:** Clean Architecture + MVVM

**Technology:** Swift | SwiftUI | Async/Await | Combine | XCTest
