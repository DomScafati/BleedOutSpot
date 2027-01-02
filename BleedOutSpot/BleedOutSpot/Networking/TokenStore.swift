//
//  TokenStore.swift
//  BleedOutSpot
//
//  Created by Dom S on 1/2/27.
//

import Foundation
import Security

struct KeychainError: Error {
    let status: OSStatus
}

enum TokenStore {
    // The label the token is filed under
    private static let query: [CFString: Any] = [
        kSecClass: kSecClassGenericPassword,
        kSecAttrService: "BleedOutSpot",
        kSecAttrAccount: "authToken"
    ]

    static func save(_ token: String) throws {
        delete()   // adding fails if one is already there

        var item = query
        item[kSecValueData] = Data(token.utf8)

        let status = SecItemAdd(item as CFDictionary, nil)
        guard status == errSecSuccess else { throw KeychainError(status: status) }
    }

    static func read() -> String? {
        var search = query
        search[kSecReturnData] = true

        var result: CFTypeRef?
        guard SecItemCopyMatching(search as CFDictionary, &result) == errSecSuccess,
              let data = result as? Data else { return nil }
        return String(data: data, encoding: .utf8)
    }

    static func delete() {
        SecItemDelete(query as CFDictionary)
    }
}
