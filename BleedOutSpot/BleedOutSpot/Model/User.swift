//
//  User.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import Foundation

struct User: Hashable, Codable {
    let id: UUID
    let name: String
    let email: String
    let userCreated: Date
    let avatar: URL?
    let friendIDs: [UUID]

    static let sampleUsers: [User] = SampleData.shared.users

    static func == (lhs: User, rhs: User) -> Bool {
        return lhs.id == rhs.id
    }

    func hash(into hasher: inout Hasher) {
        hasher.combine(id)
    }
}
