//
//  CreateUser.swift
//  BleedOutSpotAPI
//
//  Created by Dom S on 12/24/26.
//

import Fluent
import Foundation

struct CreateUser: AsyncMigration {
    func prepare(on database: any FluentKit.Database) async throws {
        try await database.schema("users")
            .id()
            .field("name", .string, .required)
            .field("password_hash", .string, .required)
            .field("email", .string, .required)
            .unique(on: "email")
            .create()
    }
    
    func revert(on database: any Database) async throws {
        try await database.schema("users").delete()
    }
}
