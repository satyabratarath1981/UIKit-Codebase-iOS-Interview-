//
//  SwiftUIView.swift
//  KeyChainiOS
//
//  Created by Satyabrata Rath on 04/01/25.
//

import SwiftUI

struct SwiftUIView: View {
    @State private var username: String = ""
    @State private var password: String = ""
    @State private var cardNumber: String = ""
    @State private var encryptedCard: Data?
    @State private var decryptedCard: String = ""
    
    var body: some View {
        VStack(spacing: 20) {
            // Username & Password Fields
            TextField("Enter Username", text: $username)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            SecureField("Enter Password", text: $password)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            Button("Save Credentials") {
                let passwordData = password.data(using: .utf8)!
                KeyChainHelper.shared.save(passwordData, service: "com.myapp.auth", account: username)
            }
            
            Button("Retrieve Password") {
                if let data = KeyChainHelper.shared.read(service: "com.myapp.auth", account: username),
                   let retrievedPassword = String(data: data, encoding: .utf8) {
                    password = retrievedPassword
                }
            }
            
            Button("Delete Credentials") {
                KeyChainHelper.shared.delete(service: "com.myapp.auth", account: username)
            }
            
            Divider()
            
            // Credit Card Encryption
            TextField("Enter Credit Card", text: $cardNumber)
                .textFieldStyle(RoundedBorderTextFieldStyle())
            
            Button("Encrypt & Save Card") {
                let tag = "com.myapp.creditcard"
                SecureEnclaveHelper.shared.generateKeyPair(tag: tag)
                
                if let cardData = cardNumber.data(using: .utf8) {
                    encryptedCard = SecureEnclaveHelper.shared.encryptData(data: cardData, tag: tag)
                }
            }
            
            Button("Decrypt Card") {
                let tag = "com.myapp.creditcard"
                if let encryptedCard = encryptedCard,
                   let decryptedData = SecureEnclaveHelper.shared.decryptData(encryptedData: encryptedCard, tag: tag),
                   let decryptedString = String(data: decryptedData, encoding: .utf8) {
                    decryptedCard = decryptedString
                }
            }
            
            if !decryptedCard.isEmpty {
                Text("Decrypted Card: \(decryptedCard)")
                    .foregroundColor(.green)
            }
        }
        .padding()
    }
}


#Preview {
    SwiftUIView()
}
