//
//  CustomerRemoteDataSource.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import Foundation

protocol CustomerRemoteDataSource {
    func fetchCustomers() async throws -> [CustomerDTO]
}

struct CustomerRemoteDataSourceImpl: CustomerRemoteDataSource {

    func fetchCustomers() async throws -> [CustomerDTO] {
        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        ) else {
            throw APIError.invalidURL
        }

        let (data, response) = try await URLSession.shared.data(from: url)

        guard let response = response as? HTTPURLResponse,
              (200...299).contains(response.statusCode) else {
            throw APIError.invalidResponse
        }

        return try JSONDecoder().decode([CustomerDTO].self, from: data)
    }
}

enum APIError: Error {
    case invalidURL
    case invalidResponse
    case emptyResponse
}
