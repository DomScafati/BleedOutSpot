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
    @State private var session = Session()

    var body: some View {
        Group {
            if let user = session.currentUser {
                tabs(user: user)
            } else {
                LoginView()
            }
        }
        .environment(session)
    }

    func tabs(user: User) -> some View {
        TabView {
            Tab(String(localized: .feedTab), systemImage: "book.closed") {
                NavigationStack { FeedView() }
            }
            .accessibilityIdentifier(Accessibility.TabBar.feed)

            Tab(String(localized: .profileTab), systemImage: "person") {
                NavigationStack { ProfileView(user: user) }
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
