//
//  ViewController.swift
//  TernaryConditionalOperator
//
//  Created by Satyabrata Rath on 07/01/25.
//

//🔹 How It Works:
//    1.    UISwitch lets the user toggle between ON and OFF states.
//    2.    UIButton triggers an action that uses the ternary conditional operator:

import UIKit

class ViewController: UIViewController {
    
    // UI Elements
    private let switchControl: UISwitch = {
        let toggle = UISwitch()
        toggle.translatesAutoresizingMaskIntoConstraints = false
        return toggle
    }()
    
    private let resultLabel: UILabel = {
        let label = UILabel()
        label.translatesAutoresizingMaskIntoConstraints = false
        label.text = "Result: OFF"
        label.font = UIFont.systemFont(ofSize: 24, weight: .bold)
        label.textAlignment = .center
        return label
    }()
    
    private let checkButton: UIButton = {
        let button = UIButton(type: .system)
        button.translatesAutoresizingMaskIntoConstraints = false
        button.setTitle("Check State", for: .normal)
        button.titleLabel?.font = UIFont.systemFont(ofSize: 20, weight: .medium)
        return button
    }()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // Add UI elements
        view.addSubview(switchControl)
        view.addSubview(resultLabel)
        view.addSubview(checkButton)
        
        // Constraints
        NSLayoutConstraint.activate([
            switchControl.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            switchControl.centerYAnchor.constraint(equalTo: view.centerYAnchor, constant: -50),
            
            resultLabel.topAnchor.constraint(equalTo: switchControl.bottomAnchor, constant: 20),
            resultLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            
            checkButton.topAnchor.constraint(equalTo: resultLabel.bottomAnchor, constant: 30),
            checkButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
        
        checkButton.addTarget(self, action: #selector(checkTernaryOperation), for: .touchUpInside)
    }
    
    // Action Method
    @objc private func checkTernaryOperation() {
        let isOn = switchControl.isOn
        resultLabel.text = "Result: " + (isOn ? "ON" : "OFF")
    }
}

