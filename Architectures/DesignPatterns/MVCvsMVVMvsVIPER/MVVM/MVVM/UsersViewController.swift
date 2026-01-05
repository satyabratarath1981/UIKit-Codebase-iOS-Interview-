//
//  Untitled.swift
//  MVVM
//
//  Created by Satyabrata Rath on 05/08/25.
//

import UIKit
import Combine

class UsersViewController: UIViewController {

    private let tableView = UITableView()
    private let viewModel = UserListViewModel()
    private var cancellables = Set<AnyCancellable>()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Users (MVVM + Combine)"
        view.backgroundColor = .white

        setupTableView()
        bindViewModel()
        viewModel.fetchUsers()
    }

    private func setupTableView() {
        view.addSubview(tableView)
        tableView.frame = view.bounds
        tableView.register(UserTableViewCell.self, forCellReuseIdentifier: UserTableViewCell.identifier)
        tableView.dataSource = self
    }

    private func bindViewModel() {
        viewModel.$users
            .receive(on: RunLoop.main)
            .sink { [weak self] _ in
                self?.tableView.reloadData()
            }
            .store(in: &cancellables)
    }
}

extension UsersViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return viewModel.numberOfUsers
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {

        guard let cell = tableView.dequeueReusableCell(withIdentifier: UserTableViewCell.identifier,
                                                       for: indexPath) as? UserTableViewCell else {
            return UITableViewCell()
        }

        let user = viewModel.user(at: indexPath.row)
        cell.configure(with: user)
        return cell
    }
}
