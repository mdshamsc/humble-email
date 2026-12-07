//
//  ContentView.swift
//  HumbleEmail
//
//  Created by Shams on 8/12/26.
//

import SwiftUI

struct ContentView: View {
    var body: some View {
        VStack(spacing: 8) {
            Text("Good afternoon")
                .font(.largeTitle)
            Text("Humble Email")
                .foregroundStyle(.secondary)
            Text("Designed by Shams")
                .font(.caption)
        }
        .padding(40)
    }
}

#Preview {
    ContentView()
}
