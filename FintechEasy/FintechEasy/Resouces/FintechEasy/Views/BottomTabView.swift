//
//  BottomTabView.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//


import SwiftUI

struct BottomTabView: View {
    @StateObject private var viewModel = HomeViewModel()
    @State private var selectedTab = 0

    var body: some View {
        TabView(selection: $selectedTab) {

                    NavigationStack {
                        Home(viewModel: viewModel)
                    }
                    .toolbar(.hidden, for: .navigationBar)
                    .tabItem {
                        Label("Home", systemImage: "house.fill")
                    }
                    .tag(0)

                    NavigationStack {
                        Payments()
                    }
                    .toolbar(.hidden, for: .navigationBar)
                    .tabItem {
                        Label("Payments", systemImage: "arrow.left.arrow.right")
                    }
                    .tag(1)

                    NavigationStack {
                        Cards()
                    }
                    .toolbar(.hidden, for: .navigationBar)
                    .tabItem {
                        Label("Cards", systemImage: "creditcard.fill")
                    }
                    .tag(2)

                    NavigationStack {
                        Profile(viewModel: viewModel)
                    }
                    .toolbar(.hidden, for: .navigationBar)
                    .tabItem {
                        Label("Profile", systemImage: "person.fill")
                    }
                    .tag(3)
                }
                .tint(Color(red: 0.035, green: 0.075, blue: 0.16))
                .task {
                    await viewModel.fetchCustomer()
                }
    }
}
