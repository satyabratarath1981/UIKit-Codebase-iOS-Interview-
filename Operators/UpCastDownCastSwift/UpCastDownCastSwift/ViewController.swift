//
//  ViewController.swift
//  UpCastDownCastSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

// Base class
class Animal {
    var name: String
    
    init(name: String) {
        self.name = name
    }
    
    func makeSound() -> String {
        return "Some generic animal sound"
    }
}

// Subclass
class Dog: Animal {
    func bark() -> String {
        return "Woof! Woof!"
    }
}

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }
    
    func setupUI() {
        let upcastButton = UIButton(type: .system)
        upcastButton.setTitle("Upcast Dog to Animal", for: .normal)
        upcastButton.addTarget(self, action: #selector(performUpcasting), for: .touchUpInside)
        
        let downcastButton = UIButton(type: .system)
        downcastButton.setTitle("Downcast Animal to Dog", for: .normal)
        downcastButton.addTarget(self, action: #selector(performDowncasting), for: .touchUpInside)
        
        let stackView = UIStackView(arrangedSubviews: [upcastButton, downcastButton])
        stackView.axis = .vertical
        stackView.spacing = 10
        stackView.translatesAutoresizingMaskIntoConstraints = false
        view.addSubview(stackView)
        
        NSLayoutConstraint.activate([
            stackView.centerXAnchor.constraint(equalTo: view.centerXAnchor),
            stackView.centerYAnchor.constraint(equalTo: view.centerYAnchor)
        ])
    }
    
    @objc func performUpcasting() {
        let dog = Dog(name: "Buddy")
        let animal: Animal = dog // Upcasting
        
        showAlert(title: "Upcasting", message: "Dog is now treated as Animal. Sound: \(animal.makeSound())")
    }
    
    @objc func performDowncasting() {
        let animal: Animal = Dog(name: "Buddy") // Upcasting first
        
        if let dog = animal as? Dog { // Safe downcasting
            showAlert(title: "Downcasting", message: "Successfully downcasted. Bark: \(dog.bark())")
        } else {
            showAlert(title: "Downcasting", message: "Downcasting failed!")
        }
    }
    
    func showAlert(title: String, message: String) {
        let alert = UIAlertController(title: title, message: message, preferredStyle: .alert)
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        present(alert, animated: true)
    }
}


