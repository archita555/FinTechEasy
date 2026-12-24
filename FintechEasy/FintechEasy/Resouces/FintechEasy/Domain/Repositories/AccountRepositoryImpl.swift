//
//  AccountRepositoryImpl.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


struct AccountRepositoryImpl: AccountRepository {
    func fetchCustomers() async throws -> [BankAccount] {
        return []
    }
    

    private let dataSource: MockAccountDataSource

    init(dataSource: MockAccountDataSource) {
        self.dataSource = dataSource
    }

    func fetchAccounts() async throws -> [BankAccount] {
        await dataSource.fetchAccounts()
    }
}
