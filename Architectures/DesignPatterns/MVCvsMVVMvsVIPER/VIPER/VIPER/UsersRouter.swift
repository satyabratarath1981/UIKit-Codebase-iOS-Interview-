//
//  Untitled 4.swift
//  VIPER
//
//  Created by Satyabrata Rath on 05/08/25.
//

// Navigation and module creation (Router)

import UIKit

protocol UsersRouterProtocol {
    static func createModule() -> UIViewController
}

class UsersRouter: UsersRouterProtocol {
    static func createModule() -> UIViewController {
        let view = UsersViewController()
        let presenter = UsersPresenter()
        let interactor = UsersInteractor()
        let router = UsersRouter()

        view.presenter = presenter
        presenter.view = view
        presenter.interactor = interactor
        presenter.router = router
        interactor.presenter = presenter

        return view
    }
}
