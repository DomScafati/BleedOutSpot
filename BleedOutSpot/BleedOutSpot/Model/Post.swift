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
    init(dto: PostDTO) {
        let unknownUser = User(id: UUID(),
                               name: dto.authorName,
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

struct PostDTO: Codable {
    let id: UUID
    let postedAt: Date
    let imageURL: URL
    let location: String
    let authorName: String
    let causeOfDeath: String?
}

extension PostDTO {
    init(post: Post) {
        self.init(id: post.id,
                  postedAt: post.postedAt,
                  imageURL: post.imageURL,
                  location: post.location,
                  authorName: post.user.name,
                  causeOfDeath: post.causeOfDeath)
    }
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
