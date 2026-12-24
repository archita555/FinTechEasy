//
//  AuthenticatedTabView.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 24/12/26.
//


import SwiftUI

struct AuthenticatedTabView: View {

    let container: AppContainer
    @ObservedObject var sessionViewModel: SessionViewModel

    @StateObject private var homeViewModel: HomeViewModel
    @State private var selectedTab = 0

    init(
        container: AppContainer,
        sessionViewModel: SessionViewModel
    ) {
        self.container = container
        self.sessionViewModel = sessionViewModel

        _homeViewModel = StateObject(
            wrappedValue: container.makeHomeViewModel()
        )
    }

    var body: some View {
        TabView(selection: $selectedTab) {

            NavigationStack {
                HomeView(viewModel: homeViewModel)
            }
            .toolbar(.hidden, for: .navigationBar)
            .tabItem {
                Label("Home", systemImage: "house.fill")
            }
            .tag(0)

            NavigationStack {
                PaymentsView()
            }
            .toolbar(.hidden, for: .navigationBar)
            .tabItem {
                Label("Payments", systemImage: "arrow.left.arrow.right")
            }
            .tag(1)

            NavigationStack {
                CardsView()
            }
            .toolbar(.hidden, for: .navigationBar)
            .tabItem {
                Label("Cards", systemImage: "creditcard.fill")
            }
            .tag(2)

            NavigationStack {
                ProfileView(
                    viewModel: homeViewModel,
                    sessionViewModel: sessionViewModel
                )
            }
            .toolbar(.hidden, for: .navigationBar)
            .tabItem {
                Label("Profile", systemImage: "person.fill")
            }
            .tag(3)
        }
        .task {
            await homeViewModel.loadDashboard()
        }
    }
}
