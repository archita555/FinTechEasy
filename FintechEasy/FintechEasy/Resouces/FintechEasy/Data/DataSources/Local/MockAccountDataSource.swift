//
//  MockAccountDataSource.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


struct MockAccountDataSource {

    func fetchAccounts() async -> [BankAccount] {
        [
            BankAccount(
                accountType: "Current Account",
                maskedNumber: "**** 1234",
                balance: 5250,
                isCreditCard: false
            ),
            BankAccount(
                accountType: "Savings Account",
                maskedNumber: "**** 5678",
                balance: 12750,
                isCreditCard: false
            ),
            BankAccount(
                accountType: "Credit Card",
                maskedNumber: "**** 9012",
                balance: 1200,
                isCreditCard: true
            )
        ]
    }
}
