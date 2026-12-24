//
//  MockAuthenticationDataSource.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import Foundation

@MainActor
final class MockAuthenticationDataSource {

    private var currentSession: UserSession?

    func login(
        username: String,
        password: String
    ) throws -> UserSession {

        guard username == "testuser",
              password == "Password123" else {
            throw LoginError.invalidCredentials
        }

        let session = UserSession(
            username: username,
            isAuthenticated: true
        )

        currentSession = session
        return session
    }

    func logout() {
        currentSession = nil
    }

    func getSession() -> UserSession? {
        currentSession
    }
}
