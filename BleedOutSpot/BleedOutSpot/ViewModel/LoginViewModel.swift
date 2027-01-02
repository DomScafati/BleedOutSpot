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

    var isValidLogin: Bool {
        let hasName = !name.trimmingCharacters(in: .whitespaces).isEmpty
        let hasValidEmail = email.contains("@") && password.count >= 8 && !isSigningUp
        
        if hasName && hasValidEmail {
            return true
        }
        
        return false
    }
    
    
}
