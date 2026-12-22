//
//  Tests.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//


import XCTest
@testable import FintechEasy

final class LoginValidatorTests: XCTestCase {

    private let validator = LoginValidator()

    func testValidCredentialsReturnSuccess() {
        let result = validator.validate(
            username: "testuser",
            password: "Password123"
        )

        switch result {
        case .success:
            XCTAssertTrue(true)
        case .failure(let error):
            XCTFail("Expected successful login, got \(error)")
        }
    }

    func testInvalidCredentialsReturnError() {
        let result = validator.validate(
            username: "wronguser",
            password: "wrongpassword"
        )

        XCTAssertEqual(
            result.failure,
            .invalidCredentials
        )
    }

    func testEmptyUsernameReturnsError() {
        let result = validator.validate(
            username: "",
            password: "Password123"
        )

        XCTAssertEqual(result.failure, .emptyUsername)
    }
}

// MARK: - Customer API Tests

final class HomeViewModelTests: XCTestCase {

    @MainActor
    func testCustomerFetchSucceeds() async {

        let mockService = MockCustomerService(
            result: .success([makeCustomer()])
        )

        let viewModel = HomeViewModel(apiService: mockService)

        await viewModel.fetchCustomer()

        XCTAssertEqual(viewModel.customer?.name, "Leanne Graham")
        XCTAssertNil(viewModel.errorMessage)
        XCTAssertFalse(viewModel.isLoading)
    }

    @MainActor
    func testCustomerFetchFailureShowsError() async {

        let mockService = MockCustomerService(
            result: .failure(MockError.networkFailure)
        )

        let viewModel = HomeViewModel(apiService: mockService)

        await viewModel.fetchCustomer()

        XCTAssertNil(viewModel.customer)
        XCTAssertEqual(
            viewModel.errorMessage,
            "Unable to load account information. Please try again."
        )
        XCTAssertFalse(viewModel.isLoading)
    }

    private func makeCustomer() -> AccountElement {
        AccountElement(
            id: 1,
            name: "Leanne Graham",
            username: "Bret",
            email: "Sincere@april.biz",
            address: Address(
                street: "Kulas Light",
                suite: "Apt. 556",
                city: "Gwenborough",
                zipcode: "92998-3874",
                geo: Geo(lat: "-37.3159", lng: "81.1496")
            ),
            phone: "1-770-736-8031",
            website: "hildegard.org",
            company: Company(
                name: "Romaguera-Crona",
                catchPhrase: "Multi-layered client-server neural-net",
                bs: "harness real-time e-markets"
            )
        )
    }
}

// MARK: - Mock Service

private struct MockCustomerService: AccountFetch {

    let result: Result<[AccountElement], Error>

    func fetchCustomers() async throws -> [AccountElement] {
        try result.get()
    }
}

private enum MockError: Error {
    case networkFailure
}

// MARK: - Result Helper

private extension Result where Failure == LoginError {

    var failure: LoginError? {
        guard case .failure(let error) = self else {
            return nil
        }
        return error
    }
}
