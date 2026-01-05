//
//  ViewController.swift
//  CombineFrameworkWithURLSession
//
//  Created by Satyabrata Rath on 17/01/25.
//

import UIKit
import Combine

class APIViewController: UIViewController {
    private var cancellables = Set<AnyCancellable>()
    private let label = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        fetchData()
    }

    private func setupUI() {
        view.backgroundColor = .white
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(label)

        NSLayoutConstraint.activate([
            label.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            label.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            label.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8)
        ])
    }

    private func fetchData() {
        let url = URL(string: "https://jsonplaceholder.typicode.com/todos/1")!
        
        URLSession.shared.dataTaskPublisher(for: url)
            .map { $0.data }
            .decode(type: Todo.self, decoder: JSONDecoder())
            .receive(on: DispatchQueue.main)
            .sink(receiveCompletion: { completion in
                if case .failure(let error) = completion {
                    self.label.text = "Error: \(error.localizedDescription)"
                }
            }, receiveValue: { todo in
                self.label.text = "Todo: \(todo.title)"
            })
            .store(in: &cancellables)
    }
}

struct Todo: Codable {
    let title: String
}

