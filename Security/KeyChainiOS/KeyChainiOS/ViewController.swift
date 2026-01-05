//
//  ViewController.swift
//  KeyChainiOS
//
//  Created by Satyabrata Rath on 04/01/25.
//

import UIKit
import LocalAuthentication

class ViewController: UIViewController {
    
    let usernameTextField = UITextField()
    let passwordTextField = UITextField()
    let cardNumberTextField = UITextField()
    let resultLabel = UILabel()
    
    var encryptedCardData: Data?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        view.backgroundColor = .white
        
        let stackView = UIStackView(arrangedSubviews: [
            createTextField(usernameTextField, placeholder: "Enter Username"),
            createTextField(passwordTextField, placeholder: "Enter Password"),
            createButton(title: "Save Credentials", action: #selector(saveCredentials)),
            createButton(title: "Retrieve Credentials", action: #selector(retrieveCredentials)),
            createButton(title: "Delete Credentials", action: #selector(deleteCredentials)),
            createTextField(cardNumberTextField, placeholder: "Enter Credit Card"),
            createButton(title: "Encrypt & Save Card", action: #selector(encryptCard)),
            createButton(title: "Decrypt Card", action: #selector(decryptCard)),
            resultLabel
        ])
        
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8)
        ])
    }
    func createTextField(_ textField: UITextField, placeholder: String) -> UITextField {
        textField.placeholder = placeholder
        textField.borderStyle = .roundedRect
        return textField
    }
    
    func createButton(title: String, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.setTitle(title, for: .normal)
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }
    
    @objc func saveCredentials() {
            guard let username = usernameTextField.text,
                  let password = passwordTextField.text,
                  let passwordData = password.data(using: .utf8) else { return }
            
        KeyChainHelper.shared.save(passwordData, service: "com.myapp.auth", account: username)
        }

        @objc func retrieveCredentials() {
            authenticateWithFaceID { success in
                if success, let username = self.usernameTextField.text,
                   let data = KeyChainHelper.shared.read(service: "com.myapp.auth", account: username),
                   let retrievedPassword = String(data: data, encoding: .utf8) {
                    DispatchQueue.main.async {
                        self.resultLabel.text = "Password: \(retrievedPassword)"
                    }
                }
            }
        }

        @objc func deleteCredentials() {
            if let username = usernameTextField.text {
                KeyChainHelper.shared.delete(service: "com.myapp.auth", account: username)
            }
        }

        @objc func encryptCard() {
            let tag = "com.myapp.creditcard"
            SecureEnclaveHelper.shared.generateKeyPair(tag: tag)
            
            if let cardData = cardNumberTextField.text?.data(using: .utf8) {
                encryptedCardData = SecureEnclaveHelper.shared.encryptData(data: cardData, tag: tag)
            }
        }

        @objc func decryptCard() {
            let tag = "com.myapp.creditcard"
            if let encryptedData = encryptedCardData,
               let decryptedData = SecureEnclaveHelper.shared.decryptData(encryptedData: encryptedData, tag: tag),
               let decryptedString = String(data: decryptedData, encoding: .utf8) {
                resultLabel.text = "Decrypted Card: \(decryptedString)"
            }
        }

        func authenticateWithFaceID(completion: @escaping (Bool) -> Void) {
            let context = LAContext()
            context.evaluatePolicy(.deviceOwnerAuthenticationWithBiometrics, localizedReason: "Authenticate") { success, _ in
                DispatchQueue.main.async {
                    completion(success)
                }
            }
        }
}

