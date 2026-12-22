//
//  Untitled.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//


import SwiftUI


struct APIResource: AccountFetch {

    func fetchCustomers() async throws -> [AccountElement] {

        guard let url = URL(
            string: "https://jsonplaceholder.typicode.com/users"
        ) else {
            throw URLError(.badURL)
        }

        let (data, response) = try await URLSession.shared.data(
            from: url
        )

        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            throw URLError(.badServerResponse)
        }

        let customers = try JSONDecoder().decode(
            [AccountElement].self,
            from: data
        )

        guard !customers.isEmpty else {
            throw URLError(.cannotParseResponse)
        }

        return customers
        
        
    }
}
