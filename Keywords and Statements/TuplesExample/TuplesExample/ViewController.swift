//
//  ViewController.swift
//  TuplesExample
//
//  Created by Satyabrata Rath on 06/01/25.
//

import UIKit

//How It Works
//    1.    The user enters First Name, Last Name, and Age.
//    2.    When they tap “Show Details”, the app:
//    •    Stores the values in a tuple (first: String, last: String, age: Int).
//    •    Displays the full name and age in the label.
//    •    Validates that age is a valid number.

class ViewController: UIViewController {
    
    // UI Elements
    let firstNameTextField = UITextField()
    let lastNameTextField = UITextField()
    let ageTextField = UITextField()
    let submitButton = UIButton(type: .system)
    let resultLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }

    func setupUI() {
        view.backgroundColor = .white
        
        // Configure text fields
        firstNameTextField.placeholder = "Enter First Name"
        lastNameTextField.placeholder = "Enter Last Name"
        ageTextField.placeholder = "Enter Age"
        
        firstNameTextField.borderStyle = .roundedRect
        lastNameTextField.borderStyle = .roundedRect
        ageTextField.borderStyle = .roundedRect
        ageTextField.keyboardType = .numberPad  // Numeric input for age
        
        // Configure button
        submitButton.setTitle("Show Details", for: .normal)
        submitButton.addTarget(self, action: #selector(showDetails), for: .touchUpInside)

        // Configure label
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 2
        resultLabel.font = UIFont.systemFont(ofSize: 18, weight: .bold)
        
        // Layout
        let stackView = UIStackView(arrangedSubviews: [firstNameTextField, lastNameTextField, ageTextField, submitButton, resultLabel])
        stackView.axis = .vertical
        stackView.spacing = 16
        stackView.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stackView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }

    @objc func showDetails() {
        let firstName = firstNameTextField.text ?? ""
        let lastName = lastNameTextField.text ?? ""
        let ageText = ageTextField.text ?? ""
        
        guard let age = Int(ageText), age > 0 else {
            resultLabel.text = "Please enter a valid age."
            return
        }

        // Using a tuple to store user details
        let userDetails: (first: String, last: String, age: Int) = (firstName, lastName, age)
        
        resultLabel.text = "Name: \(userDetails.first) \(userDetails.last)\nAge: \(userDetails.age)"
    }
}
