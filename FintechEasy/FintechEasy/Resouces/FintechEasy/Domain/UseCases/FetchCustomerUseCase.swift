//
//  FetchCustomerUseCase.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//

struct FetchCustomerUseCase {
    private let repository: CustomerRepository

    init(repository: CustomerRepository) {
        self.repository = repository
    }

    func execute() async throws -> Customer {
        try await repository.fetchCustomer()
    }
}

