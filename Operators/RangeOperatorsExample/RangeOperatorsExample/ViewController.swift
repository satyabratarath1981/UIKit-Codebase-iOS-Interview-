//
//  ViewController.swift
//  RangeOperatorsExample
//
//  Created by Satyabrata Rath on 10/01/25.
//

import UIKit

class ViewController: UIViewController {
    
    let resultTextView = UITextView()
    let numberTextField = UITextField()
    let checkButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupUI()
    }
    
    func setupUI() {
        let descriptionLabel = UILabel()
        descriptionLabel.text = "Enter a number to check against different range operators:"
        descriptionLabel.numberOfLines = 0
        descriptionLabel.textAlignment = .center
        descriptionLabel.frame = CGRect(x: 20, y: 80, width: view.frame.width - 40, height: 60)
        view.addSubview(descriptionLabel)
        
        numberTextField.placeholder = "Enter a number"
        numberTextField.borderStyle = .roundedRect
        numberTextField.keyboardType = .numberPad
        numberTextField.textAlignment = .center
        numberTextField.frame = CGRect(x: 50, y: 160, width: view.frame.width - 100, height: 40)
        view.addSubview(numberTextField)
        
        checkButton.setTitle("Check Ranges", for: .normal)
        checkButton.addTarget(self, action: #selector(checkRanges), for: .touchUpInside)
        checkButton.frame = CGRect(x: 50, y: 220, width: view.frame.width - 100, height: 50)
        view.addSubview(checkButton)
        
        resultTextView.isEditable = false
        resultTextView.frame = CGRect(x: 20, y: 300, width: view.frame.width - 40, height: 250)
        resultTextView.layer.borderWidth = 1
        resultTextView.layer.borderColor = UIColor.gray.cgColor
        resultTextView.layer.cornerRadius = 8
        view.addSubview(resultTextView)
    }
    
    @objc func checkRanges() {
        guard let inputText = numberTextField.text, let number = Int(inputText) else {
            resultTextView.text = "Please enter a valid number."
            return
        }
        
        let closedRange = 1...10    // 1 to 10 (Inclusive)
        let halfOpenRange = 1..<10  // 1 to 9 (Exclusive)
        let oneSidedUpper = 5...    // 5 and above
        let oneSidedLower = ..<5    // Less than 5
        
        var result = "Checking number: \(number)\n\n"
        
        if closedRange.contains(number) {
            result += "✅ \(number) is within 1...10 (Closed Range)\n"
        } else {
            result += "❌ \(number) is NOT within 1...10 (Closed Range)\n"
        }
        
        if halfOpenRange.contains(number) {
            result += "✅ \(number) is within 1..<10 (Half-Open Range)\n"
        } else {
            result += "❌ \(number) is NOT within 1..<10 (Half-Open Range)\n"
        }
        
        if oneSidedUpper.contains(number) {
            result += "✅ \(number) is within 5... (One-Sided Upper Bound)\n"
        } else {
            result += "❌ \(number) is NOT within 5... (One-Sided Upper Bound)\n"
        }
        
        if oneSidedLower.contains(number) {
            result += "✅ \(number) is within ..<5 (One-Sided Lower Bound)\n"
        } else {
            result += "❌ \(number) is NOT within ..<5 (One-Sided Lower Bound)\n"
        }
        
        resultTextView.text = result
    }
}

