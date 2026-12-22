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

        @Published var customer: AccountElement?
        @Published var isLoading = false
        @Published var errorMessage: String?

        private let apiService: AccountFetch

        let accounts = BankAccount.mockAccounts

        init(apiService: AccountFetch = APIResource()) {
            self.apiService = apiService
        }

        var totalAvailableBalance: Double {
            accounts
                .filter { !$0.isCreditCard }
                .reduce(0) { $0 + $1.balance }
        }

        func fetchCustomer() async {
            
            guard !isLoading, customer == nil else { return }

            isLoading = true
            errorMessage = nil
            defer { isLoading = false }

            do {
                let customers = try await apiService.fetchCustomers()
                customer = customers.first
            } catch {
                customer = nil
                errorMessage = "Unable to load account information. Please try again."
            }
        }
}
