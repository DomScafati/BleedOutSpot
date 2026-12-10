//
//  LoginView.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI
import ModelPaints

struct LoginView: View {
    @State private var viewModel = LoginViewModel()
    @Environment(Session.self) private var session

    var body: some View {
        VStack(spacing: 16) {
            Text(.appTitle)
                .font(.largeTitle.bold())
                .foregroundStyle(Color.screamingSkull)
                .padding(.bottom, 16)

            TextField("", text: $viewModel.name,
                      prompt: Text("Name").foregroundStyle(Color.zandriDust))
                .textContentType(.name)
                .modifier(InputFieldStyle())
                .accessibilityIdentifier(Accessibility.Login.nameField)

            TextField("", text: $viewModel.email,
                      prompt: Text("Email").foregroundStyle(Color.zandriDust))
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)
                .textInputAutocapitalization(.never)
                .autocorrectionDisabled()
                .modifier(InputFieldStyle())
                .accessibilityIdentifier(Accessibility.Login.emailField)

            Button {
                session.logIn(name: viewModel.name, email: viewModel.email)
            } label: {
                Text("CREATE PROFILE")
                    .font(.headline.bold())
                    .tracking(2)
                    .foregroundStyle(Color.screamingSkull)
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .background(Color.khorneRed, in: .rect(cornerRadius: 4))
            }
            .disabled(!viewModel.canSubmit)
            .opacity(viewModel.canSubmit ? 1 : 0.5)
            .accessibilityIdentifier(Accessibility.Login.createButton)
        }
        .padding(24)
        .frame(maxWidth: .infinity, maxHeight: .infinity)
        .background(Color.feedBackground)
        .fontDesign(.serif)
    }
}

#Preview {
    LoginView()
        .environment(Session())
}
