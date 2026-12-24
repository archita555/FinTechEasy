//
//  LogoutUseCase.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


struct LogoutUseCase {
    private let repository: AuthenticationRepository

    init(repository: AuthenticationRepository) {
        self.repository = repository
    }

    func execute() async {
        await repository.logout()
    }
}
