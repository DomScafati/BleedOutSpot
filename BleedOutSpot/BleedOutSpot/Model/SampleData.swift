//
//  SampleData.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import Foundation

// MARK: - Sample Data

// Users are built first, then each post with its comments, because posts and
// comments refer back to the users and posts they belong to.
struct SampleData {
    static let shared = SampleData()

    let users: [User]
    let posts: [Post]
    let comments: [Comment]

    private init() {
        let oliver = Self.makeUser(name: "Oliver Queen", email: "notGreenArrow@watchtower.net")
        let diana = Self.makeUser(name: "Diana Prince", email: "diana@watchtower.net")
        let clark = Self.makeUser(name: "Clark Kent", email: "clark@watchtower.net")

        let posts = [
            // Oliver's posts
            Self.makePost(by: oliver, hoursAgo: 2,
                          location: "Star City Park",
                          causeOfDeath: "Goose attack",
                          thread: [
                            Draft(diana, "You fight crime every night and a goose got you?", replies: [
                                Draft(oliver, "It was a very large goose.")
                            ]),
                            Draft(clark, "Do you need a ride to the hospital?")
                          ]),
            Self.makePost(by: oliver, hoursAgo: 26,
                          location: "Queen Industries Rooftop",
                          causeOfDeath: "Trick arrow misfire",
                          thread: [
                            Draft(clark, "Was it the boxing glove arrow again?", replies: [
                                Draft(oliver, "No comment."),
                                Draft(diana, "That means yes.")
                            ])
                          ]),
            Self.makePost(by: oliver, hoursAgo: 75,
                          location: "Big Belly Burger",
                          causeOfDeath: "Extra spicy chili",
                          thread: [
                            Draft(diana, "You were warned.")
                          ]),

            // Diana's posts
            Self.makePost(by: diana, hoursAgo: 5,
                          location: "Louvre Museum",
                          causeOfDeath: "Paper cut from an ancient scroll",
                          thread: [
                            Draft(oliver, "Gone too soon.", replies: [
                                Draft(diana, "I am over 5,000 years old.")
                            ]),
                            Draft(clark, "I hope the scroll is okay.")
                          ]),
            Self.makePost(by: diana, hoursAgo: 49,
                          location: "Themyscira Training Grounds",
                          causeOfDeath: "Sparring with an Amazon",
                          thread: [
                            Draft(oliver, "Can I come watch next time?", replies: [
                                Draft(diana, "No.")
                            ])
                          ]),
            Self.makePost(by: diana, hoursAgo: 120,
                          location: "Gateway City Coffee",
                          causeOfDeath: nil,
                          thread: [
                            Draft(clark, "What happened here?")
                          ]),

            // Clark's posts
            Self.makePost(by: clark, hoursAgo: 1,
                          location: "Daily Planet Break Room",
                          causeOfDeath: "Kryptonite paperweight",
                          thread: [
                            Draft(oliver, "Who keeps buying those?"),
                            Draft(diana, "Call me if it is still on your desk.", replies: [
                                Draft(clark, "Lois moved it. I'm fine now.")
                            ])
                          ]),
            Self.makePost(by: clark, hoursAgo: 30,
                          location: "Smallville Cornfield",
                          causeOfDeath: "Runaway tractor",
                          thread: [
                            Draft(diana, "How is the tractor?", replies: [
                                Draft(clark, "Pa says it's totaled.")
                            ])
                          ]),
            Self.makePost(by: clark, hoursAgo: 96,
                          location: "Metropolis Bridge",
                          causeOfDeath: nil,
                          thread: [
                            Draft(oliver, "Nice view, at least.")
                          ])
        ]

        self.users = [oliver, diana, clark]
        self.posts = posts
        self.comments = posts.flatMap { $0.comments }
    }

    private struct Draft {
        let user: User
        let message: String
        let replies: [Draft]

        init(_ user: User, _ message: String, replies: [Draft] = []) {
            self.user = user
            self.message = message
            self.replies = replies
        }

        func comment(onPost postID: UUID, postedAt: Date) -> Comment {
            Comment(id: UUID(),
                    user: user,
                    postID: postID,
                    postedAt: postedAt,
                    message: message,
                    replies: Self.comments(from: replies, onPost: postID, after: postedAt))
        }

        // Spaces comments five minutes apart, so replies come after their parent.
        static func comments(from drafts: [Draft], onPost postID: UUID, after start: Date) -> [Comment] {
            drafts.enumerated().map { index, draft in
                draft.comment(onPost: postID,
                              postedAt: start.addingTimeInterval(Double(index + 1) * 5 * 60))
            }
        }
    }

    private static func makeUser(name: String, email: String) -> User {
        User(id: UUID(),
             name: name,
             email: email,
             userCreated: Date(),
             avatar: URL(string: ""),
             friendIDs: [])
    }

    private static func makePost(by user: User,
                                 hoursAgo: Double,
                                 location: String,
                                 causeOfDeath: String?,
                                 thread: [Draft]) -> Post {
        let id = UUID()
        let postedAt = Date(timeIntervalSinceNow: -hoursAgo * 60 * 60)

        return Post(id: id,
                    user: user,
                    postedAt: postedAt,
                    imageURL: URL(fileURLWithPath: ""),
                    location: location,
                    causeOfDeath: causeOfDeath,
                    comments: Draft.comments(from: thread, onPost: id, after: postedAt))
    }
}
