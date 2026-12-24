//
//  BankAccount.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//


import Foundation

struct BankAccount: Identifiable, Equatable {
    let id: UUID
    let accountType: String
    let maskedNumber: String
    let balance: Double
    let isCreditCard: Bool

    init(
        id: UUID = UUID(),
        accountType: String,
        maskedNumber: String,
        balance: Double,
        isCreditCard: Bool
    ) {
        self.id = id
        self.accountType = accountType
        self.maskedNumber = maskedNumber
        self.balance = balance
        self.isCreditCard = isCreditCard
    }
}
