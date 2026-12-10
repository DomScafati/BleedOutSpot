//
//  ProfileViewModel.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI

@Observable
class ProfileViewModel {
    let user: User

    init(user: User) {
        self.user = user
    }

    var posts: [Post] {
        Post.samplePosts.filter { $0.user == user }
    }
}
