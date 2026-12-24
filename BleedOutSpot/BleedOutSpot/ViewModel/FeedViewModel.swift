//
//  FeedViewModel.swift
//  BleedOutSpot
//
//  Created by Dom S on 11/26/26.
//

import SwiftUI

@Observable
class FeedViewModel {
    var allPosts: [Post] = []
    var errorMessage: String?
    
    private let service: PostServiceable
    
    init(service: PostServiceable) {
        self.service = service
    }
    
    func loadPosts() async {
        let endpoint = "/posts"
        do {
            let dtos = try await service.fetch(endpoint)
            allPosts = dtos.map { Post(dto: $0) }
        } catch {
            errorMessage = "Couldn't load posts. \(error.localizedDescription)"
        }
    }
    
    func save(_ post: Post) async {
        allPosts.insert(post, at: 0)
        let dto = PostDTO(post: post)
        let endpoint = "/posts"
        
        do {
            try await service.create(dto, at: endpoint)
        } catch {
            errorMessage = "Couldn't save your post. \(error.localizedDescription)"
        }
    }
}
