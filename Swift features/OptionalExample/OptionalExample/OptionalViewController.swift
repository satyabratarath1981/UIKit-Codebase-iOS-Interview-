//
//  OptionalViewController.swift
//  OptionalExample
//
//  Created by Satyabrata Rath on 11/01/25.
//

import UIKit

class OptionalViewController: UIViewController {
    
    // UI Elements
    let textField = UITextField()
    let resultLabel = UILabel()
    let implicitlyUnwrappedButton = UIButton(type: .system)
    let optionalBindingButton = UIButton(type: .system)
    let optionalChainingButton = UIButton(type: .system)
    let nilCoalescingButton = UIButton(type: .system)
    let forcedUnwrappingButton = UIButton(type: .system)
    
    // Implicitly Unwrapped Optional (Declared but not initialized)
    var implicitlyUnwrappedString: String!
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        view.backgroundColor = .white
        
        // Configure TextField
        textField.borderStyle = .roundedRect
        textField.placeholder = "Enter some text"
        textField.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(textField)
        
        // Configure Result Label
        resultLabel.text = "Result will appear here"
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0
        resultLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(resultLabel)
        
        // Configure Buttons
        setupButton(implicitlyUnwrappedButton, title: "Implicitly Unwrapped", action: #selector(handleImplicitlyUnwrapped))
        setupButton(optionalBindingButton, title: "Optional Binding", action: #selector(handleOptionalBinding))
        setupButton(optionalChainingButton, title: "Optional Chaining", action: #selector(handleOptionalChaining))
        setupButton(nilCoalescingButton, title: "Nil Coalescing", action: #selector(handleNilCoalescing))
        setupButton(forcedUnwrappingButton, title: "Forced Unwrapping", action: #selector(handleForcedUnwrapping))
        
        // Stack View for Buttons
        let stackView = UIStackView(arrangedSubviews: [
            implicitlyUnwrappedButton, optionalBindingButton,
            optionalChainingButton, nilCoalescingButton,
            forcedUnwrappingButton
        ])
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        // Layout Constraints
        NSLayoutConstraint.activate([
            textField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            textField.widthAnchor.constraint(equalToConstant: 250),
            
            resultLabel.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 20),
            resultLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            resultLabel.widthAnchor.constraint(equalToConstant: 300),
            
            stackView.topAnchor.constraint(equalTo: resultLabel.bottomAnchor, constant: 20),
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    func setupButton(_ button: UIButton, title: String, action: Selector) {
        button.setTitle(title, for: .normal)
        button.addTarget(self, action: action, for: .touchUpInside)
        button.translatesAutoresizingMaskIntoConstraints = false
    }
    
    // MARK: - Optional Handling Methods
    
    @objc func handleImplicitlyUnwrapped() {
        if let text = textField.text, !text.isEmpty {
            implicitlyUnwrappedString = text // Assign value
        }
        resultLabel.text = implicitlyUnwrappedString ?? "No value set"
    }
    
    @objc func handleOptionalBinding() {
        let optionalText: String? = textField.text
        if let unwrappedText = optionalText, !unwrappedText.isEmpty {
            resultLabel.text = "Optional Binding: \(unwrappedText)"
        } else {
            resultLabel.text = "Optional Binding: No value"
        }
    }
    
    @objc func handleOptionalChaining() {
        struct User {
            var name: String?
        }
        
        let user: User? = User(name: textField.text)
        let name = user?.name
        resultLabel.text = "Optional Chaining: \(name ?? "No name")"
    }
    
    @objc func handleNilCoalescing() {
        let text = textField.text ?? "Default Value"
        resultLabel.text = "Nil Coalescing: \(text)"
    }
    
    @objc func handleForcedUnwrapping() {
        let optionalText: String? = textField.text
        if optionalText != nil, !optionalText!.isEmpty {
            resultLabel.text = "Forced Unwrapping: \(optionalText!)"
        } else {
            showAlert(title: "Error", message: "Cannot force unwrap a nil value!")
        }
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}


