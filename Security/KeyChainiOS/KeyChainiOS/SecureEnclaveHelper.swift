//
//  CreateSecureEnclave.swift
//  KeyChainiOS
//
//  Created by Satyabrata Rath on 04/01/25.
//

import Foundation

class SecureEnclaveHelper {
    
    static let shared = SecureEnclaveHelper()
    
    func generateKeyPair(tag: String) {
        let attributes: [String: Any] = [
            kSecAttrKeyType as String: kSecAttrKeyTypeECSECPrimeRandom,
            kSecAttrKeySizeInBits as String: 256,
            kSecAttrTokenID as String: kSecAttrTokenIDSecureEnclave,
            kSecAttrApplicationTag as String: tag.data(using: .utf8)!
        ]
        
        var error: Unmanaged<CFError>?
        if let _ = SecKeyCreateRandomKey(attributes as CFDictionary, &error) {
            print("Secure Enclave Key Created")
        } else {
            print("Error generating key \(error!.takeRetainedValue())")
        }
    }
        
    func encryptData(data: Data, tag: String) -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassKey,
            kSecAttrApplicationTag as String: tag.data(using: .utf8)!,
            kSecReturnRef as String: true
        ]
        
        var keyRef : AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &keyRef)
        
        guard status == errSecSuccess, let publicKey = keyRef as! SecKey? else {
            print("Failed to get public key")
            return nil
        }
        
        var error: Unmanaged<CFError>?
        let encryptedData = SecKeyCreateEncryptedData(publicKey, .eciesEncryptionCofactorX963SHA1AESGCM, data as CFData, &error)
        
        return encryptedData as Data?
    }
    
    func decryptData(encryptedData: Data, tag: String) -> Data? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassKey,
            kSecAttrApplicationTag as String: tag.data(using: .utf8)!,
            kSecReturnRef as String: true
        ]
        
        var keyRef : AnyObject?
        let status = SecItemCopyMatching(query as CFDictionary, &keyRef)
        
        guard status == errSecSuccess, let privateKey = keyRef as! SecKey? else {
            print("Failed to get public key")
            return nil
        }
        
        var error: Unmanaged<CFError>?
        let decryptedData = SecKeyCreateDecryptedData(privateKey, .eciesEncryptionStandardX963SHA256AESGCM, encryptedData as CFData, &error)

        return decryptedData as Data?
    }
}
