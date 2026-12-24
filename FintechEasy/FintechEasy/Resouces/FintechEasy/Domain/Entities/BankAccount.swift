//
//  BankAccount.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//

import Foundation

struct BankAccount: Identifiable {

    let id = UUID()
    let accountType: String
    let maskedNumber: String
    let balance: Double
    let isCreditCard: Bool

    static let mockAccounts: [BankAccount] = [

        BankAccount(
            accountType: "Current Account",
            maskedNumber: "**** 1234",
            balance: 5250.00,
            isCreditCard: false
        ),

        BankAccount(
            accountType: "Savings Account",
            maskedNumber: "**** 5678",
            balance: 12750.00,
            isCreditCard: false
        ),

        BankAccount(
            accountType: "Credit Card",
            maskedNumber: "**** 9012",
            balance: 1200.00,
            isCreditCard: true
        )
    ]
}
