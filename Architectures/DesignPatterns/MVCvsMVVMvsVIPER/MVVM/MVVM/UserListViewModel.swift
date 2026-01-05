//
//  UserListViewModel.swift
//  MVVM
//
//  Created by Satyabrata Rath on 05/08/25.
//

import Foundation
import Combine

class UserListViewModel {
    @Published private(set) var users: [User] = []
    private var cancellables = Set<AnyCancellable>()

    func fetchUsers() {
        guard let url = URL(string: "https://jsonplaceholder.typicode.com/users") else { return }

        URLSession.shared.dataTaskPublisher(for: url)
            .map(\.data)
            .decode(type: [User].self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completion in
                switch completion {
                case .failure(let error):
                    print("Fetch error: \(error)")
                case .finished:
                    break
                }
            }, receiveValue: { [weak self] users in
                self?.users = users
            })
            .store(in: &cancellables)
    }

    func user(at index: Int) -> User {
        return users[index]
    }

    var numberOfUsers: Int {
        return users.count
    }
}
