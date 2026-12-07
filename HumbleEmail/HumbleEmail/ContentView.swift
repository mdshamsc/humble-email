//
//  ContentView.swift
//  HumbleEmail
//
//  Created by Shams on 8/12/26.
//

import SwiftUI

struct ContentView: View {
    /// Warm off-white. Each number runs from 0 (none) to 1 (full).
    private let paper = Color(red: 0.98, green: 0.97, blue: 0.95)

    var body: some View {
        VStack(alignment: .leading, spacing: 12) {
            Text("Needs your attention")
                .font(.title2)
                .fontWeight(.semibold)
                .padding(.horizontal, 8)
            List(Email.samples) { email in
                // The ZStack works around an Xcode preview crash when a custom
                // view is used directly as a List row on macOS.
                ZStack {
                    EmailRow(email: email)
                }
                .listRowBackground(Color.clear)
            }
            .listStyle(.plain)
            .scrollContentBackground(.hidden)
        }
        .padding(.horizontal, 24)
        .padding(.top, 24)
        .frame(maxWidth: 720)
        .frame(maxWidth: .infinity)
        .background(paper)
        .preferredColorScheme(.light)
    }
}

#Preview {
    ContentView()
}
