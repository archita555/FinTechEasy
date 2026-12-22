//
//  Splash.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 21/12/26.
//

import SwiftUI

struct Splash: View {
    @State private var navigateToLogin = false

    var body: some View {
        NavigationStack {
            ZStack {
                Color(red: 16/255, green: 29/255, blue: 58/255)
                    .ignoresSafeArea()

                VStack(spacing: 20) {
                    Spacer()

                    Image(systemName: "building.columns.fill")
                        .font(.system(size: 52))
                        .foregroundColor(.blue)
                        .frame(width: 110, height: 110)
                        .background(Color.white)
                        .clipShape(
                            RoundedRectangle(cornerRadius: 28)
                        )

                    Text("FinTechEasy")
                        .font(.system(size: 36, weight: .bold))
                        .foregroundColor(.white)

                    Text("Banking made simple.")
                        .font(.system(size: 16))
                        .foregroundColor(.white.opacity(0.7))

                    Spacer()

            
                }
                .padding()
            }
            .navigationDestination(isPresented: $navigateToLogin) {
                AppRootView()
            }
            .toolbar(.hidden, for: .navigationBar)
            .onAppear {
                DispatchQueue.main.asyncAfter(deadline: .now() + 2) {
                    navigateToLogin = true
                }
            }
        }
    }
}
#Preview {
    Splash()
}
