//
//  ViewController.swift
//  KeyChainiOSSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit
import Security

class KeychainManager {
    static let service = "com.example.keychainDemo"
    
    static func save(key: String, value: String) {
        let data = value.data(using: .utf8)!
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecValueData as String: data
        ]
        SecItemDelete(query as CFDictionary) // Ensure no duplicates
        SecItemAdd(query as CFDictionary, nil)
    }
    
    static func retrieve(key: String) -> String? {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key,
            kSecReturnData as String: true,
            kSecMatchLimit as String: kSecMatchLimitOne
        ]
        
        var item: AnyObject?
        if SecItemCopyMatching(query as CFDictionary, &item) == errSecSuccess,
           let data = item as? Data {
            return String(data: data, encoding: .utf8)
        }
        return nil
    }
    
    static func delete(key: String) {
        let query: [String: Any] = [
            kSecClass as String: kSecClassGenericPassword,
            kSecAttrService as String: service,
            kSecAttrAccount as String: key
        ]
        SecItemDelete(query as CFDictionary)
    }
}

class ViewController: UIViewController {
    let key = "userPassword"
    
    let textField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter password"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        return textField
    }()
    
    let saveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Save", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    let retrieveButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Retrieve", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    let deleteButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Delete", for: .normal)
        button.translatesAutoresizingMaskIntoConstraints = false
        return button
    }()
    
    let resultLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.translatesAutoresizingMaskIntoConstraints = false
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        saveButton.addTarget(self, action: #selector(saveData), for: .touchUpInside)
        retrieveButton.addTarget(self, action: #selector(retrieveData), for: .touchUpInside)
        deleteButton.addTarget(self, action: #selector(deleteData), for: .touchUpInside)
        
        setupLayout()
    }
    
    func setupLayout() {
        view.addSubview(textField)
        view.addSubview(saveButton)
        view.addSubview(retrieveButton)
        view.addSubview(deleteButton)
        view.addSubview(resultLabel)
        
        NSLayoutConstraint.activate([
            textField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            textField.widthAnchor.constraint(equalToConstant: 200),
            
            saveButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            saveButton.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 20),
            
            retrieveButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            retrieveButton.topAnchor.constraint(equalTo: saveButton.bottomAnchor, constant: 20),
            
            deleteButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            deleteButton.topAnchor.constraint(equalTo: retrieveButton.bottomAnchor, constant: 20),
            
            resultLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            resultLabel.topAnchor.constraint(equalTo: deleteButton.bottomAnchor, constant: 20)
        ])
    }
    
    @objc func saveData() {
        guard let text = textField.text, !text.isEmpty else { return }
        KeychainManager.save(key: key, value: text)
        resultLabel.text = "Saved!"
    }
    
    @objc func retrieveData() {
        if let value = KeychainManager.retrieve(key: key) {
            resultLabel.text = "Retrieved: \(value)"
        } else {
            resultLabel.text = "No data found"
        }
    }
    
    @objc func deleteData() {
        KeychainManager.delete(key: key)
        resultLabel.text = "Deleted!"
    }
}



