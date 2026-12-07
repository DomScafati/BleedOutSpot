//
//  ProfileViewModel.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI

@Observable
class ProfileViewModel {
    // Sample user until there's a signed-in or selected user
    let user: User = User.sampleUsers[0]

    var posts: [Post] {
        Post.samplePosts.filter { $0.user == user }
    }
}
