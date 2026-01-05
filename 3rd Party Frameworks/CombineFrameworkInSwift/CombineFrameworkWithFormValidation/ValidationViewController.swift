//
//  ViewController.swift
//  CombineFrameworkWithFormValidation
//
//  Created by Satyabrata Rath on 17/01/25.
//

import UIKit
import Combine

class ValidationViewController: UIViewController {
    private var cancellables = Set<AnyCancellable>()
    
    private let emailField = UITextField()
    private let statusLabel = UILabel()
    
    private let emailSubject = CurrentValueSubject<String, Never>("")

    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
        setupBindings()
    }

    private func setupUI() {
        view.backgroundColor = .white
        
        emailField.borderStyle = .roundedRect
        emailField.placeholder = "Enter email"
        
        statusLabel.text = "Invalid email"
        statusLabel.textColor = .red
        
        let stack = UIStackView(arrangedSubviews: [emailField, statusLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false

        view.addSubview(stack)

        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8)
        ])
    }

    private func setupBindings() {
        NotificationCenter.default.publisher(for: UITextField.textDidChangeNotification, object: emailField)
            .compactMap { ($0.object as? UITextField)?.text }
            .sink { [weak self] text in
                self?.emailSubject.send(text)
            }
            .store(in: &cancellables)

        emailSubject
            .map { self.isValidEmail($0) ? "Valid email ✅" : "Invalid email ❌" }
            .assign(to: \.text, on: statusLabel)
            .store(in: &cancellables)
    }

    private func isValidEmail(_ email: String) -> Bool {
        let regex = "[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\\.[A-Za-z]{2,64}"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: email)
    }
}
