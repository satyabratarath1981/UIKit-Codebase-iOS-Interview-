//
//  Untitled 3.swift
//  VIPER
//
//  Created by Satyabrata Rath on 05/08/25.
//

// Coordinates between Interactor and View (Presenter)

import Foundation

protocol UsersPresenterProtocol: AnyObject {
    func didFetchUsers(_ users: [User])
}

protocol UsersViewProtocol: AnyObject {
    func showUsers(_ users: [User])
}

class UsersPresenter: UsersPresenterProtocol {
    weak var view: UsersViewProtocol?
    var interactor: UsersInteractorProtocol?
    var router: UsersRouterProtocol?

    func didFetchUsers(_ users: [User]) {
        view?.showUsers(users)
    }

    func viewDidLoad() {
        interactor?.fetchUsers()
    }
}
