//
//  ContentView.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI
import SwiftData
import ModelPaints

struct ContentView: View {
    var body: some View {
        TabView {
            Tab(String(localized: .feedTab), systemImage: "book.closed") {
                NavigationStack { FeedView() }
            }
            .accessibilityIdentifier(Accessibility.TabBar.feed)

            Tab(String(localized: .profileTab), systemImage: "person") {
                NavigationStack { ProfileView() }
            }
            .accessibilityIdentifier(Accessibility.TabBar.profile)

            Tab(String(localized: .settingsTab), systemImage: "gearshape") {
                SettingsView()
            }
            .accessibilityIdentifier(Accessibility.TabBar.settings)
        }
        .tint(Color.tallarnSand)
    }
}

#Preview {
    ContentView()
}
