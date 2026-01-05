//
//  ViewController.swift
//  Singleton
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

// MARK: - Singleton Pattern Example
// This demo shows how UIKit uses the Singleton pattern.
// UIApplication.shared ensures that only ONE instance of UIApplication
// exists throughout the app lifecycle, accessible globally.

class ViewController: UIViewController {
    
    // viewDidLoad is called once the view is loaded into memory
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set background color to white for clarity
        view.backgroundColor = .white

        // Access the shared singleton instance of UIApplication
        // UIApplication.shared is globally available
        let app = UIApplication.shared
        
        // Print current application state (0 = active, 1 = inactive, 2 = background)
        // This demonstrates accessing info from the singleton
        print("App state: \(app.applicationState.rawValue)")

        // Create a label to visually explain Singleton usage
        let label = UILabel(frame: view.bounds)
        
        // The text explains what pattern is being demonstrated
        label.text = "Singleton Example:\nUIApplication.shared"
        
        // Center the text in the middle of the screen
        label.textAlignment = .center
        
        // Allow label to wrap text into multiple lines
        label.numberOfLines = 0
        
        // Add the label to the main view hierarchy
        view.addSubview(label)
    }
}

