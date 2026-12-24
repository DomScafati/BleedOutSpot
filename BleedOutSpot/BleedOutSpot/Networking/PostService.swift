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

extension PostServiceError: LocalizedError {
    var errorDescription: String? {
        switch self {
        case .invalidUrl:
            "The server address is invalid."
        case .decodingFailed:
            "The server sent something the app couldn't read."
        case .invalidStatus(let code):
            "The server returned an error (\(code))."
        case .unknown:
            "Something went wrong."
        }
    }
}

protocol PostServiceable {
    func fetch(_ endpoint: String) async throws -> [PostDTO]
    func create(_ post: PostDTO, at endpoint: String) async throws
}

class PostService: PostServiceable {
    var baseUrl: String
    
    init(baseUrl: String = "http://localhost:8080") {
        self.baseUrl = baseUrl
    }
    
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
    
    func create(_ post: PostDTO, at endpoint: String) async throws {
        guard let url = URL(string: "\(baseUrl + endpoint)") else {
            throw PostServiceError.invalidUrl
        }
        
        let encoder = JSONEncoder()
        encoder.dateEncodingStrategy = .iso8601
        
        var request = URLRequest(url: url)
        request.httpMethod = "POST"
        request.setValue("application/json", forHTTPHeaderField: "Content-Type")
        request.httpBody = try encoder.encode(post)
        
        let (_, response) = try await URLSession.shared.data(for: request)
        
        guard let httpUrlResponse = response as? HTTPURLResponse,
              (200...299).contains(httpUrlResponse.statusCode) else {
            let badStatus = response as? HTTPURLResponse
            throw PostServiceError.invalidStatus(badStatus?.statusCode ?? 400)
        }
    }
}
