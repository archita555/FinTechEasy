//
//  Untitled.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 21/12/26.
//

import SwiftUI



struct Login: View {

    @State private var username = ""
    @State private var password = ""
    @State private var errorMessage = ""

    @State private var navigateToHome = false
    
    private let loginValidator = LoginValidator()
    
    @EnvironmentObject private var session: SessionStore

    var body: some View {
        NavigationStack {
            VStack(spacing: 24) {

                // Logo
                Image(systemName: "building.columns.fill")
                    .font(.system(size: 48))
                    .foregroundColor(.blue)

                Text("FinTechEasy")
                    .font(.title2.bold())
                    .tracking(3)

                VStack(alignment: .leading, spacing: 16) {

                    Text("Welcome Back")
                        .font(.largeTitle.bold())

                    Text("Login to access your account")
                        .foregroundColor(.secondary)

                    // Username
                    TextField("Username", text: $username)
                        .textInputAutocapitalization(.never)
                        .autocorrectionDisabled()
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)

                    // Password
                    SecureField("Password", text: $password)
                        .textInputAutocapitalization(.never)
                        .padding()
                        .background(Color.gray.opacity(0.1))
                        .cornerRadius(10)

                    // Error message
                    if !errorMessage.isEmpty {
                        Text(errorMessage)
                            .font(.footnote)
                            .foregroundColor(.red)
                           // .accessibilityLiveRegion(.polite)
                    }

                    // Login Button
                    Button(action: login) {
                        Text("Login")
                            .font(.headline)
                            .foregroundColor(.white)
                            .frame(maxWidth: .infinity)
                            .padding()
                            .background(Color.blue)
                            .cornerRadius(12)
                    }
                    .accessibilityHint(
                        "Validates your mock login credentials"
                    )
                }
                .padding(.horizontal, 25)

                Spacer()
            }
            .padding(.top, 60)
            .navigationDestination(isPresented: $navigateToHome) {
                BottomTabView()
                    .navigationBarBackButtonHidden(true)
            }
        }
    }

    // MARK: - Mock Authentication

    private func login() {
        
        switch loginValidator.validate(
            username: username,
            password: password
        ) {
        case .success:
            errorMessage = ""
            password = ""
          //  navigateToHome = true
            session.login()

        case .failure(let error):
            errorMessage = error.localizedDescription
        }
    }
}
