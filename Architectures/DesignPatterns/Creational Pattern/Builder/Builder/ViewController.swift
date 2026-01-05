//
//  ViewController.swift
//  Builder
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

// MARK: - Builder Pattern Example
// This demo shows how UIKit uses the Builder Pattern with UIAlertController.
// We build an alert step by step by setting its title, message, style,
// and then adding actions one at a time before finally presenting it.

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set a plain background
        view.backgroundColor = .white

        // Create a button to trigger the alert
        let button = UIButton(type: .system)
        button.setTitle("Show Alert", for: .normal)
        
        // Position the button in the middle of the screen
        button.frame = CGRect(x: 100, y: 300, width: 200, height: 50)
        
        // Add target-action to call showAlert when tapped
        button.addTarget(self, action: #selector(showAlert), for: .touchUpInside)
        
        // Add the button to the view hierarchy
        view.addSubview(button)
    }

    // MARK: - Builder Pattern in Action
    @objc func showAlert() {
        // Start building the alert controller
        // Step 1: Create the alert with title, message, and style
        let alert = UIAlertController(
            title: "Builder Pattern",
            message: "UIAlertController built step by step.",
            preferredStyle: .alert
        )
        
        // Step 2: Add an "OK" action to the alert
        alert.addAction(UIAlertAction(title: "OK", style: .default))
        
        // Step 3: Add a "Cancel" action to the alert
        alert.addAction(UIAlertAction(title: "Cancel", style: .cancel))
        
        // Step 4: Present the fully constructed alert
        present(alert, animated: true)
    }
}

