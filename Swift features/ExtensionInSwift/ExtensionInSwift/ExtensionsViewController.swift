//
//  ViewController.swift
//  ExtensionInSwift
//
//  Created by Satyabrata Rath on 19/01/25.
//

import UIKit

class ExtensionsViewController: UIViewController {

    // MARK: - UI Elements
    private let titleLabel: UILabel = {
        let label = UILabel()
        label.text = "Hello, UIKit!"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textColor = .appPrimaryColor
        return label
    }()

    private let capitalizeButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Capitalize Text", for: .normal)
        button.styleAsPrimaryButton()
        return button
    }()

    private let inputTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter a number or date"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .default
        return textField
    }()

    private let formatButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Format Input", for: .normal)
        button.styleAsPrimaryButton()
        return button
    }()

    private let resultLabel: UILabel = {
        let label = UILabel()
        label.text = "Result will appear here"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 18, weight: .medium)
        label.textColor = .darkGray
        label.numberOfLines = 0
        return label
    }()

    // MARK: - View Lifecycle
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupLayout()
        setupActions()
    }

    private func setupLayout() {
        let stackView = UIStackView(arrangedSubviews: [titleLabel, capitalizeButton, inputTextField, formatButton, resultLabel])
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)

        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 16),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -16),
        ])
    }

    private func setupActions() {
        capitalizeButton.addTarget(self, action: #selector(capitalizeText), for: .touchUpInside)
        formatButton.addTarget(self, action: #selector(formatInput), for: .touchUpInside)
    }

    @objc private func capitalizeText() {
        titleLabel.text = titleLabel.text?.capitalizedString()
    }

    @objc private func formatInput() {
        guard let input = inputTextField.text else { return }
        if let number = Double(input) {
            resultLabel.text = "Formatted Number: \(number.formatAsCurrency())"
        } else if let date = input.toDate() {
            resultLabel.text = "Formatted Date: \(date.formatToShortDate())"
        } else {
            resultLabel.text = "Invalid Input"
        }
    }
}

