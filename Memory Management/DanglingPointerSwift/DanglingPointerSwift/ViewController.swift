//
//  ViewController.swift
//  DanglingPointerSwift
//
//  Created by Satyabrata Rath on 26/02/25.
//

import UIKit

class Pet {
    let name: String
    init(name: String) { self.name = name }
    deinit { print("\(name) is being deallocated") }
}

class Person {
    let name: String
    unowned var pet: Pet // Simulates a dangling pointer
    
    init(name: String, pet: Pet) {
        self.name = name
        self.pet = pet
    }
    
    deinit { print("\(name) is being deallocated") }
}

class ViewController: UIViewController {
    var person: Person?
    var pet: Pet?
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        let button = UIButton(type: .system)
        button.setTitle("Simulate Dangling Pointer", for: .normal)
        button.addTarget(self, action: #selector(simulateDanglingPointer), for: .touchUpInside)
        button.frame = CGRect(x: 50, y: 200, width: 300, height: 50)
        view.addSubview(button)
    }
    
    @objc func simulateDanglingPointer() {
        pet = Pet(name: "Buddy")
        person = Person(name: "John", pet: pet!)
        print("Person and Pet created")
        
        pet = nil // Pet is deallocated, but person still holds an unowned reference
        print("Pet set to nil")
        
        // Accessing person's pet will cause EXC_BAD_ACCESS (dangling pointer)
        print("Accessing pet's name: \(person!.pet.name)")
    }
}

