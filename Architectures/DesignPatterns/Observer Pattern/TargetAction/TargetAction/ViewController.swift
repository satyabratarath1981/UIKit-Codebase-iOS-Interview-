//
//  ViewController.swift
//  TargetAction
//
//  Created by Satyabrata Rath on 25/08/25.
//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemYellow
        
        let button = UIButton(type: .system)
        button.setTitle("Tap Me", for: .normal)
        button.frame = CGRect(x: 100, y: 200, width: 150, height: 50)
        view.addSubview(button)
        
        // ------------------------------------------------
        // OBSERVER PATTERN (Target-Action)
        // ------------------------------------------------
        // Definition:
        // A control (UIButton, UISwitch, etc.) sends messages
        // to a target object (observer) when a specific event occurs.
        //
        // Explanation:
        // Here, the button notifies this view controller when it is tapped.
        // The observer responds with the action method.
        button.addTarget(self, action: #selector(buttonTapped), for: .touchUpInside)
    }
    
    @objc func buttonTapped() {
        print("👆 Button tapped - Observer Pattern via Target-Action")
    }
}
