//
//  File.swift
//  BleedOutSpotAPI
//
//  Created by Dom S on 12/14/26.
//

import Fluent

//AsyncMigration is Fluent's protocol for a database change. It requires two functions: one to make the change and one to undo it. A struct is fine, since there's nothing to store or modify.

struct CreatePost: AsyncMigration {
    func prepare(on database: any FluentKit.Database) async throws {
        try await database.schema("posts")
            .id()
            .field("posted_at", .datetime, .required)
            .field("image_url", .string, .required)
            .field("location", .string, .required)
            .field("author_name", .string, .required)
            .field("cause_of_death", .string)
            .create()
        
    }
    
    func revert(on database: any FluentKit.Database) async throws {
        try await database.schema("posts").delete()
    }
}


