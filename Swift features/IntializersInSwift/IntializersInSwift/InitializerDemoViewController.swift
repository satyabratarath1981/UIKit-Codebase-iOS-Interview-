//
//  ViewController.swift
//  IntializersInSwift
//
//  Created by Satyabrata Rath on 01/03/25.
//

import UIKit

// MARK: - Basic Class with Initializers
class Person {
    let name: String
    let age: Int
    
    // Designated Initializer
    init(name: String, age: Int) {
        self.name = name
        self.age = age
    }
    
    // Convenience Initializer
    convenience init(name: String) {
        self.init(name: name, age: 18) // Default age is 18
    }
    
    // Failable Initializer
    init?(age: Int) {
        guard age >= 0 else { return nil }
        self.name = "Unknown"
        self.age = age
    }
}

// MARK: - Subclass with Required Initializer
class Student: Person {
    let studentID: String
    
    // Designated Initializer
    init(name: String, age: Int, studentID: String) {
        self.studentID = studentID
        super.init(name: name, age: age)
    }
    
    // Required Initializer
    required override init(name: String, age: Int) {
        self.studentID = "Unknown"
        super.init(name: name, age: age)
    }
}

// MARK: - UIKit ViewController
class InitializerDemoViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        let person1 = Person(name: "Alice", age: 25)
        let person2 = Person(name: "Bob") // Uses convenience init
        let person3 = Person(age: -5) // Failable init returns nil
        let student1 = Student(name: "Charlie", age: 20, studentID: "S12345")
        
        let label = UILabel()
        label.numberOfLines = 0
        label.textAlignment = .center
        label.text = "Person 1: \(person1.name), Age: \(person1.age)\n"
        label.text? += "Person 2: \(person2.name), Age: \(person2.age)\n"
        label.text? += person3 == nil ? "Person 3: Invalid Age\n" : "Person 3: \(person3!.name), Age: \(person3!.age)\n"
        label.text? += "Student 1: \(student1.name), Age: \(student1.age), ID: \(student1.studentID)"
        
        label.frame = CGRect(x: 20, y: 100, width: view.frame.width - 40, height: 200)
        view.addSubview(label)
    }
}

