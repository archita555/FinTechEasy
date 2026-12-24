//
//  Home.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//



import SwiftUI

struct Home: View {

   // @StateObject private var viewModel = HomeViewModel()
    @ObservedObject var viewModel: HomeViewModel
    
    private let primaryColor = Color(
        red: 0.035,
        green: 0.075,
        blue: 0.16
    )

    var body: some View {

        Group {

            if viewModel.isLoading {
                loadingView

            } else if let error = viewModel.errorMessage {
                errorView(error)

            } else if let customer = viewModel.customer {
                dashboardView(customer)

            } else {
                loadingView
            }
        }
        .background(Color(.systemGroupedBackground))
//        .task {
//            await viewModel.fetchCustomer()
//        }
    }

    // MARK: Loading State

    private var loadingView: some View {

        VStack(spacing: 15) {

            ProgressView()

            Text("Loading your account information...")
                .font(.subheadline)
                .foregroundColor(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: Error State

    private func errorView(_ message: String) -> some View {

        VStack(spacing: 18) {

            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 45))
                .foregroundColor(.orange)

            Text("Unable to Load Account")
                .font(.title2.bold())

            Text(message)
                .multilineTextAlignment(.center)
                .foregroundColor(.secondary)

            Button {
                Task {
                    await viewModel.fetchCustomer()
                }
            } label: {

                Text("Retry")
                    .font(.headline)
                    .foregroundColor(.white)
                    .padding(.horizontal, 40)
                    .padding(.vertical, 12)
                    .background(primaryColor)
                    .cornerRadius(10)
            }
        }
        .padding(30)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: Dashboard

    private func dashboardView(_ customer: AccountElement) -> some View {

        ScrollView {

            VStack(alignment: .leading, spacing: 22) {

                headerView

                customerView(customer)

                balanceView

                accountsView

                Spacer(minLength: 10)
            }
            .padding(.bottom, 20)
        }
        .ignoresSafeArea(edges: .top)
    }

    // MARK: Header

    private var headerView: some View {

        HStack {

            VStack(alignment: .leading, spacing: 5) {

                Text("FinTechEasy")
                    .font(.headline.bold())
                    .tracking(2)

                Text("Your money. Your future.")
                    .font(.caption)
                    .foregroundColor(.white.opacity(0.7))
            }

            Spacer()

            Image(systemName: "building.columns.fill")
                .font(.system(size: 30))
        }
        .foregroundColor(.white)
        .padding(.horizontal, 22)
        .padding(.top, 60)
        .padding(.bottom, 22)
        .background(primaryColor)
    }

    // MARK: Customer Information

    private func customerView(_ customer: AccountElement) -> some View {

        VStack(alignment: .leading, spacing: 10) {

            Text("Welcome back,")
                .font(.subheadline)
                .foregroundColor(.secondary)

            Text(customer.name)
                .font(.title.bold())
                .foregroundColor(primaryColor)

            Label(
                "@\(customer.username)",
                systemImage: "person"
            )
            .font(.subheadline)
            .foregroundColor(.secondary)

            Label(
                customer.email,
                systemImage: "envelope"
            )
            .font(.subheadline)
            .foregroundColor(.secondary)
        }
        .padding(.horizontal, 20)
    }

    // MARK: Total Balance

    private var balanceView: some View {

        VStack(alignment: .leading, spacing: 12) {

            Text("TOTAL AVAILABLE BALANCE")
                .font(.caption.bold())
                .tracking(1)
                .foregroundColor(.white.opacity(0.75))

            Text(
                viewModel.totalAvailableBalance,
                format: .currency(code: "GBP")
            )
            .font(.system(size: 32, weight: .bold))
            .foregroundColor(.white)

            Text("Current + Savings Accounts")
                .font(.caption)
                .foregroundColor(.white.opacity(0.75))
        }
        .frame(maxWidth: .infinity, alignment: .leading)
        .padding(22)
        .background(primaryColor)
        .cornerRadius(18)
        .padding(.horizontal, 20)
    }

    // MARK: Accounts

    private var accountsView: some View {

        VStack(alignment: .leading, spacing: 15) {

            Text("My Accounts")
                .font(.title2.bold())
                .foregroundColor(primaryColor)

            ForEach(viewModel.accounts) { account in

                accountCard(account)
            }
        }
        .padding(.horizontal, 20)
    }

    // MARK: Account Card

    private func accountCard(_ account: BankAccount) -> some View {

        VStack(spacing: 14) {

            HStack(spacing: 12) {

                Image(systemName: icon(for: account))
                    .font(.system(size: 22))
                    .foregroundColor(primaryColor)
                    .frame(width: 45, height: 45)
                    .background(Color.blue.opacity(0.08))
                    .cornerRadius(12)

                VStack(alignment: .leading, spacing: 5) {

                    Text(account.accountType)
                        .font(.headline)
                        .foregroundColor(primaryColor)

                    Text(account.maskedNumber)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }

                Spacer()

                Image(systemName: "chevron.right")
                    .font(.caption.bold())
                    .foregroundColor(.gray)
            }

            Divider()

            HStack {

                Text(
                    account.isCreditCard
                    ? "Outstanding Balance"
                    : "Available Balance"
                )
                .font(.caption)
                .foregroundColor(.secondary)

                Spacer()

                Text(
                    account.balance,
                    format: .currency(code: "GBP")
                )
                .font(.headline.bold())
                .foregroundColor(primaryColor)
            }
        }
        .padding(16)
        .background(Color.white)
        .cornerRadius(15)
        .shadow(color: .black.opacity(0.04), radius: 5)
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
//    NavigationStack {
//        Home(viewModel: <#HomeViewModel#>)
//    }
}
