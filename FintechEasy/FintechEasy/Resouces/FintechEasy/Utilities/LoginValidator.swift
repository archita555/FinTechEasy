//
//  LoginValidator.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//


import Foundation

enum LoginError: LocalizedError, Equatable {
    case emptyUsername
    case emptyPassword
    case invalidCredentials

    var errorDescription: String? {
        switch self {
        case .emptyUsername:
            return "Please enter your username."
        case .emptyPassword:
            return "Please enter your password."
        case .invalidCredentials:
            return "Invalid username or password."
        }
    }
}

struct LoginValidator {

    func validate(username: String, password: String) -> Result<Void, LoginError> {

        guard !username.trimmingCharacters(in: .whitespaces).isEmpty else {
            return .failure(.emptyUsername)
        }

        guard !password.isEmpty else {
            return .failure(.emptyPassword)
        }

        guard username == "testuser",
              password == "Password123" else {
            return .failure(.invalidCredentials)
        }

        return .success(())
    }
}
