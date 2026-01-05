//
//  ViewController.swift
//  DecoratorPattern
//
//  Created by Satyabrata Rath on 24/08/25.
//

import UIKit

class ViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .white
        title = "Decorator"

        // ✅ DECORATOR PATTERN
        // The Decorator pattern attaches additional responsibilities
        // to an object dynamically, without changing its class.
        // In UIKit:
        // - CALayer "decorates" UIView with shadows, borders, corner radius.
        // - UINavigationController decorates UIViewController with navigation UI.

        // Example 1: Decorating UIView with CALayer properties
        let decoratedView = UIView(frame: CGRect(x: 80, y: 200, width: 200, height: 120))
        decoratedView.backgroundColor = .systemBlue
        decoratedView.layer.cornerRadius = 15 // decoration
        decoratedView.layer.shadowColor = UIColor.black.cgColor // decoration
        decoratedView.layer.shadowOpacity = 0.4
        decoratedView.layer.shadowOffset = CGSize(width: 5, height: 5)
        view.addSubview(decoratedView)

        // Example 2: UINavigationController as a Decorator
        // Already applied since this VC is wrapped in UINavigationController.
        // It adds title bar, back button, etc., without modifying UIViewController.
    }
}
