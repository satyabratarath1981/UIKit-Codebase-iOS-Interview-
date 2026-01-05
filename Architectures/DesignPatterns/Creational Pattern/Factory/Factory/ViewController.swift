//
//  ViewController.swift
//  Factory
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

// MARK: - Factory Method Pattern Example
// This demo shows how UIKit uses the Factory Method pattern.
// UIImage(systemName:) is a factory method that creates a UIImage
// from the SF Symbols library instead of you directly initializing it.

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set background color to white for better visibility
        view.backgroundColor = .white

        // Create a UIImage using the Factory Method
        // UIImage(systemName:) creates and returns a UIImage instance
        // It hides the complex creation logic (loading from system SF Symbols catalog)
        let imageView = UIImageView(image: UIImage(systemName: "star.fill"))
        
        // Change the color of the symbol (default is black)
        imageView.tintColor = .systemYellow
        
        // Set the position and size of the UIImageView
        imageView.frame = CGRect(x: 100, y: 200, width: 150, height: 150)
        
        // Add the UIImageView to the view hierarchy
        view.addSubview(imageView)

        // Create a UILabel to explain the pattern
        let label = UILabel(frame: CGRect(x: 20, y: 400, width: 350, height: 100))
        
        // Label text explains Factory Method usage
        label.text = "Factory Method Example:\nUIImage(systemName:)"
        
        // Center the text horizontally
        label.textAlignment = .center
        
        // Allow multiple lines for clarity
        label.numberOfLines = 0
        
        // Add the label to the view
        view.addSubview(label)
    }
}

