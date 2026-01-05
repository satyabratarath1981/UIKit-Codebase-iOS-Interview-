//
//  ViewController.swift
//  ArrayVsSet
//
//  Created by Satyabrata Rath on 26/08/25.
//

/*
 ================================
 ✅ Difference Between Array & Set in UIKit
 ================================

 🔹 ARRAY (Ordered Collection, allows duplicates)
    - Example: UIView.subviews, UINavigationController.viewControllers
    - Preserves insertion order
    - Duplicate objects are allowed
    - Use case: When RENDERING order or NAVIGATION order matters

 🔹 SET (Unordered Collection, unique elements only)
    - Example: UIResponder.allTouches, UITouch.gestureRecognizers
    - Does NOT guarantee order
    - Duplicate elements are NOT allowed
    - Use case: When UNIQUENESS matters, not order (touches, constraints)

 ================================
*/

import UIKit

// MARK: - Main ViewController
class ViewController: UIViewController {
    
    // Two buttons for demo
    private let arrayButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Array Example (Subviews)", for: .normal)
        button.backgroundColor = .systemBlue
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        return button
    }()
    
    private let setButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Set Example (Touches)", for: .normal)
        button.backgroundColor = .systemGreen
        button.setTitleColor(.white, for: .normal)
        button.layer.cornerRadius = 10
        return button
    }()
    
    // Label to show output
    private let infoLabel: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.numberOfLines = 0
        label.text = "Tap a button to see Array vs Set in UIKit"
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        
        // Add subviews
        view.addSubview(arrayButton)
        view.addSubview(setButton)
        view.addSubview(infoLabel)
        
        // Button actions
        arrayButton.addTarget(self, action: #selector(showArrayExample), for: .touchUpInside)
        setButton.addTarget(self, action: #selector(showSetExample), for: .touchUpInside)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        
        // Layout buttons and label
        arrayButton.frame = CGRect(x: 50, y: 150, width: view.bounds.width - 100, height: 50)
        setButton.frame = CGRect(x: 50, y: 220, width: view.bounds.width - 100, height: 50)
        infoLabel.frame = CGRect(x: 20, y: 300, width: view.bounds.width - 40, height: 150)
    }
    
    // MARK: - Array Example
    @objc private func showArrayExample() {
        // Clear existing subviews except buttons and label
        view.subviews.forEach { subview in
            if subview != arrayButton && subview != setButton && subview != infoLabel {
                subview.removeFromSuperview()
            }
        }
        
        // Create two overlapping views
        let redBox = UIView(frame: CGRect(x: 100, y: 500, width: 100, height: 100))
        redBox.backgroundColor = .red
        
        let blueBox = UIView(frame: CGRect(x: 130, y: 530, width: 100, height: 100))
        blueBox.backgroundColor = .blue
        
        // ✅ Array: Order matters
        // When you add subviews, UIKit keeps them in an Array (ordered collection).
        // The last one added (blueBox) will appear on TOP of earlier ones (redBox).
        // Arrays can also contain duplicate objects if added.
        view.addSubview(redBox)
        view.addSubview(blueBox)
        
        // UIKit stores subviews as an Array
        let subviewsArray = view.subviews
        infoLabel.text = """
        ARRAY EXAMPLE:
        - UIView.subviews is an Array.
        - Order is preserved (last added = topmost).
        - Duplicates are allowed.
        
        Current subviews count: \(subviewsArray.count)
        """
        
        print("Subviews Array:", subviewsArray)
    }
    
    // MARK: - Set Example
    @objc private func showSetExample() {
        // Show instruction
        infoLabel.text = """
        SET EXAMPLE:
        - Touch anywhere on the screen.
        - Touches are given as a Set<UITouch>.
        - Unordered, but unique (no duplicates).
        """
    }
    
    // UIKit gives touches as a Set<UITouch>
    // ✅ Set: No guaranteed order, only uniqueness matters
    // Example: multiple touches on screen, each UITouch is unique
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        super.touchesBegan(touches, with: event)
        
        // If user is in Set Example mode
        if infoLabel.text?.contains("SET EXAMPLE") == true {
            var touchPoints: [String] = []
            
            // Iterate through the Set of touches
            // Order is NOT guaranteed, so we cannot rely on "first" or "last".
            for touch in touches {
                let location = touch.location(in: self.view)
                touchPoints.append("(\(Int(location.x)), \(Int(location.y)))")
            }
            
            infoLabel.text = """
            SET EXAMPLE:
            - Received \(touches.count) unique touches.
            - Order is NOT guaranteed.
            
            Touch locations:
            \(touchPoints.joined(separator: ", "))
            """
            
            print("Touches Set:", touches)
        }
    }
}

