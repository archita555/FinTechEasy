//
//  SessionViewModel.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import Foundation
import Combine

@MainActor
final class SessionViewModel: ObservableObject {

    @Published private(set) var isLoggedIn = false

    private let logoutUseCase: LogoutUseCase

    init(logoutUseCase: LogoutUseCase) {
        self.logoutUseCase = logoutUseCase
    }

    func loginSucceeded() {
        isLoggedIn = true
    }

    func logout() async {
        await logoutUseCase.execute()
        isLoggedIn = false
    }
}
