//
//  Cards.swift
//  FintechEasy
//
//  Created by Archita Fouzdar on 22/12/26.
//


import SwiftUI

struct CardsView: View {
    var body: some View {
        VStack(spacing: 18) {
            Image(systemName: "creditcard.fill")
                .font(.system(size: 60))
                .foregroundColor(.blue)

            Text("My Cards")
                .font(.title.bold())

            Text("View and manage your debit and credit cards here.")
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)

            Text("Coming Soon")
                .font(.caption.bold())
                .foregroundColor(.blue)
                .padding(.horizontal, 18)
                .padding(.vertical, 8)
                .background(Color.blue.opacity(0.1))
                .cornerRadius(20)
        }
        .padding()
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color(.systemGroupedBackground))
    }
}
