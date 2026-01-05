//
//  ViewController.swift
//  ClosuresInARC
//
//  Created by Satyabrata Rath on 18/01/25.
//

import UIKit

class Person {
    let name: String
    var greet: (() -> Void)? // Closure property

    init(name: String) {
        self.name = name
        print("\(name) initialized")
    }

    func sayHelloStrong() {
        greet = { // ❌ Strong capture (causes retain cycle)
            print("Hello, \(self.name)!")
        }
    }

    func sayHelloWeak() {
        greet = { [weak self] in // ✅ Weak capture (prevents retain cycle)
            guard let self = self else { return }
            print("Hello, \(self.name)!")
        }
    }

    func sayHelloUnowned() {
        greet = { [unowned self] in // ✅ Unowned capture (avoids retain cycle but risky)
            print("Hello, \(self.name)!")
        }
    }

    deinit {
        print("\(name) deallocated")
    }
}

class ViewController: UIViewController {
    var person: Person?

    let outputLabel = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        setupUI()
    }

    func setupUI() {
        outputLabel.frame = CGRect(x: 20, y: 100, width: 300, height: 50)
        outputLabel.text = "Tap a button to test closures."
        view.addSubview(outputLabel)

        let strongButton = createButton(title: "Strong Capture", y: 200, action: #selector(createStrongCapture))
        let weakButton = createButton(title: "Weak Capture", y: 250, action: #selector(createWeakCapture))
        let unownedButton = createButton(title: "Unowned Capture", y: 300, action: #selector(createUnownedCapture))
        let clearButton = createButton(title: "Clear Person", y: 350, action: #selector(clearPerson))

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

    @objc func createStrongCapture() {
        person = Person(name: "Alice")
        person?.sayHelloStrong() // ❌ Strong reference
        person?.greet?()
        outputLabel.text = "Strong capture created. Check console logs."
    }

    @objc func createWeakCapture() {
        person = Person(name: "Bob")
        person?.sayHelloWeak() // ✅ Weak reference
        person?.greet?()
        outputLabel.text = "Weak capture created. Check console logs."
    }

    @objc func createUnownedCapture() {
        person = Person(name: "Charlie")
        person?.sayHelloUnowned() // ✅ Unowned reference (crash if accessed after dealloc)
        person?.greet?()
        outputLabel.text = "Unowned capture created. Check console logs."
    }

    @objc func clearPerson() {
        person = nil
        outputLabel.text = "Person cleared. Check console logs."
    }
}

