//
//  AppRootView.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import SwiftUI

@MainActor
struct AppRootView: View {

    private let container: AppContainer

    @StateObject private var sessionViewModel: SessionViewModel

    init() {
        let container = AppContainer()
        self.container = container

        _sessionViewModel = StateObject(
            wrappedValue: container.makeSessionViewModel()
        )
    }

    var body: some View {
        Group {
            if sessionViewModel.isLoggedIn {
                AuthenticatedTabView(
                    container: container,
                    sessionViewModel: sessionViewModel
                )
            } else {
                LoginView(
                    viewModel: container.makeLoginViewModel {
                        sessionViewModel.loginSucceeded()
                    }
                )
                .toolbar(.hidden, for: .navigationBar)
            }
        }
    }
}
