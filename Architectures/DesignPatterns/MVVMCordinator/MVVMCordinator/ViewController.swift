//
//  ViewController.swift
//  MVVMCordinator
//
//  Created by Satyabrata Rath on 06/09/25.
//

import UIKit

// MARK: - Coordinator Protocol
// Step 1: Define a protocol that all coordinators must follow.
protocol Coordinator {
    var navigationController: UINavigationController { get set }
    func start() // Entry point for each coordinator
}

// MARK: - MainCoordinator
// Step 2: Main coordinator handles the main app flow/navigation.
class MainCoordinator: Coordinator {
    var navigationController: UINavigationController

    // Step 2.1: Coordinator is initialized with a navigation controller.
    init(navigationController: UINavigationController) {
        self.navigationController = navigationController
    }

    // Step 2.2: Start method → show the first screen (Home)
    func start() {
        // Create HomeViewModel
        let viewModel = HomeViewModel()
        // Create HomeViewController and inject ViewModel
        let vc = ViewController(viewModel: viewModel)
        // Let the ViewModel talk back to Coordinator
        viewModel.coordinator = self
        // Push Home screen
        navigationController.pushViewController(vc, animated: false)
    }

    // Step 2.3: Handle navigation to the details screen
    func showDetails(for item: String) {
        // Create DetailViewModel with item data
        let viewModel = DetailViewModel(item: item)
        // Create DetailViewController with ViewModel
        let vc = DetailViewController(viewModel: viewModel)
        // Push Detail screen
        navigationController.pushViewController(vc, animated: true)
    }
}

// MARK: - HomeViewModel
// Step 3: ViewModel for Home screen (business logic only).
class HomeViewModel {
    // Step 3.1: Coordinator reference for navigation
    weak var coordinator: MainCoordinator?

    // Step 3.2: Called when user taps on item
    func didTapItem(_ item: String) {
        // Ask coordinator to navigate
        coordinator?.showDetails(for: item)
    }
}

// MARK: - HomeViewController (View)
// Step 4: Home screen UI (View part of MVVM).
class ViewController: UIViewController {
    private let viewModel: HomeViewModel

    // Step 4.1: Inject ViewModel into View
    init(viewModel: HomeViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Home"
        view.backgroundColor = .white

        // Step 4.2: Create button
        let button = UIButton(type: .system)
        button.setTitle("Go to Details", for: .normal)
        button.frame = CGRect(x: 100, y: 200, width: 200, height: 50)

        // Step 4.3: Hook button tap → call goToDetails()
        button.addTarget(self, action: #selector(goToDetails), for: .touchUpInside)

        view.addSubview(button)
    }

    // Step 4.4: Button action → ask ViewModel to handle event
    @objc func goToDetails() {
        viewModel.didTapItem("Sample Item from Home")
    }
}

// MARK: - DetailViewModel
// Step 5: ViewModel for Detail screen.
class DetailViewModel {
    let item: String

    // Step 5.1: Initialize with item from Home
    init(item: String) {
        self.item = item
    }
}

// MARK: - DetailViewController (View)
// Step 6: Detail screen UI.
class DetailViewController: UIViewController {
    private let viewModel: DetailViewModel

    // Step 6.1: Inject ViewModel into View
    init(viewModel: DetailViewModel) {
        self.viewModel = viewModel
        super.init(nibName: nil, bundle: nil)
    }

    required init?(coder: NSCoder) { fatalError() }

    override func viewDidLoad() {
        super.viewDidLoad()
        title = "Detail"
        view.backgroundColor = .lightGray

        // Step 6.2: Show item from ViewModel
        let label = UILabel()
        label.text = "Detail for: \(viewModel.item)"
        label.textAlignment = .center
        label.frame = CGRect(x: 50, y: 200, width: 300, height: 40)
        view.addSubview(label)
    }
}


