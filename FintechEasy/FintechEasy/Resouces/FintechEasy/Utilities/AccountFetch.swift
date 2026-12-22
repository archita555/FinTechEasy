//
//  AccountFetch.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//

import Foundation

protocol AccountFetch {
    func fetchCustomers() async throws -> [AccountElement]
}
