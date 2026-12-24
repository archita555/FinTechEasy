//
//  FetchAccountsUseCase.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//




struct FetchAccountsUseCase {
    private let repository: AccountRepository

    init(repository: AccountRepository) {
        self.repository = repository
    }

    func execute() async throws -> [BankAccount] {
        try await repository.fetchAccounts()
    }
}

