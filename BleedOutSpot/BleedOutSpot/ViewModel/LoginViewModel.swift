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

    var canSubmit: Bool {
        !name.trimmingCharacters(in: .whitespaces).isEmpty && email.contains("@")
    }
}
