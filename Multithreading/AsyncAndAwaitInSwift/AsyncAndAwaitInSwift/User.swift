//
//  User.swift
//  AsyncAndAwaitInSwift
//
//  Created by Satyabrata Rath on 17/01/25.
//

import Foundation

struct User: Identifiable, Codable {
    let id: Int
    let name: String
}

actor UserManager {
    private var users: [User] = []

    func addUser(_ user: User) {
        users.append(user)
    }

    func getUsers() -> [User] {
        return users
    }
}
