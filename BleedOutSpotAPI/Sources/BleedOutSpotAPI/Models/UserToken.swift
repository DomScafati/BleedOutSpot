//
//  UserToken.swift
//  BleedOutSpotAPI
//
//  Created by Dom S on 12/31/26.
//

import Foundation
import Fluent

final class UserToken: Model, @unchecked Sendable {
    static let schema = "user_tokens"

    @ID(key: .id)
    var id: UUID?

    @Field(key: "value")
    var value: String

    @Parent(key: "user_id")
    var user: User

    init() {}

    init(id: UUID? = nil, value: String, userID: UUID) {
        self.id = id
        self.value = value
        self.$user.id = userID
    }
}
