//
//  LoginViewModel.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI

@Observable
class LoginViewModel {
    var name = ""
    var email = ""
    var password = ""
    var isSigningUp = false

    var canSubmit: Bool {
        let hasName = !name.trimmingCharacters(in: .whitespaces).isEmpty
        let hasCredentials = email.contains("@") && password.count >= 8

        if isSigningUp {
            if hasName && hasCredentials {
                return true
            }
        } else {
            if hasCredentials {
                return true
            }
        }

        return false
    }
    
    
}
