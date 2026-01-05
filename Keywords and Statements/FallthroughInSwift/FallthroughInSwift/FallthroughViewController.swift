//
//  ViewController.swift
//  FallthroughInSwift
//
//  Created by Satyabrata Rath on 16/01/25.
//

import UIKit

class FallthroughViewController: UIViewController {

    let instructionLabel: UILabel = {
        let label = UILabel()
        label.text = "Enter a number (1, 2, or 3) to see fallthrough behavior:"
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    let inputTextField: UITextField = {
        let textField = UITextField()
        textField.placeholder = "Enter a number"
        textField.borderStyle = .roundedRect
        textField.keyboardType = .numberPad
        textField.textAlignment = .center
        return textField
    }()
    
    let checkButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Check Fallthrough", for: .normal)
        button.addTarget(self, action: #selector(checkFallthrough), for: .touchUpInside)
        return button
    }()
    
    let resultLabel: UILabel = {
        let label = UILabel()
        label.text = "Result will be displayed here."
        label.numberOfLines = 0
        label.textAlignment = .center
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    func setupUI() {
        let stackView = UIStackView(arrangedSubviews: [instructionLabel, inputTextField, checkButton, resultLabel])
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
    
    @objc func checkFallthrough() {
        guard let inputText = inputTextField.text, let number = Int(inputText) else {
            resultLabel.text = "Please enter a valid number."
            return
        }
        
        let result = switchWithFallthrough(number)
        resultLabel.text = "Result: \(result)"
    }
    
    func switchWithFallthrough(_ number: Int) -> String {
        var result = "Number \(number): "
        
        switch number {
        case 1:
            result += "Matched case 1. "
            fallthrough
        case 2:
            result += "Matched case 2. "
            fallthrough
        case 3:
            result += "Matched case 3."
        default:
            result += "No fallthrough."
        }
        
        return result
    }
}




