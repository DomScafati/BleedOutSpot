//
//  SettingsView.swift
//  BleedOutSpot
//
//  Created by Dom S on 12/6/26.
//

import SwiftUI
import ModelPaints

struct SettingsView: View {
    @Environment(Session.self) private var session

    var body: some View {
        Button("Log Out", role: .destructive) {
            session.logOut()
        }
        .accessibilityIdentifier(Accessibility.Settings.logOutButton)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.feedBackground)
    }
}
