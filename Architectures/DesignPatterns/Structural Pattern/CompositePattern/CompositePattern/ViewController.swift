//
//  ViewController.swift
//  CompositePattern
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Composite"

        // ✅ COMPOSITE PATTERN
        // A Composite pattern treats individual objects and compositions
        // of objects uniformly.
        // In UIKit → UIView hierarchy is a classic Composite.
        // Each UIView can contain subviews, and those subviews can
        // themselves contain further subviews.
        // Thus, leaf nodes (UILabel, UIButton) and composite nodes (UIView)
        // are treated the same.

        let parentView = UIView(frame: CGRect(x: 50, y: 150, width: 250, height: 200))
        parentView.backgroundColor = .systemGray5
        parentView.layer.cornerRadius = 10
        view.addSubview(parentView) // parent = composite

        // Leaf 1: UILabel
        let label = UILabel(frame: CGRect(x: 20, y: 20, width: 200, height: 40))
        label.text = "I'm a child UILabel"
        parentView.addSubview(label)

        // Leaf 2: UIButton
        let button = UIButton(type: .system)
        button.frame = CGRect(x: 20, y: 80, width: 200, height: 50)
        button.setTitle("I'm a child UIButton", for: .normal)
        parentView.addSubview(button)
    }
}
