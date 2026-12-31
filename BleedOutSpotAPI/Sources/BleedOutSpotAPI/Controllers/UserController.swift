//
//  File.swift
//  BleedOutSpotAPI
//
//  Created by Dom S on 12/27/26.
//

import Vapor
import Fluent

struct UserController: RouteCollection {
    func boot(routes: any Vapor.RoutesBuilder) throws {
        let users = routes.grouped("users")
        users.post(use: self.create)
        routes.post("login", use: self.login)
    }
    
    @Sendable
    func create(req: Request) async throws -> UserDTO {
        let body = try req.content.decode(SignUpRequest.self)
        let email = body.email.lowercased()
        
        guard body.password.count >= 8 else {
            throw Abort(.badRequest, reason: "Password must be 8 characters long")
        }
        
        let existing = try await User.query(on: req.db)
            .filter(\.$email == email)
            .first()
        
        guard existing == nil else {
            throw Abort(.conflict, reason: "That email already has an account.")
        }
        
        let hash = try await req.password.async.hash(body.password)
        let user = User(name: body.name,
                        email: email,
                        passwordHash: hash)
        
        try await user.save(on: req.db)
        
        return UserDTO(id: try user.requireID(),
                       name: user.name,
                       email: user.email)
    }
    
    @Sendable
    func login(req: Request) async throws -> LoginResponse {
        let body = try req.content.decode(LoginRequest.self)

        guard let user = try await User.query(on: req.db)
                .filter(\.$email == body.email.lowercased())
                .first(),
              try await req.password.async.verify(body.password, created: user.passwordHash)
        else {
            throw Abort(.unauthorized, reason: "Wrong email or password.")
        }

        let token = UserToken(value: [UInt8].random(count: 32).base64,
                              userID: try user.requireID())
        try await token.save(on: req.db)

        return LoginResponse(token: token.value,
                             user: UserDTO(id: try user.requireID(),
                                           name: user.name,
                                           email: user.email))
    }
}
