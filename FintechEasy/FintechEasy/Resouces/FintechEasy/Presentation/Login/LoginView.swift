//
//  Untitled.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 21/12/26.
//

import SwiftUI




struct LoginView: View {

    @StateObject private var viewModel: LoginViewModel

    init(viewModel: LoginViewModel) {
        _viewModel = StateObject(wrappedValue: viewModel)
    }

    var body: some View {
        VStack(spacing: 22) {

            Image(systemName: "building.columns.fill")
                .font(.system(size: 50))
                .foregroundStyle(.primary)

            Text("FinTechEasy")
                .font(.largeTitle.bold())

            TextField("Username", text: $viewModel.username)
                .textContentType(.username)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .textFieldStyle(.roundedBorder)
                .accessibilityIdentifier("usernameField")

            SecureField("Password", text: $viewModel.password)
                .textContentType(.password)
                .textFieldStyle(.roundedBorder)
                .accessibilityIdentifier("passwordField")

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundStyle(.red)
                    .accessibilityIdentifier("loginError")
            }

            Button {
                Task {
                    await viewModel.login()
                }
            } label: {
                if viewModel.isLoading {
                    ProgressView()
                        .tint(.white)
                } else {
                    Text("Login")
                }
            }
            .frame(maxWidth: .infinity)
            .padding()
            .foregroundStyle(.white)
            .background(Color.primary.opacity(0.85))
            .clipShape(RoundedRectangle(cornerRadius: 12))
            .disabled(viewModel.isLoading)
            .accessibilityIdentifier("loginButton")

            
        }
        .padding(25)
    }
}

