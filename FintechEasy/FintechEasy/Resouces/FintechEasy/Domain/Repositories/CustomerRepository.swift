//
//  CustomerRepository.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


protocol CustomerRepository {
    func fetchCustomer() async throws -> Customer
}
