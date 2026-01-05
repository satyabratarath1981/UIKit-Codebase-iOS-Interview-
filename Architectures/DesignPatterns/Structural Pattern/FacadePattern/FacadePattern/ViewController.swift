//
//  ViewController.swift
//  FacadePattern
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Facade"

        // ✅ FACADE PATTERN
        // Facade provides a simplified interface to a complex subsystem.
        // UIKit itself is a Facade over Core Graphics, Core Animation,
        // Core Foundation, and Core Text.
        // Example: UILabel hides all the complexity of text rendering APIs.

        // UILabel is a Facade over Core Text + Core Graphics
        let label = UILabel(frame: CGRect(x: 50, y: 200, width: 300, height: 50))
        label.text = "UIKit is a Facade over Core Graphics"
        label.textColor = .systemRed
        view.addSubview(label)

        // UIButton is a Facade over event handling + drawing + animations
        let button = UIButton(type: .system)
        button.frame = CGRect(x: 50, y: 300, width: 250, height: 50)
        button.setTitle("Click Me", for: .normal)
        view.addSubview(button)
    }
}

