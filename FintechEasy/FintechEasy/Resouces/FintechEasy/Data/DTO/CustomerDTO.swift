//
//  CustomerDTO.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//

import Foundation

struct CustomerDTO: Decodable {
    let id: Int
    let name: String
    let username: String
    let email: String
    let phone: String
    let website: String
    let address: AddressDTO

    struct AddressDTO: Decodable {
        let street: String
        let suite: String
        let city: String
    }

    func toDomain() -> Customer {
        Customer(
            id: id,
            name: name,
            username: username,
            email: email,
            phone: phone,
            website: website,
            address: "\(address.street), \(address.suite), \(address.city)"
        )
    }
}

