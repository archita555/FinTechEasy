//
//  Profile.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//

/*
import SwiftUI

struct Profile: View {
    @ObservedObject var viewModel: HomeViewModel
    
    @EnvironmentObject private var session: SessionStore
    
    @ObservedObject var sessionViewModel: SessionViewModel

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
*/


import SwiftUI

struct ProfileView: View {

    @ObservedObject var viewModel: HomeViewModel
    @ObservedObject var sessionViewModel: SessionViewModel

    @State private var showLogoutConfirmation = false

    var body: some View {
        Group {
            if viewModel.isLoading && viewModel.customer == nil {
                loadingView
            } else if let customer = viewModel.customer {
                profileContent(customer)
            } else if let error = viewModel.errorMessage {
                errorView(error)
            } else {
                loadingView
            }
        }
        .background(Color(.systemGroupedBackground))
        .alert("Logout", isPresented: $showLogoutConfirmation) {
            Button("Cancel", role: .cancel) {}

            Button("Logout", role: .destructive) {
                Task {
                    await sessionViewModel.logout()
                }
            }
        } message: {
            Text("Are you sure you want to logout of Finova Bank?")
        }
    }

    // MARK: - Loading View

    private var loadingView: some View {
        VStack(spacing: 15) {
            ProgressView()

            Text("Loading profile...")
                .font(.subheadline)
                .foregroundStyle(.secondary)
        }
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Error View

    private func errorView(_ message: String) -> some View {
        VStack(spacing: 18) {
            Image(systemName: "exclamationmark.triangle.fill")
                .font(.system(size: 45))
                .foregroundStyle(.orange)

            Text("Unable to Load Profile")
                .font(.title2.bold())

            Text(message)
                .font(.subheadline)
                .foregroundStyle(.secondary)
                .multilineTextAlignment(.center)

            Button {
                Task {
                    await viewModel.retry()
                }
            } label: {
                Label("Retry", systemImage: "arrow.clockwise")
                    .font(.headline)
                    .foregroundStyle(.white)
                    .padding(.horizontal, 35)
                    .padding(.vertical, 12)
                    .background(primaryColor)
                    .clipShape(RoundedRectangle(cornerRadius: 10))
            }
            .accessibilityIdentifier("profileRetryButton")
        }
        .padding(30)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
    }

    // MARK: - Profile Content

    private func profileContent(_ customer: Customer) -> some View {
        ScrollView {
            VStack(spacing: 22) {

                profileHeader(customer)

                personalInformationSection(customer)

                addressSection(customer)

                accountSettingsSection

                logoutButton
            }
            .padding(.horizontal, 20)
            .padding(.top, 25)
            .padding(.bottom, 30)
        }
    }

    // MARK: - Profile Header

    private func profileHeader(_ customer: Customer) -> some View {
        VStack(spacing: 12) {

            Image(systemName: "person.crop.circle.fill")
                .resizable()
                .scaledToFit()
                .frame(width: 85, height: 85)
                .foregroundStyle(primaryColor)
                .accessibilityHidden(true)

            Text(customer.name)
                .font(.title2.bold())
                .foregroundStyle(.primary)

            Text("@\(customer.username)")
                .font(.subheadline)
                .foregroundStyle(.secondary)

            Text("Finova Bank Customer")
                .font(.caption.bold())
                .foregroundStyle(primaryColor)
                .padding(.horizontal, 14)
                .padding(.vertical, 7)
                .background(primaryColor.opacity(0.08))
                .clipShape(Capsule())
        }
        .frame(maxWidth: .infinity)
        .padding(.vertical, 20)
        .background(Color(.secondarySystemGroupedBackground))
        .clipShape(RoundedRectangle(cornerRadius: 18))
        .accessibilityElement(children: .combine)
    }

    // MARK: - Personal Information

    private func personalInformationSection(
        _ customer: Customer
    ) -> some View {
        VStack(alignment: .leading, spacing: 15) {

            sectionTitle("Personal Information")

            VStack(spacing: 0) {

                profileRow(
                    title: "Full Name",
                    value: customer.name,
                    icon: "person"
                )

                Divider()

                profileRow(
                    title: "Username",
                    value: customer.username,
                    icon: "at"
                )

                Divider()

                profileRow(
                    title: "Email Address",
                    value: customer.email,
                    icon: "envelope"
                )

                Divider()

                profileRow(
                    title: "Phone Number",
                    value: customer.phone,
                    icon: "phone"
                )

                Divider()

                profileRow(
                    title: "Website",
                    value: customer.website,
                    icon: "globe"
                )
            }
            .padding(16)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 15))
        }
    }

    // MARK: - Address

    private func addressSection(
        _ customer: Customer
    ) -> some View {
        VStack(alignment: .leading, spacing: 15) {

            sectionTitle("Address Information")

            VStack(alignment: .leading, spacing: 10) {

                Label("Residential Address", systemImage: "house")

                    .font(.subheadline)
                    .foregroundStyle(.secondary)

                Text(customer.address)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .fixedSize(horizontal: false, vertical: true)
                    .textSelection(.enabled)
            }
            .frame(maxWidth: .infinity, alignment: .leading)
            .padding(16)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 15))
        }
    }

    // MARK: - Account Settings

    private var accountSettingsSection: some View {
        VStack(alignment: .leading, spacing: 15) {

            sectionTitle("Account Settings")

            VStack(spacing: 0) {

                settingsRow(
                    title: "Security",
                    subtitle: "Manage account security",
                    icon: "lock.shield"
                )

                Divider()

                settingsRow(
                    title: "Notifications",
                    subtitle: "Manage notification preferences",
                    icon: "bell"
                )
            }
            .padding(16)
            .background(Color(.secondarySystemGroupedBackground))
            .clipShape(RoundedRectangle(cornerRadius: 15))
        }
    }

    // MARK: - Logout

    private var logoutButton: some View {
        Button {
            showLogoutConfirmation = true
        } label: {
            Label("Logout", systemImage: "rectangle.portrait.and.arrow.right")
                .font(.headline)
                .foregroundStyle(.red)
                .frame(maxWidth: .infinity)
                .padding(.vertical, 15)
                .background(Color.red.opacity(0.08))
                .clipShape(RoundedRectangle(cornerRadius: 12))
        }
        .accessibilityLabel("Logout")
        .accessibilityHint("Double tap to sign out of Finova Bank")
        .accessibilityIdentifier("logoutButton")
    }

    // MARK: - Reusable Components

    private func sectionTitle(_ title: String) -> some View {
        Text(title)
            .font(.headline)
            .foregroundStyle(.primary)
    }

    private func profileRow(
        title: String,
        value: String,
        icon: String
    ) -> some View {
        HStack(alignment: .center, spacing: 12) {

            Image(systemName: icon)
                .font(.system(size: 18))
                .foregroundStyle(primaryColor)
                .frame(width: 30)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 5) {

                Text(title)
                    .font(.caption)
                    .foregroundStyle(.secondary)

                Text(value)
                    .font(.body)
                    .foregroundStyle(.primary)
                    .textSelection(.enabled)
            }

            Spacer(minLength: 5)
        }
        .padding(.vertical, 10)
        .accessibilityElement(children: .combine)
    }

    private func settingsRow(
        title: String,
        subtitle: String,
        icon: String
    ) -> some View {
        HStack(spacing: 12) {

            Image(systemName: icon)
                .font(.system(size: 20))
                .foregroundStyle(primaryColor)
                .frame(width: 30)
                .accessibilityHidden(true)

            VStack(alignment: .leading, spacing: 5) {

                Text(title)
                    .font(.body.weight(.medium))

                Text(subtitle)
                    .font(.caption)
                    .foregroundStyle(.secondary)
            }

            Spacer()

            Image(systemName: "chevron.right")
                .font(.caption.bold())
                .foregroundStyle(.secondary)
                .accessibilityHidden(true)
        }
        .padding(.vertical, 10)
    }

    // MARK: - Theme

    private var primaryColor: Color {
        Color(
            red: 0.035,
            green: 0.075,
            blue: 0.16
        )
    }
}

