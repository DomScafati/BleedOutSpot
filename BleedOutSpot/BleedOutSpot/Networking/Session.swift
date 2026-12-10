//
//  Sessiobn.swift
//  BleedOutSpot
//
//  Created by Dom S on 12/10/26.
//

import SwiftUI

@Observable
class Session {
    private(set) var currentUser: User?
    private let storageKey = "currentUser"

    init() {
        if let data = UserDefaults.standard.data(forKey: storageKey) {
            currentUser = try? JSONDecoder().decode(User.self, from: data)
        }
    }

    func logIn(name: String, email: String) {
        let user = User(id: UUID(), name: name, email: email,
                        userCreated: Date(), avatar: nil, friendIDs: [])
        currentUser = user
        UserDefaults.standard.set(try? JSONEncoder().encode(user), forKey: storageKey)
    }

    func logOut() {
        currentUser = nil
        UserDefaults.standard.removeObject(forKey: storageKey)
    }
}
