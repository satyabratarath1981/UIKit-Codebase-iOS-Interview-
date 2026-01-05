//
//  SecondViewController.swift
//  AbstractFactory
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

// MARK: - Abstract Factory Pattern Example (Second Screen)
// We don't instantiate this class directly in the code of FirstViewController.
// Instead, FirstViewController asks the Abstract Factory (UIStoryboard)
// to give it a ViewController instance with identifier "SecondVC".

class SecondViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set a distinct background color so this screen is visually different
        view.backgroundColor = .orange

        // Create a UILabel to explain the pattern visually
        let label = UILabel(frame: view.bounds)
        
        // Explain that this ViewController was created by UIStoryboard
        label.text = "Abstract Factory Example:\nUIStoryboard"
        
        // Center the label text
        label.textAlignment = .center
        
        // Allow multiple lines for better readability
        label.numberOfLines = 0
        
        // Add the label to the view hierarchy
        view.addSubview(label)
    }
}
