//
//  AuthenticationRepository.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


@MainActor
protocol AuthenticationRepository {
    func login(username: String, password: String) async throws -> UserSession
    func logout() async
    func getSession() async -> UserSession?
}
