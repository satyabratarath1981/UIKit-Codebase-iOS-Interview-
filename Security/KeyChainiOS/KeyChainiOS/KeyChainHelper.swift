//
//  KeyChainHelper.swift
//  KeyChainiOS
//
//  Created by Satyabrata Rath on 04/01/25.
//

import Foundation
import Security

class KeyChainHelper {
    static let shared = KeyChainHelper()
    
    private init() {}
    
    // Save Credentials
    func save(_ data: Data, service: String, account: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecValueData as String: data
        ]
        
        SecItemDelete(query as CFDictionary) // Remove old item if exists
        SecItemAdd(query as CFDictionary, nil)
    }
    
    // Retrieve Credentials
    func read(service: String, account: String) -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var dataTypeRef: AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &dataTypeRef)
        return (status == errSecSuccess) ? (dataTypeRef as? Data) : nil
    }
    
    // Delete Credentials
    func delete(service: String, account: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: account
        ]
        
        SecItemDelete(query as CFDictionary)
    }
}
