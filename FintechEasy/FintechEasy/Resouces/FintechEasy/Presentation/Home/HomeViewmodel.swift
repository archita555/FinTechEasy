//
//  HomeViewmodel.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//




import Foundation
import Combine

@MainActor
final class HomeViewModel: ObservableObject {

    @Published private(set) var customer: Customer?
    @Published private(set) var accounts: [BankAccount] = []
    @Published private(set) var isLoading = false
    @Published private(set) var errorMessage: String?

    private let fetchCustomerUseCase: FetchCustomerUseCase
    private let fetchAccountsUseCase: FetchAccountsUseCase

    init(
        fetchCustomerUseCase: FetchCustomerUseCase,
        fetchAccountsUseCase: FetchAccountsUseCase
    ) {
        self.fetchCustomerUseCase = fetchCustomerUseCase
        self.fetchAccountsUseCase = fetchAccountsUseCase
    }

    var totalAvailableBalance: Double {
        accounts
            .filter { !$0.isCreditCard }
            .reduce(0) { $0 + $1.balance }
    }

    func loadDashboard(forceRefresh: Bool = false) async {
        guard !isLoading else { return }

        if customer != nil && !forceRefresh {
            return
        }

        isLoading = true
        errorMessage = nil

        defer {
            isLoading = false
        }

        do {
            async let fetchedCustomer = fetchCustomerUseCase.execute()
            async let fetchedAccounts = fetchAccountsUseCase.execute()

            let (customer, accounts) = try await (
                fetchedCustomer,
                fetchedAccounts
            )

            self.customer = customer
            self.accounts = accounts

        } catch {
            errorMessage = "Unable to load account information. Please try again."
        }
    }

    func retry() async {
        await loadDashboard(forceRefresh: true)
    }
}

