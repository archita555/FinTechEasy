
import SwiftUI

struct HomeView: View {

    @ObservedObject var viewModel: HomeViewModel

    var body: some View {
        Group {
            if viewModel.isLoading && viewModel.customer == nil {
                loadingView
            } else if let error = viewModel.errorMessage,
                      viewModel.customer == nil {
                errorView(error)
            } else if let customer = viewModel.customer {
                dashboardView(customer)
            } else {
                loadingView
            }
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Loading View

    private var loadingView: some View {
        VStack(spacing: 15) {
            ProgressView()
                .scaleEffect(1.2)

            Text("Loading your account information...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .accessibilityElement(children: .combine)
    }

    // MARK: - Error View

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 18) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 45))
                .foregroundStyle(.orange)

            Text("Unable to Load Account")
                .font(.title2.bold())

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button {
                Task {
                    await viewModel.retry()
                }
            } label: {
                Label("Retry", systemImage: "arrow.clockwise")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 35)
                    .padding(.vertical, 12)
                    .background(primaryColor)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .accessibilityIdentifier("retryButton")
        }
        .padding(30)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Dashboard

    private func dashboardView(_ customer: Customer) -> some View {
        ScrollView {
            VStack(alignment: .leading, spacing: 22) {

                headerView

                customerView(customer)

                balanceView

                accountsView
            }
            .padding(.bottom, 25)
        }
        .refreshable {
            await viewModel.loadDashboard(forceRefresh: true)
        }
        .background(Color(.systemGroupedBackground))
    }

    // MARK: - Header

    private var headerView: some View {
        HStack {
            VStack(alignment: .leading, spacing: 5) {
                Text("FinTechEasy")
                    .font(.headline.bold())
                    .tracking(2)

                Text("Your money. Your future.")
                    .font(.caption)
                    .foregroundStyle(.white.opacity(0.75))
            }

            Spacer()

            Image(systemName: "building.columns.fill")
                .font(.system(size: 30))
                .accessibilityHidden(true)
        }
        .foregroundStyle(.white)
        .padding(.horizontal, 22)
        .padding(.top, 20)
        .padding(.bottom, 22)
        .background(primaryColor)
    }

    // MARK: - Customer Information

    private func customerView(_ customer: Customer) -> some View {
        VStack(alignment: .leading, spacing: 10) {

            Text("Welcome back,")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text(customer.name)
                .font(.title.bold())
                .foregroundStyle(primaryColor)

            Label(
                "@\(customer.username)",
                systemImage: "person"
            )
            .font(.subheadline)
            .foregroundStyle(.secondary)

            Label(
                customer.email,
                systemImage: "envelope"
            )
            .font(.subheadline)
            .foregroundStyle(.secondary)
            .textSelection(.enabled)
        }
        .padding(.horizontal, 20)
        .accessibilityElement(children: .combine)
    }

    // MARK: - Total Balance

    private var balanceView: some View {
        VStack(alignment: .leading, spacing: 12) {

            Text("TOTAL AVAILABLE BALANCE")
                .font(.caption.bold())
                .tracking(1)
                .foregroundStyle(.white.opacity(0.75))

            Text(
                viewModel.totalAvailableBalance,
                format: .currency(code: "GBP")
            )
            .font(.system(.largeTitle, design: .rounded, weight: .bold))
            .foregroundStyle(.white)
            .minimumScaleFactor(0.7)
            .lineLimit(1)
            .accessibilityLabel(
                "Total available balance \(viewModel.totalAvailableBalance.formatted(.currency(code: "GBP")))"
            )

            Text("Current + Savings Accounts")
                .font(.caption)
                .foregroundStyle(.white.opacity(0.75))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(22)
        .background(primaryColor)
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .padding(.horizontal, 20)
    }

    // MARK: - Accounts

    private var accountsView: some View {
        VStack(alignment: .leading, spacing: 15) {

            Text("My Accounts")
                .font(.title2.bold())
                .foregroundStyle(.primary)

            ForEach(viewModel.accounts) { account in
                NavigationLink {
                  //  AccountDetailView(account: account)
                } label: {
                    accountCard(account)
                }
                .buttonStyle(.plain)
                .accessibilityHint("Double tap to view account details")
            }
        }
        .padding(.horizontal, 20)
    }

    // MARK: - Account Card

    private func accountCard(_ account: BankAccount) -> some View {
        VStack(spacing: 14) {

            HStack(spacing: 12) {

                Image(systemName: icon(for: account))
                    .font(.system(size: 22))
                    .foregroundStyle(primaryColor)
                    .frame(width: 45, height: 45)
                    .background(primaryColor.opacity(0.08))
                    .clipShape(RoundedRectangle(cornerRadius: 12))
                    .accessibilityHidden(true)

                VStack(alignment: .leading, spacing: 5) {

                    Text(account.accountType)
                        .font(.headline)
                        .foregroundStyle(.primary)

                    Text(account.maskedNumber)
                        .font(.caption)
                        .foregroundStyle(.secondary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.caption.bold())
                    .foregroundStyle(.secondary)
                    .accessibilityHidden(true)
            }

            Divider()

            HStack {
                Text(
                    account.isCreditCard
                    ? "Outstanding Balance"
                    : "Available Balance"
                )
                .font(.caption)
                .foregroundStyle(.secondary)

                Spacer()

                Text(
                    account.balance,
                    format: .currency(code: "GBP")
                )
                .font(.headline.bold())
                .foregroundStyle(.primary)
            }
        }
        .padding(16)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 15))
        .shadow(color: .primary.opacity(0.04), radius: 5)
        .accessibilityElement(children: .combine)
        .accessibilityLabel(
            "\(account.accountType), \(account.maskedNumber), " +
            "\(account.isCreditCard ? "Outstanding balance" : "Available balance") " +
            account.balance.formatted(.currency(code: "GBP"))
        )
    }

    // MARK: - Helpers

    private var primaryColor: Color {
        Color(
            red: 0.035,
            green: 0.075,
            blue: 0.16
        )
    }

    private func icon(for account: BankAccount) -> String {
        switch account.accountType {
        case "Current Account":
            return "building.columns.fill"

        case "Savings Account":
            return "banknote.fill"

        case "Credit Card":
            return "creditcard.fill"

        default:
            return "wallet.pass.fill"
        }
    }
}

#Preview {
    NavigationStack {
        HomeView(
            viewModel: HomeViewModel(
                fetchCustomerUseCase: FetchCustomerUseCase(
                    repository: PreviewCustomerRepository()
                ),
                fetchAccountsUseCase: FetchAccountsUseCase(
                    repository: PreviewAccountRepository()
                )
            )
        )
    }
}

// MARK: - Preview Dependencies

private struct PreviewCustomerRepository: CustomerRepository {
    func fetchCustomer() async throws -> Customer {
        Customer(
            id: 1,
            name: "Leanne Graham",
            username: "Bret",
            email: "Sincere@april.biz",
            phone: "1-770-736-8031",
            website: "hildegard.org",
            address: "Kulas Light, Apt. 556, Gwenborough"
        )
    }
}

private struct PreviewAccountRepository: AccountRepository {
    func fetchCustomers() async throws -> [BankAccount] {
        return []
    }
    
    func fetchAccounts() async throws -> [BankAccount] {
        [
            BankAccount(
                accountType: "Current Account",
                maskedNumber: "**** 1234",
                balance: 5250,
                isCreditCard: false
            ),
            BankAccount(
                accountType: "Savings Account",
                maskedNumber: "**** 5678",
                balance: 12750,
                isCreditCard: false
            ),
            BankAccount(
                accountType: "Credit Card",
                maskedNumber: "**** 9012",
                balance: 1200,
                isCreditCard: true
            )
        ]
    }
}

