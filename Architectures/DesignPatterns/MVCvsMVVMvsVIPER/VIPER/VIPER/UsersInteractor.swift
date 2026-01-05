//
//  Untitled 2.swift
//  VIPER
//
//  Created by Satyabrata Rath on 05/08/25.
//

// Business logic (fetching users) (Interactor)

import Foundation

protocol UsersInteractorProtocol {
    func fetchUsers()
}

class UsersInteractor: UsersInteractorProtocol {
    var presenter: UsersPresenterProtocol?

    func fetchUsers() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else { return }

        URLSession.shared.dataTask(with: url) { data, response, error in
            guard let data = data, error == nil else {
                print("Error: \(error?.localizedDescription ?? "Unknown")")
                return
            }

            do {
                let users = try JSONDecoder().decode([User].self, from: data)
                DispatchQueue.main.async {
                    self.presenter?.didFetchUsers(users)
                }
            } catch {
                print("Decoding error: \(error)")
            }
        }.resume()
    }
}
