//
//  ViewController.swift
//  OptionalChainingSwift
//
//  Created by Satyabrata Rath on 25/02/25.
//

import UIKit

// Model with optional properties
class Car {
    var model: String?
    init(model: String?) {
        self.model = model
    }
}

class Person {
    var name: String
    var car: Car?
    
    init(name: String, car: Car?) {
        self.name = name
        self.car = car
    }
}

class ViewController: UIViewController {
    let personTextField = UITextField()
    let carTextField = UITextField()
    let modelTextField = UITextField()
    let resultLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    func setupUI() {
        let stackView = UIStackView(arrangedSubviews: [personTextField, carTextField, modelTextField, resultLabel])
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stackView.widthAnchor.constraint(equalTo: view.widthAnchor, multiplier: 0.8)
        ])
        
        personTextField.placeholder = "Enter person's name"
        carTextField.placeholder = "Enter car name (optional)"
        modelTextField.placeholder = "Enter model name (optional)"
        resultLabel.numberOfLines = 0
        
        let checkButton = UIButton(type: .system)
        checkButton.setTitle("Check Model", for: .normal)
        checkButton.addTarget(self, action: #selector(checkModel), for: .touchUpInside)
        
        stackView.addArrangedSubview(checkButton)
    }
    
    @objc func checkModel() {
        let personName = personTextField.text ?? "Unknown"
        let carName = carTextField.text
        let modelName = modelTextField.text
        
        let car = carName?.isEmpty == false ? Car(model: modelName) : nil
        let person = Person(name: personName, car: car)
        
        // Using optional chaining
        let modelText = person.car?.model ?? "No model available"
        resultLabel.text = "Model: \(modelText)"
    }
}


