//
//  PostService.swift
//  BleedOutSpot
//
//  Created by Dom S on 12/16/26.
//

import Foundation

enum PostServiceError: Error {
    case invalidUrl
    case decodingFailed
    case invalidStatus(Int)
    case unknown
}

protocol PostServiceable {
    func fetch(_ endpoint: String) async throws -> [PostDTO]
}

class PostService: PostServiceable {
    var baseUrl: String
    
    func fetch(_ endpoint: String) async throws -> [PostDTO]{
        guard let url = URL(string: "\(baseUrl)\(endpoint)") else {
            throw PostServiceError.invalidUrl
        }
        
        let (data, response) = try await URLSession.shared.data(from: url)
        
        guard let httpResponse = response as? HTTPURLResponse,
              (200...299).contains(httpResponse.statusCode) else {
            let badResponse = response as? HTTPURLResponse
            throw PostServiceError.invalidStatus(badResponse?.statusCode ?? 400)
        }
        
        let decoder = JSONDecoder()
        decoder.dateDecodingStrategy = .iso8601
        
        guard let result = try? decoder.decode([PostDTO].self, from: data) else {
            throw PostServiceError.decodingFailed
        }
        
        return result
    }
    
    init(baseUrl: String = "http://localhost:8080") {
        self.baseUrl = baseUrl
    }
}
