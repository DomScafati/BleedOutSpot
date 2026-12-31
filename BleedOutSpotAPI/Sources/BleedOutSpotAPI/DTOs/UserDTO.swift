//
//  UserDTO.swift
//  BleedOutSpotAPI
//
//  Created by Dom S on 12/27/26.
//

import Vapor

struct UserDTO: Content {
    var id: UUID
    var name: String
    var email: String
}

struct SignUpRequest: Content {
    var name: String
    var email: String
    var password: String
}

struct LoginRequest: Content {
    var email: String
    var password: String
}

struct LoginResponse: Content {
    var token: String
    var user: UserDTO
}
