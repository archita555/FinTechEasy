//
//  AppRoot.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//


import SwiftUI

struct AppRootView: View {
    @StateObject private var session = SessionStore()

    var body: some View {
        Group {
            if session.isLoggedIn {
                BottomTabView()
            } else {
                Login()
                    .navigationBarBackButtonHidden(true)
            }
        }
        .environmentObject(session)
    }
}
