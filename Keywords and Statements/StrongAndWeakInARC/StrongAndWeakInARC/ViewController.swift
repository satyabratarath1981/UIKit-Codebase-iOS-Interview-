//
//  ViewController.swift
//  StringAndWeakInARC
//
//  Created by Satyabrata Rath on 17/01/25.
//

import UIKit

// MARK: - Person Class
class Person {
    let name: String
    var company: Company? // Strong reference to Company

    init(name: String) {
        self.name = name
        print("\(name) initialized")
    }

    deinit {
        print("\(name) deallocated")
    }
}

// MARK: - Company Class with Strong, Weak, and Unowned Variants
class Company {
    let companyName: String
    var ownerStrong: Person? // Strong reference (causes retain cycle)
    weak var ownerWeak: Person? // Weak reference (prevents retain cycle)
    unowned var ownerUnowned: Person // Unowned reference (assumes owner always exists)

    // Initializer for Strong and Weak references
    init(companyName: String) {
        self.companyName = companyName
        self.ownerUnowned = Person(name: "Placeholder") // Temporary value
        print("\(companyName) initialized")
    }

    // Initializer for Unowned reference (requires owner on creation)
    init(companyName: String, owner: Person) {
        self.companyName = companyName
        self.ownerUnowned = owner
        print("\(companyName) initialized with Unowned reference")
    }

    deinit {
        print("\(companyName) deallocated")
    }
}

// MARK: - ViewController for Interactive UI
class ViewController: UIViewController {
    var person: Person?
    var company: Company?

    let outputLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }

    // MARK: - UI Setup
    func setupUI() {
        outputLabel.frame = CGRect(x: 20, y: 100, width: 300, height: 50)
        outputLabel.text = "Tap a button to test memory."
        view.addSubview(outputLabel)

        let strongButton = createButton(title: "Strong Reference", y: 200, action: #selector(createStrongReferences))
        let weakButton = createButton(title: "Weak Reference", y: 250, action: #selector(createWeakReferences))
        let unownedButton = createButton(title: "Unowned Reference", y: 300, action: #selector(createUnownedReferences))
        let clearButton = createButton(title: "Clear References", y: 350, action: #selector(clearReferences))

        view.addSubview(strongButton)
        view.addSubview(weakButton)
        view.addSubview(unownedButton)
        view.addSubview(clearButton)
    }

    func createButton(title: String, y: CGFloat, action: Selector) -> UIButton {
        let button = UIButton(type: .system)
        button.frame = CGRect(x: 20, y: y, width: 250, height: 40)
        button.setTitle(title, for: .normal)
        button.addTarget(self, action: action, for: .touchUpInside)
        return button
    }

    // MARK: - Strong Reference (Causes Retain Cycle)
    @objc func createStrongReferences() {
        person = Person(name: "Alice")
        company = Company(companyName: "TechCorp")

        person?.company = company
        company?.ownerStrong = person // ❌ Strong reference (retain cycle)

        outputLabel.text = "Strong references created."
    }

    // MARK: - Weak Reference (Prevents Retain Cycle)
    @objc func createWeakReferences() {
        person = Person(name: "Bob")
        company = Company(companyName: "SoftInc")

        person?.company = company
        company?.ownerWeak = person // ✅ Weak reference prevents retain cycle

        outputLabel.text = "Weak reference used."
    }

    // MARK: - Unowned Reference (Unsafe if Person is Deallocated)
    @objc func createUnownedReferences() {
        if let strongPerson = person {  // ✅ Safe unwrapping
            company = Company(companyName: "FinCorp", owner: strongPerson)
            strongPerson.company = company

            outputLabel.text = "Unowned reference created."
        } else {
            outputLabel.text = "Person is nil. Cannot create unowned reference."
        }
    }

    // MARK: - Clear References (Check Memory Deallocation)
    @objc func clearReferences() {
        person = nil
        company = nil
        outputLabel.text = "References cleared. Check console logs."
    }
}



