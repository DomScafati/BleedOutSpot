//
//  AuthService.swift
//  BleedOutSpot
//
//  Created by Dom S on 1/2/27.
//

import Foundation

struct SignUpRequest: Encodable {
    let name: String
    let email: String
    let password: String
}

struct LoginRequest: Encodable {
    let email: String
    let password: String
}

struct UserDTO: Decodable {
    let id: UUID
    let name: String
    let email: String
}

struct LoginResponse: Decodable {
    let token: String      // the wristband
    let user: UserDTO      // who it belongs to
}

enum AuthError: Error {
    case invalidUrl
    case invalidResponse(Int)
    case decodingFailed
    case unknown
}

protocol AuthServicable {
    func signUp(_ request: SignUpRequest) async throws
    func logIn(_ request: LoginRequest) async throws -> LoginResponse
}

class AuthService: AuthServicable {
    var baseUrl = ""
    
    func signUp(_ request: SignUpRequest) async throws {
        _ = try await post(request, to: "/users")
    }
    
    func logIn(_ request: LoginRequest) async throws -> LoginResponse {
        let data = try await post(request, to: "/login")
        
        guard let result = try? JSONDecoder().decode(LoginResponse.self, from: data) else {
            throw AuthError.decodingFailed
        }
        
        return result
    }
    
    private func post(_ body: some Encodable, to endpoint: String) async throws -> Data {
         guard let url = URL(string: baseUrl + endpoint) else {
             throw AuthError.invalidUrl
         }

         var request = URLRequest(url: url)
         request.httpMethod = "POST"
         request.setValue("application/json", forHTTPHeaderField: "Content-Type")
         request.httpBody = try JSONEncoder().encode(body)

         let (data, response) = try await URLSession.shared.data(for: request)

         let status = (response as? HTTPURLResponse)?.statusCode ?? 0
         guard (200...299).contains(status) else {
             throw AuthError.invalidResponse(status)
         }
         return data
     }
}
