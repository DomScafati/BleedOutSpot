//
//  PostController.swift
//  BleedOutSpotAPI
//
//  Created by Dom S on 12/15/26.
//
import Fluent
import Vapor

struct PostController: RouteCollection {
    func boot(routes: any RoutesBuilder) throws {
        
        let posts = routes.grouped("posts")
        
        posts.get(use: self.index)
        posts.post(use: self.create)
    }
    
    @Sendable
    func index(req: Request) async throws -> [PostDTO] {
        return try await Post.query(on: req.db)
            .sort(\.$postedAt, .descending)
            .all()
            .map { PostDTO(post: $0) }
    }
    
    @Sendable
    func create(req: Request) async throws -> PostDTO {
        let post = try req.content.decode(PostDTO.self).toModel()
        try await post.save(on: req.db)
        return PostDTO(post: post)
    }
}
