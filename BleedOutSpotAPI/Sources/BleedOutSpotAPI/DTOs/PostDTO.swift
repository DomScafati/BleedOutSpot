//
//  File.swift
//  BleedOutSpotAPI
//
//  Created by Dom S on 12/15/26.
//

import Foundation
import Fluent
import Vapor
//
//{
//  "id": "C4A1…",
//  "postedAt": "2026-12-14T10:30:00Z",
//  "imageURL": "https://example.com/photo.jpg",
//  "location": "Behind the Wendy's",
//  "causeOfDeath": "Slipped on a wet floor"
//}

struct PostDTO: Content {
    var id: UUID?
    var postedAt: Date
    var imageURL: URL
    var location: String
    var authorName: String
    var causeOfDeath: String?
    
    // Model to DTO
    init(post: Post) {
        self.id = post.id
        self.postedAt = post.postedAt
        self.imageURL = post.imageURL
        self.location = post.location
        self.authorName = post.authorName
        self.causeOfDeath = post.causeOfDeath
    }
    
    func toModel() -> Post {
        return Post(id: id,
                    postedAt: postedAt,
                    imageURL: imageURL,
                    location: location,
                    authorName: authorName,
                    causeOfDeath: causeOfDeath)
    }
}
