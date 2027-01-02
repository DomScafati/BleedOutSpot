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
            
            if viewModel.isSigningUp {
                TextField("", text: $viewModel.name,
                          prompt: Text("Name").foregroundStyle(Color.zandriDust))
                .textContentType(.name)
                .modifier(InputFieldStyle())
                .accessibilityIdentifier(Accessibility.Login.nameField)
            }
            
            TextField("", text: $viewModel.email,
                      prompt: Text("Email").foregroundStyle(Color.zandriDust))
            .textContentType(.emailAddress)
            .keyboardType(.emailAddress)
            .textInputAutocapitalization(.never)
            .autocorrectionDisabled()
            .modifier(InputFieldStyle())
            .accessibilityIdentifier(Accessibility.Login.emailField)
            
            SecureField("", text: $viewModel.password,
                        prompt: Text("Password").foregroundStyle(Color.zandriDust))
            .textContentType(viewModel.isSigningUp ? .newPassword : .password)
            .modifier(InputFieldStyle())
            .accessibilityIdentifier(Accessibility.Login.passwordField)
            
            Button {
                // Temporary until AuthService: nothing is checked by the server yet
                let name = viewModel.isSigningUp ? viewModel.name : viewModel.email
                session.logIn(name: name, email: viewModel.email)
            } label: {
                Text(viewModel.isSigningUp ? "CREATE PROFILE" : "LOG IN")
                    .font(.headline.bold())
                    .tracking(2)
                    .foregroundStyle(Color.screamingSkull)
                    .frame(maxWidth: .infinity, minHeight: 56)
                    .background(Color.khorneRed, in: .rect(cornerRadius: 4))
            }
            .disabled(!viewModel.isValidLogin)
            .opacity(viewModel.isValidLogin ? 1 : 0.5)
            .accessibilityIdentifier(Accessibility.Login.createButton)
            
            Button(viewModel.isSigningUp ? "Already have an account? Log in"
                   : "New here? Sign up") {
                viewModel.isSigningUp.toggle()
            }
                   .foregroundStyle(Color.tallarnSand)
                   .accessibilityIdentifier(Accessibility.Login.switchModeButton)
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
