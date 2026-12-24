//
//  HomeViewModelTests.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import XCTest
@testable import FinTechEasy

final class HomeViewModelTests: XCTestCase {

    @MainActor
    func testSuccessfulCustomerFetch() async {

        let repository = MockCustomerRepository(
            result: .success(makeCustomer())
        )

        let viewModel = HomeViewModel(
            fetchCustomerUseCase: FetchCustomerUseCase(
                repository: repository
            ),
            fetchAccountsUseCase: FetchAccountsUseCase(
                repository: MockAccountRepository()
            )
        )

        await viewModel.loadDashboard()

        XCTAssertEqual(viewModel.customer?.name, "Leanne Graham")
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    @MainActor
    func testFailedCustomerFetchShowsError() async {

        let repository = MockCustomerRepository(
            result: .failure(MockError.networkFailure)
        )

        let viewModel = HomeViewModel(
            fetchCustomerUseCase: FetchCustomerUseCase(
                repository: repository
            ),
            fetchAccountsUseCase: FetchAccountsUseCase(
                repository: MockAccountRepository()
            )
        )

        await viewModel.loadDashboard()

        XCTAssertNil(viewModel.customer)
        XCTAssertNotNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    private func makeCustomer() -> Customer {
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

private struct MockCustomerRepository: CustomerRepository {

    let result: Result<Customer, Error>

    func fetchCustomer() async throws -> Customer {
        try result.get()
    }
}

private struct MockAccountRepository: AccountRepository {

    func fetchAccounts() async throws -> [BankAccount] {
        []
    }
}

private enum MockError: Error {
    case networkFailure
}
