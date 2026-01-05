//
//  UsersViewController.swift
//  VIPER
//
//  Created by Satyabrata Rath on 05/08/25.
//

// Shows UI, receives UI events(View)

import UIKit

class UsersViewController: UIViewController {

    var presenter: UsersPresenter?
    private var users: [User] = []

    private let tableView = UITableView()

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Users (VIPER)"
        view.backgroundColor = .white
        setupTableView()
        presenter?.viewDidLoad()
    }

    private func setupTableView() {
        view.addSubview(tableView)
        tableView.frame = view.bounds
        tableView.dataSource = self
        tableView.register(UserTableViewCell.self, forCellReuseIdentifier: UserTableViewCell.identifier)
    }
}

extension UsersViewController: UITableViewDataSource {
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        return users.count
    }

    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: UserTableViewCell.identifier,
                                                       for: indexPath) as? UserTableViewCell else {
            return UITableViewCell()
        }

        cell.configure(with: users[indexPath.row])
        return cell
    }
}

extension UsersViewController: UsersViewProtocol {
    func showUsers(_ users: [User]) {
        self.users = users
        tableView.reloadData()
    }
}
