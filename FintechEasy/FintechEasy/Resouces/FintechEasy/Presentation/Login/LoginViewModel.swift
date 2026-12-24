//
//  LoginViewModel.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import Foundation
import Combine

@MainActor
final class LoginViewModel: ObservableObject {

    @Published var username = ""
    @Published var password = ""
    @Published var errorMessage: String?
    @Published var isLoading = false

    private let loginUseCase: LoginUseCase
    private let onLoginSuccess: () -> Void

    init(
        loginUseCase: LoginUseCase,
        onLoginSuccess: @escaping () -> Void
    ) {
        self.loginUseCase = loginUseCase
        self.onLoginSuccess = onLoginSuccess
    }

    func login() async {
        guard !isLoading else { return }

        isLoading = true
        errorMessage = nil

        defer { isLoading = false }

        do {
            _ = try await loginUseCase.execute(
                username: username,
                password: password
            )

            password = ""
            onLoginSuccess()

        } catch {
            errorMessage = error.localizedDescription
        }
    }
}
