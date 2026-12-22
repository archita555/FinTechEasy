//
//  Profile.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//


import SwiftUI

struct Profile: View {
    @ObservedObject var viewModel: HomeViewModel
    
    @EnvironmentObject private var session: SessionStore

    var body: some View {
        NavigationStack {
            Group {
                if viewModel.isLoading {
                    ProgressView("Loading profile...")
                } else if let customer = viewModel.customer {
                    profileContent(customer)
                } else if let error = viewModel.errorMessage {
                    VStack(spacing: 12) {
                        Text(error)
                            .foregroundColor(.secondary)

                        Button("Retry") {
                            Task {
                                await viewModel.fetchCustomer()
                            }
                        }
                    }
                } else {
                    Text("Profile information unavailable")
                        .foregroundColor(.secondary)
                }
            }
            .navigationTitle("My Profile")
        }
    }

    private func profileContent(_ customer: AccountElement) -> some View {
        List {
            Section {
                HStack(spacing: 15) {
                    Image(systemName: "person.crop.circle.fill")
                        .font(.system(size: 55))
                        .foregroundColor(.blue)
                   
                    VStack(alignment: .leading, spacing: 5) {
                        Text(customer.name)
                            .font(.headline)

                        Text("@\(customer.username)")
                            .font(.subheadline)
                            .foregroundColor(.secondary)
                    }
                    
                    Spacer()
                    Button("Logout") {
                        session.logout()
                    }
                }
                .padding(.vertical, 10)
            }

            Section("Personal Information") {
                profileRow("Full Name", value: customer.name)
                profileRow("Username", value: customer.username)
                profileRow("Email", value: customer.email)
                profileRow("Phone", value: customer.phone)
                profileRow("Website", value: customer.website)
            }

            Section("Address") {
                profileRow(
                    "Street",
                    value: "\(customer.address.street), \(customer.address.suite)"
                )
                profileRow("City", value: customer.address.city)
                profileRow("ZIP Code", value: customer.address.zipcode)
            }
        }
        .listStyle(.insetGrouped)
    }

    private func profileRow(_ title: String, value: String) -> some View {
        VStack(alignment: .leading, spacing: 5) {
            Text(title)
                .font(.caption)
                .foregroundColor(.secondary)

            Text(value)
                .font(.body)
        }
        .padding(.vertical, 3)
    }
}
