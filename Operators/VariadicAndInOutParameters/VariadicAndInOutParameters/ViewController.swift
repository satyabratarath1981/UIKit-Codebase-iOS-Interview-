//
//  ViewController.swift
//  VariadicAndInOutParameters
//
//  Created by Satyabrata Rath on 04/01/25.
//

import UIKit


class ViewController: UIViewController {
    
    let inputTextField = UITextField()
    let calculateButton = UIButton(type: .system)
    let resultLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        view.backgroundColor = .white
        
        inputTextField.placeholder = "Enter numbers (e.g. 10, 20, 30)"
        inputTextField.borderStyle = .roundedRect
        inputTextField.keyboardType = .numbersAndPunctuation
        view.addSubview(inputTextField)
        
        calculateButton.setTitle("Calculate", for: .normal)
        calculateButton.addTarget(self, action: #selector(calculateButtonTapped), for: .touchUpInside)
        view.addSubview(calculateButton)
        
        resultLabel.textAlignment = .center
        resultLabel.numberOfLines = 0
        resultLabel.font = UIFont.boldSystemFont(ofSize: 18)
        view.addSubview(resultLabel)
        
        inputTextField.translatesAutoresizingMaskIntoConstraints = false
        calculateButton.translatesAutoresizingMaskIntoConstraints = false
        resultLabel.translatesAutoresizingMaskIntoConstraints = false
        
        NSLayoutConstraint.activate([
            inputTextField.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            inputTextField.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 50),
            inputTextField.widthAnchor.constraint(equalToConstant: 300),
            
            calculateButton.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            calculateButton.topAnchor.constraint(equalTo: inputTextField.bottomAnchor, constant: 20),
            
            resultLabel.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            resultLabel.topAnchor.constraint(equalTo: calculateButton.bottomAnchor, constant: 20),
            resultLabel.widthAnchor.constraint(equalToConstant: 300)
        ])
    }
    
    
    @objc func calculateButtonTapped() {
        guard let text = inputTextField.text, !text.isEmpty else {
            resultLabel.text = "Please enter numbers."
            return
        }
        
        let numbers = text.split(separator: ",").compactMap { Int($0.trimmingCharacters(in: .whitespaces)) }
        
        guard !numbers.isEmpty else {
            resultLabel.text = "Invalid input. Enter numbers separated by commas."
            return
        }
        
        let sum = sumNumbers(numbers)
        
        // Double the first number using inout parameter
        var first = numbers.first ?? 0
        doubleNumber(&first)
        
        
        // Update UI
        resultLabel.text = """
        Sum: \(sum)
        First Number Doubled: \(first)
        """
    }
    
    // 📌 Variadic Function
    func sumNumbers(_ numbers: Int...) -> Int {
        return numbers.reduce(0, +)
    }
    
    // Overloaded function for an array
    func sumNumbers(_ numbers: [Int]) -> Int {
        return numbers.reduce(0, +)
    }
    
    // 📌 Inout Function
    func doubleNumber(_ number: inout Int) {
        number *= 2
    }
}
