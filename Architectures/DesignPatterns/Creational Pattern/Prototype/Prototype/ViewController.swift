//
//  ViewController.swift
//  Prototype
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

// MARK: - Prototype Pattern Example
// This demo shows how UIKit uses the Prototype Pattern.
// Instead of creating a new CALayer from scratch, we "clone" an existing one
// using the .copy() method. This allows reusing the same properties
// without reconfiguring everything again.

class ViewController: UIViewController {
    
    override func viewDidLoad() {
        super.viewDidLoad()
        
        // Set background color to make UI stand out
        view.backgroundColor = .white
        
        // Step 1: Create an original CALayer
        let originalLayer = CALayer()
        originalLayer.backgroundColor = UIColor.systemBlue.cgColor
        originalLayer.frame = CGRect(x: 50, y: 200, width: 100, height: 100)
        
        // Add the original layer to the view's main layer hierarchy
        view.layer.addSublayer(originalLayer)
        
        // Step 2: Clone (prototype) the existing layer using .copy()
        // This avoids having to re-create the layer and re-apply properties
        if let clonedLayer = originalLayer.copy() as? CALayer {
            // Adjust the cloned layer’s position so we can see both
            clonedLayer.frame = CGRect(x: 200, y: 200, width: 100, height: 100)
            
            // Add the cloned layer to the view hierarchy
            view.layer.addSublayer(clonedLayer)
        }
        
        // Step 3: Add a UILabel to explain visually
        let label = UILabel(frame: CGRect(x: 20, y: 400, width: 350, height: 100))
        label.text = "Prototype Example:\nCALayer.copy()"
        label.textAlignment = .center
        label.numberOfLines = 0
        view.addSubview(label)
    }
}

