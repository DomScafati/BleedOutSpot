//
//  Post.swift
//  BleedOutSpotAPI
//
//  Created by Dom S on 12/14/26.
//

import Fluent
import Foundation

final class Post: Model, @unchecked Sendable {
    static let schema = "posts"
    
    @ID(key: .id)
    var id: UUID?
    
    @Field(key: "posted_at")
    var postedAt: Date
    
    @Field(key: "image_url")
    var imageURL: URL
    
    @Field(key: "location")
    var location: String
    
    @Field(key: "author_name")
    var authorName: String
    
    @OptionalField(key: "cause_of_death")
    var causeOfDeath: String?
    
    init() {}
    
    init(id: UUID? = nil,
         postedAt: Date,
         imageURL: URL,
         location: String,
         authorName: String,
         causeOfDeath: String? = nil) {
        self.id = id
        self.postedAt = postedAt
        self.imageURL = imageURL
        self.location = location
        self.authorName = authorName
        self.causeOfDeath = causeOfDeath
    }
}
