//
//  ViewController.swift
//  ClosuresExample
//
//  Created by Satyabrata Rath on 07/02/25.
//

import UIKit

class ClosureDemoViewController: UIViewController {
    // UI Elements
    private let animateButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Animate Box", for: .normal)
        button.backgroundColor = .systemBlue
        button.tintColor = .white
        button.layer.cornerRadius = 8
        return button
    }()

    private let filterButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Filter Numbers", for: .normal)
        button.backgroundColor = .systemGreen
        button.tintColor = .white
        button.layer.cornerRadius = 8
        return button
    }()

    private let autoclosureButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("AutoClosure Example", for: .normal)
        button.backgroundColor = .systemOrange
        button.tintColor = .white
        button.layer.cornerRadius = 8
        return button
    }()

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.text = "Result: "
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()

    private let colorBox: UIView = {
        let view = UIView()
        view.backgroundColor = .systemRed
        view.layer.cornerRadius = 8
        return view
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupLayout()

        // Completion handler example
        animateButton.addTarget(self, action: #selector(animateBox), for: .touchUpInside)

        // Closure capturing value example
        filterButton.addTarget(self, action: #selector(filterNumbers), for: .touchUpInside)

        // Autoclosure example
        autoclosureButton.addTarget(self, action: #selector(demonstrateAutoclosure), for: .touchUpInside)
    }

    private func setupLayout() {
        [animateButton, filterButton, autoclosureButton, resultLabel, colorBox].forEach { element in
            element.translatesAutoresizingMaskIntoConstraints = false
            view.addSubview(element)
        }

        NSLayoutConstraint.activate([
            animateButton.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 40),
            animateButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            animateButton.widthAnchor.constraint(equalToConstant: 200),
            animateButton.heightAnchor.constraint(equalToConstant: 50),

            filterButton.topAnchor.constraint(equalTo: animateButton.bottomAnchor, constant: 20),
            filterButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            filterButton.widthAnchor.constraint(equalToConstant: 200),
            filterButton.heightAnchor.constraint(equalToConstant: 50),

            autoclosureButton.topAnchor.constraint(equalTo: filterButton.bottomAnchor, constant: 20),
            autoclosureButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            autoclosureButton.widthAnchor.constraint(equalToConstant: 200),
            autoclosureButton.heightAnchor.constraint(equalToConstant: 50),

            resultLabel.topAnchor.constraint(equalTo: autoclosureButton.bottomAnchor, constant: 20),
            resultLabel.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            resultLabel.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),

            colorBox.bottomAnchor.constraint(equalTo: view.safeAreaLayoutGuide.bottomAnchor, constant: -40),
            colorBox.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            colorBox.widthAnchor.constraint(equalToConstant: 100),
            colorBox.heightAnchor.constraint(equalToConstant: 100)
        ])
    }

    // Example 1: Completion Handler
    @objc private func animateBox() {
        UIView.animate(withDuration: 1.0, animations: {
            self.colorBox.backgroundColor = .systemPurple
            self.colorBox.transform = CGAffineTransform(scaleX: 1.5, y: 1.5)
        }, completion: { _ in
            UIView.animate(withDuration: 0.5) {
                self.colorBox.transform = .identity
                self.colorBox.backgroundColor = .systemRed
            }
        })
    }

    // Example 2: Capturing Values and Filtering
    @objc private func filterNumbers() {
        let numbers = [1, 2, 3, 4, 5, 6, 7, 8, 9, 10]
        let filterClosure: (Int) -> Bool = { number in
            return number % 2 == 0
        }

        let evenNumbers = numbers.filter(filterClosure)
        resultLabel.text = "Result: Even Numbers - \(evenNumbers)"
    }

    // Example 3: Autoclosure
    @objc private func demonstrateAutoclosure() {
        func evaluate(_ expression: @autoclosure () -> String) {
            resultLabel.text = "Autoclosure Result: \(expression())"
        }

        let message = "Hello from Autoclosure!"
        evaluate(message)
    }
}

