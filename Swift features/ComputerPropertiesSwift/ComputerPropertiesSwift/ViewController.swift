//
//  ViewController.swift
//  ComputerPropertiesSwift
//
//  Created by Satyabrata Rath on 25/02/25.
//

import UIKit

// Model with Computed Property
struct Person {
    var firstName: String
    var lastName: String
    
    var fullName: String {
        return "\(firstName) \(lastName)"
    }
}

class ViewController: UIViewController {
    private var person = Person(firstName: "John", lastName: "Doe")
    
    private let nameLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        return label
    }()
    
    private let firstNameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter First Name"
        textField.borderStyle = .roundedRect
        return textField
    }()
    
    private let lastNameTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter Last Name"
        textField.borderStyle = .roundedRect
        return textField
    }()
    
    private let updateButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Update Name", for: .normal)
        button.addTarget(self, action: #selector(updateName), for: .touchUpInside)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupUI()
        updateUI()
    }
    
    private func setupUI() {
        let stackView = UIStackView(arrangedSubviews: [firstNameTextField, lastNameTextField, updateButton, nameLabel])
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
    
    private func updateUI() {
        nameLabel.text = "Full Name: \(person.fullName)"
    }
    
    @objc private func updateName() {
        person.firstName = firstNameTextField.text ?? ""
        person.lastName = lastNameTextField.text ?? ""
        updateUI()
    }
}



