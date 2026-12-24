//
//  CustomerRepositoryImpl.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


struct CustomerRepositoryImpl: CustomerRepository {

    private let remoteDataSource: CustomerRemoteDataSource

    init(remoteDataSource: CustomerRemoteDataSource) {
        self.remoteDataSource = remoteDataSource
    }

    func fetchCustomer() async throws -> Customer {
        let customers = try await remoteDataSource.fetchCustomers()

        guard let customer = customers.first else {
            throw APIError.emptyResponse
        }

        return customer.toDomain()
    }
}
