//
//  ViewController.swift
//  LiteralsInSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

class LiteralDetectionViewController: UIViewController {
    
    let textField = UITextField()
    let resultLabel = UILabel()
    let checkButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    private func setupUI() {
        textField.placeholder = "Enter a value"
        textField.borderStyle = .roundedRect
        textField.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(textField)
        
        checkButton.setTitle("Check Literal Type", for: .normal)
        checkButton.addTarget(self, action: #selector(checkLiteralType), for: .touchUpInside)
        checkButton.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(checkButton)
        
        resultLabel.textAlignment = .center
        resultLabel.textColor = .black
        resultLabel.numberOfLines = 0
        resultLabel.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(resultLabel)
        
        NSLayoutConstraint.activate([
            textField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            textField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            textField.widthAnchor.constraint(equalToConstant: 250),
            
            checkButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            checkButton.topAnchor.constraint(equalTo: textField.bottomAnchor, constant: 20),
            
            resultLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            resultLabel.topAnchor.constraint(equalTo: checkButton.bottomAnchor, constant: 20),
            resultLabel.widthAnchor.constraint(equalToConstant: 300)
        ])
    }
    
    @objc private func checkLiteralType() {
        let inputText = textField.text ?? ""
        
        if let intValue = Int(inputText) {
            resultLabel.text = "Integer Literal: \(intValue)"
        } else if let doubleValue = Double(inputText) {
            resultLabel.text = "Floating-Point Literal: \(doubleValue)"
        } else if inputText.lowercased() == "true" || inputText.lowercased() == "false" {
            resultLabel.text = "Boolean Literal: \(inputText)"
        } else if inputText.hasPrefix("[") && inputText.hasSuffix("]") {
            resultLabel.text = "Array Literal (Detected)"
        } else if inputText.hasPrefix("{") && inputText.hasSuffix("}") {
            resultLabel.text = "Dictionary Literal (Detected)"
        } else if inputText.lowercased() == "nil" {
            resultLabel.text = "Nil Literal"
        } else {
            resultLabel.text = "String Literal: \"\(inputText)\""
        }
    }
}


