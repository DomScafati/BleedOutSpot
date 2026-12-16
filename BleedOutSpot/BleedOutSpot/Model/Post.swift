//
//  Post.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import Foundation

struct Post: Hashable, Identifiable {
    let id: UUID
    let user: User
    let postedAt: Date
    let imageURL: URL
    let location: String
    let causeOfDeath: String?
    let comments: [Comment]

    static let samplePosts: [Post] = SampleData.shared.posts

    static func == (lhs: Post, rhs: Post) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}

extension Post {
    init(to dto: PostDTO) {
        let unknownUser = User(id: UUID(),
                               name: "unknown",
                               email: "",
                               userCreated: Date(),
                               avatar: nil,
                               friendIDs: [])
        
        self.init(id: dto.id,
                  user: unknownUser,
                  postedAt: dto.postedAt,
                  imageURL: dto.imageURL,
                  location: dto.location,
                  causeOfDeath: dto.causeOfDeath,
                  comments: [])
    }
}

struct PostDTO: Decodable {
    let id: UUID
    let postedAt: Date
    let imageURL: URL
    let location: String
    let causeOfDeath: String?
}

struct Comment: Hashable {
    let id: UUID
    let user: User
    let postID: UUID
    let postedAt: Date
    let message: String
    let replies: [Comment]

    static let sampleComments: [Comment] = SampleData.shared.comments

    static func == (lhs: Comment, rhs: Comment) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
