//
//  FinTechEasyDomainTests.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import XCTest
@testable import FintechEasy

final class LoginUseCaseTests: XCTestCase {

    func testValidCredentialsReturnSession() async throws {
        let repository = await MockAuthenticationRepository()
        let useCase = await LoginUseCase(repository: repository)

        let session = try await useCase.execute(
            username: "testuser",
            password: "Password123"
        )

        XCTAssertTrue(session.isAuthenticated)
        XCTAssertEqual(session.username, "testuser")
    }

    func testInvalidCredentialsThrowError() async {
        let repository = await MockAuthenticationRepository()
        let useCase = await LoginUseCase(repository: repository)

        do {
            _ = try await useCase.execute(
                username: "wrong",
                password: "wrong"
            )
            XCTFail("Expected invalid credentials error")
        } catch let error as LoginError {
            XCTAssertEqual(error, .invalidCredentials)
        } catch {
            XCTFail("Unexpected error: \(error)")
        }
    }
}

@MainActor
private struct MockAuthenticationRepository: AuthenticationRepository {

    func login(
        username: String,
        password: String
    ) async throws -> UserSession {
        guard username == "testuser",
              password == "Password123" else {
            throw LoginError.invalidCredentials
        }

        return UserSession(
            username: username,
            isAuthenticated: true
        )
    }

    func logout() async {}

    func getSession() async -> UserSession? {
        nil
    }
}
