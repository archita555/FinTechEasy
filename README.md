# FinTechEasy
# FinTechEasy – iOS Banking Application

## 1. Overview

FinTechEasy is a sample banking application developed using SwiftUI. It demonstrates login validation, customer information retrieval, account summaries, bottom tab navigation, session management and basic account details.

The application uses mock authentication and sample banking data. Customer profile information is retrieved from the JSONPlaceholder public API.

## 2. Architecture

The application follows a lightweight MVVM architecture with separation of concerns.

**Architecture components:**

- **Views:** SwiftUI screens responsible for displaying the user interface.
- **ViewModels:** Manage presentation state, business logic and API interactions.
- **Models:** Represent customer information and banking accounts.
- **Services:** Handle API communication and data retrieval.
- **SessionStore:** Maintains the mock authentication session.



## 3. Libraries and Technologies

The application uses native Apple frameworks:

- **Swift:** Primary programming language.
- **SwiftUI:** Declarative user interface development.
- **Foundation:** Networking, JSON decoding and data handling.
- **URLSession:** Asynchronous API requests.
- **Combine:** Observable state management.
- **XCTest:** Unit testing and UI testing.

No third-party dependencies are used.

## 4. Key Implementation Decisions

### Authentication
- Mock login credentials are used for demonstration.
- Username: `testuser`
- Password: `Password123`
- Login validation is separated into `LoginValidator`.
- Session state is maintained in memory using `SessionStore`.
- Logout clears the mock session and returns the user to Login.

### Customer Information
- Customer information is retrieved from:
  `https://jsonplaceholder.typicode.com/users`
- The first user in the API response is treated as the signed-in customer.
- Async/await is used for network communication.
- A shared `HomeViewModel` avoids unnecessary repeat API calls when switching tabs.

### Banking Accounts
- Account information and balances are locally mocked.
- Current Account and Savings Account contribute to the total available balance.
- Credit Card balance is displayed separately as an outstanding balance.
- Account details are accessible through navigation links.

### Navigation
- SwiftUI `TabView` provides four tabs: Home, Payments, Cards and Profile.
- Bottom navigation is displayed only after successful login.
- Navigation bars are hidden to maintain a simple interface.

### UI and Accessibility
- Supports system light and dark appearance.
- Uses semantic system colors and Dynamic Type-friendly text styles.
- Includes accessibility labels and identifiers for important controls.

### Error Handling
- Login validation errors are displayed to the user.
- API failures show an error state with a Retry option.
- Pull-to-refresh reloads customer information.

## 5. Build and Run Instructions

1. Clone or download the project.
2. Open `FinTechEasy.xcodeproj` in Xcode.
3. Select the FinTechEasy application scheme.
4. Choose an iOS Simulator or a supported physical device.
5. Build and run using `Cmd + R`.


An active internet connection is required to retrieve customer information from JSONPlaceholder.

## 6. Testing

The project includes XCTest-based unit tests and UI tests.

**Unit test coverage:**
- Successful login validation.
- Invalid login credentials.
- Empty username validation.
- Successful customer API response using a mock service.
- Failed customer API response using a mock service.

**UI test coverage:**
- Successful login.
- Home screen visibility.
- Bottom tab navigation.
- Logout and return to Login.

Run all tests using `Cmd + U` in Xcode.

## 7. Limitations

- Authentication is mocked and is not connected to a real banking authentication system.
- Banking account numbers and balances are sample data.
- Customer information is sourced from a demonstration API.
- Payments and Cards screens are placeholders.
- No real financial transactions are supported.
- Session information is stored only in memory and does not persist across app launches.
- Account details do not include real transaction history.
- No backend integration or secure credential storage is implemented.

## 8. Future Enhancements

- Integrate secure backend authentication.
- Add Keychain-based session management.
- Integrate real banking account and transaction APIs.
- Implement payment transfers and card management.
- Add biometric authentication.
- Introduce transaction history and search.
- Expand unit and UI test coverage.

---

**Technology:** Swift | SwiftUI | MVVM | Async/Await | XCTest

**Project:** FinTechEasy App – Sample iOS Banking Application
