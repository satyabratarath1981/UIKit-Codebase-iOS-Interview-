//
//  ViewController.swift
//  SubcriptingSwiftCollection
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

class SubscriptingViewController: UIViewController {
    
    let textView = UITextView()
    let updateButton = UIButton(type: .system)
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        setupUI()
        displayInitialData()
    }
    
    func setupUI() {
        textView.translatesAutoresizingMaskIntoConstraints = false
        textView.isEditable = false
        textView.font = UIFont.systemFont(ofSize: 16)
        view.addSubview(textView)
        
        updateButton.setTitle("Update Collections", for: .normal)
        updateButton.translatesAutoresizingMaskIntoConstraints = false
        updateButton.addTarget(self, action: #selector(updateCollections), for: .touchUpInside)
        view.addSubview(updateButton)
        
        NSLayoutConstraint.activate([
            textView.topAnchor.constraint(equalTo: view.safeAreaLayoutGuide.topAnchor, constant: 20),
            textView.leadingAnchor.constraint(equalTo: view.leadingAnchor, constant: 20),
            textView.trailingAnchor.constraint(equalTo: view.trailingAnchor, constant: -20),
            textView.heightAnchor.constraint(equalToConstant: 300),
            
            updateButton.topAnchor.constraint(equalTo: textView.bottomAnchor, constant: 20),
            updateButton.centerXAnchor.constraint(equalTo: view.centerXAnchor)
        ])
    }
    
    func displayInitialData() {
        let output = generateCollectionExamples()
        textView.text = output
    }
    
    func generateCollectionExamples() -> String {
        var result = ""
        
        // Array subscripting
        var numbers = [10, 20, 30, 40]
        result += "Initial array: \(numbers)\n"
        result += "First element: \(numbers[0])\n"
        
        // Dictionary subscripting
        var scores = ["Alice": 85, "Bob": 90]
        result += "\nInitial dictionary: \(scores)\n"
        result += "Bob's score: \(scores["Bob"]!)\n"
        
        // Custom subscripting in struct
        struct ItemCollection {
            var items: [String]
            
            subscript(index: Int) -> String? {
                get {
                    return (index >= 0 && index < items.count) ? items[index] : nil
                }
                set {
                    if let newValue = newValue, index >= 0 && index < items.count {
                        items[index] = newValue
                    }
                }
            }
        }
        
        var collection = ItemCollection(items: ["Apple", "Banana", "Cherry"])
        result += "\nCustom struct: \(collection.items)\n"
        result += "Second item: \(collection[1]!)\n"
        
        return result
    }
    
    @objc func updateCollections() {
        var numbers = [10, 20, 30, 40]
        numbers[2] = 99  // Updating using subscript
        
        var scores = ["Alice": 85, "Bob": 90]
        scores["Alice"] = 95  // Modifying dictionary using subscript
        
        struct ItemCollection {
            var items: [String]
            
            subscript(index: Int) -> String? {
                get {
                    return (index >= 0 && index < items.count) ? items[index] : nil
                }
                set {
                    if let newValue = newValue, index >= 0 && index < items.count {
                        items[index] = newValue
                    }
                }
            }
        }
        
        var collection = ItemCollection(items: ["Apple", "Banana", "Cherry"])
        collection[1] = "Blueberry"
        
        let updatedOutput = "Updated array: \(numbers)\nUpdated dictionary: \(scores)\nUpdated struct: \(collection.items)"
        textView.text = updatedOutput
    }
}

