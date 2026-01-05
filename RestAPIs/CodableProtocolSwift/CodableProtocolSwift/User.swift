//
//  User.swift
//  CodableProtocolSwift
//
//  Created by Satyabrata Rath on 15/12/24.
//

import Foundation

struct User: Codable, Identifiable {
    let id: Int
    let name: String
    let username: String
    let email: String
}
