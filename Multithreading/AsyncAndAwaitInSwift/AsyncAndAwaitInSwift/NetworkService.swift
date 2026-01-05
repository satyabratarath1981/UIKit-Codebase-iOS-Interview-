//
//  NetworkService.swift
//  AsyncAndAwaitInSwift
//
//  Created by Satyabrata Rath on 17/01/25.
//

import Foundation

class NetworkService {
    static func fetchUser(id: Int) async throws -> User {
        try await Task.sleep(nanoseconds: 1_000_000_000) // Simulating network delay
        return User(id: id, name: "User \(id)")
    }
}
