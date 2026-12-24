//
//  AccountRepository.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


protocol AccountRepository {
    func fetchAccounts() async throws -> [BankAccount]
}

