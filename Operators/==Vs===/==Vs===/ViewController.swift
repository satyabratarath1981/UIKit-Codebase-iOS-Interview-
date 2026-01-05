//
//  ViewController.swift
//  ==Vs===
//
//  Created by Satyabrata Rath on 07/01/25.
//

import UIKit

// Click “Create Single Object (Assign to Both)”    "Both objects now reference the same instance"
// Click “Compare using ==”    "obj1 == obj2 → TRUE (Same values)"
// Click “Compare using ===”    "obj1 === obj2 → TRUE (Same instance)"

class SampleObject: NSObject {
    var value: Int
    init(value: Int) {
        self.value = value
    }
}

class ViewController: UIViewController {
    
    var object1: SampleObject?
    var object2: SampleObject?
    
    let label = UILabel()
    let compareEqualButton = UIButton(type: .system)
    let compareIdentityButton = UIButton(type: .system)
    let createObjectsButton = UIButton(type: .system)
    let createObjectsButtonSameInstance = UIButton(type: .system)
    let resultLabel = UILabel()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        setupUI()
    }
    
    func setupUI() {
        view.backgroundColor = .white
        
        label.text = "== vs === Comparison"
        label.textAlignment = .center
        label.font = UIFont.systemFont(ofSize: 20, weight: .bold)
        
        createObjectsButton.setTitle("Create Two Objects", for: .normal)
        createObjectsButton.addTarget(self, action: #selector(createObjects), for: .touchUpInside)
        
        createObjectsButtonSameInstance.setTitle("Create Single Object (Assign to Both)", for: .normal)
        createObjectsButtonSameInstance.addTarget(self, action: #selector(createObjectsWithSameInstance), for: .touchUpInside)
        
        compareEqualButton.setTitle("Compare using ==", for: .normal)
        compareEqualButton.addTarget(self, action: #selector(compareUsingEqual), for: .touchUpInside)
        
        compareIdentityButton.setTitle("Compare using ===", for: .normal)
        compareIdentityButton.addTarget(self, action: #selector(compareUsingIdentity), for: .touchUpInside)
        
        resultLabel.textAlignment = .center
        resultLabel.textColor = .darkGray
        
        let stack = UIStackView(arrangedSubviews: [label, createObjectsButton, createObjectsButtonSameInstance, compareEqualButton, compareIdentityButton, resultLabel])
        stack.axis = .vertical
        stack.spacing = 20
        stack.translatesAutoresizingMaskIntoConstraints = false
        
        view.addSubview(stack)
        
        NSLayoutConstraint.activate([
            stack.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stack.centerYAnchor.constraint(equalTo: view.centerYAnchor),
            stack.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            stack.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20)
        ])
    }
    
    @objc func createObjects() {
        object1 = SampleObject(value: 10)
        object2 = SampleObject(value: 10) // Different instance but same value
        resultLabel.text = "Two objects created with value 10"
    }
    
    @objc func createObjectsWithSameInstance() {
        object1 = SampleObject(value: 10)
        object2 = object1 // Assign the same instance
        
        resultLabel.text = "Both objects now reference the same instance"
    }
    
    @objc func compareUsingEqual() {
        guard let obj1 = object1, let obj2 = object2 else { return }
        if obj1 == obj2 {
            resultLabel.text = "obj1 == obj2 → TRUE (Equal values)"
        } else {
            resultLabel.text = "obj1 == obj2 → FALSE (Different objects)"
        }
    }
    
    @objc func compareUsingIdentity() {
        guard let obj1 = object1, let obj2 = object2 else { return }
        if obj1 === obj2 {
            resultLabel.text = "obj1 === obj2 → TRUE (Same instance)"
        } else {
            resultLabel.text = "obj1 === obj2 → FALSE (Different instances)"
        }
    }
}
