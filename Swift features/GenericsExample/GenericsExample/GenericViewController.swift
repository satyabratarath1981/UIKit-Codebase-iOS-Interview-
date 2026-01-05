//
//  ViewController.swift
//  GenericsExample
//
//  Created by Satyabrata Rath on 07/02/25.
//

import UIKit

// Generic Data Manager to Store and Retrieve Different Types of Data
class DataManager<T> {
    private var items: [T] = []

    func addItem(_ item: T) {
        items.append(item)
    }

    func getItem(at index: Int) -> T? {
        guard index >= 0 && index < items.count else { return nil }
        return items[index]
    }

    func getAllItems() -> [T] {
        return items
    }
}


// ViewController to Demonstrate the Generic DataManager
class GenericViewController: UIViewController {

    private let stringManager = DataManager<String>()
    private let intManager = DataManager<Int>()

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()

    private let addButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Add String & Int", for: .normal)
        button.addTarget(self, action: #selector(addData), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    private let displayButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Display Data", for: .normal)
        button.addTarget(self, action: #selector(displayData), for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }

    private func setupUI() {
        view.addSubview(resultLabel)
        view.addSubview(addButton)
        view.addSubview(displayButton)

        NSLayoutConstraint.activate([
            resultLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            resultLabel.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -100),
            resultLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            resultLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            addButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            addButton.topAnchor.constraint(equalTo: resultLabel.bottomAnchor, constant: 20),

            displayButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            displayButton.topAnchor.constraint(equalTo: addButton.bottomAnchor, constant: 20)
        ])
    }

    @objc private func addData() {
        let randomString = "Item #\(Int.random(in: 1...100))"
        let randomInt = Int.random(in: 1...100)
        
        stringManager.addItem(randomString)
        intManager.addItem(randomInt)

        resultLabel.text = "Added: \(randomString) and \(randomInt)"
    }

    @objc private func displayData() {
        let allStrings = stringManager.getAllItems().joined(separator: ", ")
        let allInts = intManager.getAllItems().map { String($0) }.joined(separator: ", ")

        resultLabel.text = "Strings: [\(allStrings)]\nInts: [\(allInts)]"
    }
}

