//
//  AuthenticationRepositoryImpl.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


@MainActor
struct AuthenticationRepositoryImpl: AuthenticationRepository {

    private let dataSource: MockAuthenticationDataSource

    init(dataSource: MockAuthenticationDataSource) {
        self.dataSource = dataSource
    }

    func login(
        username: String,
        password: String
    ) async throws -> UserSession {
        try dataSource.login(
            username: username,
            password: password
        )
    }

    func logout() async {
        dataSource.logout()
    }

    func getSession() async -> UserSession? {
        dataSource.getSession()
    }
}
