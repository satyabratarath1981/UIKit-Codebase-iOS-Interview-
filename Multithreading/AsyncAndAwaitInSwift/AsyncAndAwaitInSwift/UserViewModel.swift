//
//  UserViewModel.swift
//  AsyncAndAwaitInSwift
//
//  Created by Satyabrata Rath on 17/01/25.
//

import Foundation

@MainActor
class UserViewModel: ObservableObject {
    @Published var users: [User] = []
    private let userManager = UserManager()

    func fetchUsers() {
        Task {
            await loadUsers()
        }
    }

    private func loadUsers() async {
        await withTaskGroup(of: User?.self) { group in
            for i in 1...5 {
                group.addTask {
                    try? await NetworkService.fetchUser(id: i)
                }
            }
            
            for await user in group {
                if let user = user {
                    await userManager.addUser(user)
                }
            }

            users = await userManager.getUsers()
        }
    }
}
